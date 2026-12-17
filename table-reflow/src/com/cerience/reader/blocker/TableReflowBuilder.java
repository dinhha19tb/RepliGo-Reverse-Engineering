package com.cerience.reader.blocker;

import java.lang.reflect.*;
import java.util.*;

/** Creates a reflow-only row/column view; never mutates the original page blocks. */
public final class TableReflowBuilder {
  private static final String P = "com.cerience.reader.blocker.";
  static final int HEADER_BACKGROUND_COLOR = 0xffe6e6e6;
  private static final Map<Object,int[]> SOURCE_BOUNDS =
      Collections.synchronizedMap(new WeakHashMap<Object,int[]>());
  // The native selection engine keeps references to the original CharObj
  // instances. Reflow lays out cloned characters, so retain this association
  // and copy the resulting Reflow hit boxes back without changing PDF bounds.
  private static final Map<Object,Object> SOURCE_CHARS =
      Collections.synchronizedMap(new WeakHashMap<Object,Object>());
  // Per-Table-2 TextObj clones with CID-keyed CFF glyph rendering.
  private static final Map<Object,Object> TABLE2_TEXT_OBJS =
      Collections.synchronizedMap(new WeakHashMap<Object,Object>());
  private static final Map<Object,Map<Integer,Integer>> TABLE_BOTTOMS =
      Collections.synchronizedMap(new WeakHashMap<Object,Map<Integer,Integer>>());
  private TableReflowBuilder() {}

  public static Vector prepare(Object owner) {
    try {
      Vector src = (Vector) f(owner, "blocks").get(owner);
      Vector out = new Vector(src.size() + 8);
      for (int i = 0; i < src.size(); i++) {
        Object b = src.elementAt(i);
        if (n(b, "type") == 3) {
          // Keep the untouched source table first. RepliGo's normal Reflow
          // pipeline renders this original-layout block and its long-press
          // zoom behavior; the synthetic cell blocks are appended directly
          // after it as a second, mobile-friendly table.
          out.addElement(b);
          Vector cells = split(b, owner.getClass().getClassLoader(), i + 1, src);
          if (cells != null) {
            // Tag the original graphic block with the same invisible marker
            // as its synthetic cells so long-press can crop the original table.
            attachOriginalTableMarker(b, i + 1, owner.getClass().getClassLoader());
            for (int j = 0; j < cells.size(); j++) out.addElement(cells.elementAt(j));
          }
        } else out.addElement(b);
      }
      return out;
    } catch (Throwable e) {
      try { return (Vector) f(owner, "blocks").get(owner); }
      catch (Throwable ignored) { return new Vector(); }
    }
  }

  private static Vector split(Object table, ClassLoader cl, int tableMarker, Vector sourceBlocks) throws Exception {
    Vector objects = (Vector) f(table, "objs").get(table);
    List<Object> lines = new ArrayList<Object>();
    List<Integer> vx = new ArrayList<Integer>(), hy = new ArrayList<Integer>();
    List<Wall> walls = new ArrayList<Wall>();
    int wordsTotal = 0, charsTotal = 0;

    for (int i = 0; i < objects.size(); i++) {
      Object o = objects.elementAt(i);
      String name = o.getClass().getName();
      if (name.equals(P + "TextLineObj")) {
        lines.add(o);
        for (Object w = f(o, "firstWord").get(o); w != null; w = f(w, "nextWord").get(w)) {
          wordsTotal++;
          for (Object c = f(w, "firstChar").get(w); c != null; c = f(c, "nextChar").get(c)) charsTotal++;
        }
      } else if (name.equals(P + "PathColl")) {
        int x1=n(o,"xBegin"), x2=n(o,"xEnd"), y1=n(o,"yBegin"), y2=n(o,"yEnd");
        if (z(o,"bVertLine")) {
          int x=(x1+x2)/2; vx.add(x);
          walls.add(new Wall(x, Math.min(y1,y2), Math.max(y1,y2)));
        }
        if (z(o,"bHorLine")) hy.add((y1+y2)/2);
      }
    }
    // The table detector can identify only the outside vertical strokes when
    // inner dividers are rasterized into a scanned-page image. Always include
    // the source table bounds, then infer missing columns from repeated text
    // line starts and their right edges.
    List<Integer> cols=withOuterBounds(cluster(vx,5),n(table,"xBegin"),n(table,"xEnd"));
    List<Integer> rows=withOuterBounds(cluster(hy,5),n(table,"yBegin"),n(table,"yEnd"));
    if(cols.size()<3) cols=inferColumnBounds(lines,cols.get(0),cols.get(cols.size()-1));
    if (lines.isEmpty() || cols.size()<3 || rows.size()<2) return null;
    // Scanned tables frequently rasterize the separator directly below the
    // column headings. Recover that one missing edge from the vertical gap
    // between the compact heading baselines and the first data baseline.
    rows=inferHeaderSeparator(lines,rows,cols);

    int rowCount=rows.size()-1, colCount=cols.size()-1, wordsPlaced=0, charsPlaced=0;
    TreeMap<Integer,TreeMap<Integer,TreeMap<Integer,List<Object>>>> cells =
      new TreeMap<Integer,TreeMap<Integer,TreeMap<Integer,List<Object>>>>();

    for (Object line:lines) {
      for (Object w=f(line,"firstWord").get(line); w!=null; w=f(w,"nextWord").get(w)) {
        int x1=n(w,"xBegin"), x2=n(w,"xEnd"), y1=n(w,"yBegin"), y2=n(w,"yEnd");
        int row=interval(rows,(y1+y2)/2), col=interval(cols,(x1+x2)/2);
        if (row<0 || row>=rowCount || col<0 || col>=colCount) continue;
        // A word crossing an unwalled divider belongs to the starting cell (colspan).
        for (int c=1;c<cols.size()-1;c++) {
          int divider=cols.get(c);
          if (x1<divider && x2>divider && !wallInRow(walls,divider,rows.get(row),rows.get(row+1))) {
            // A narrow standalone dash/bullet can straddle a raster-only
            // divider because its glyph box is wider than the visible mark.
            // Keep such punctuation on the side selected by its center;
            // longer words crossing a divider still belong to their start cell.
            int wordWidth=x2-x1, fontSize=Math.max(1,n(w,"fontSize"));
            if(wordWidth>fontSize) col=interval(cols,x1);
            break;
          }
        }
        if (col<0 || col>=colCount) continue;
        int baseline=n(w,"baseline");
        TreeMap<Integer,TreeMap<Integer,List<Object>>> rm=cells.get(row);
        if (rm==null) { rm=new TreeMap<Integer,TreeMap<Integer,List<Object>>>(); cells.put(row,rm); }
        TreeMap<Integer,List<Object>> cm=rm.get(col);
        if (cm==null) { cm=new TreeMap<Integer,List<Object>>(); rm.put(col,cm); }
        Integer lineKey=near(cm,baseline,4);
        if (lineKey==null) { lineKey=baseline; cm.put(lineKey,new ArrayList<Object>()); }
        cm.get(lineKey).add(copyWord(w,cl));
        wordsPlaced++;
        for (Object ch=f(w,"firstChar").get(w); ch!=null; ch=f(ch,"nextChar").get(ch)) charsPlaced++;
      }
    }
    // Never emit a partial table: fall back to RepliGo's original block if a glyph is unassigned.
    if (wordsPlaced==0 || wordsPlaced!=wordsTotal || charsPlaced!=charsTotal) return null;

    Class<?> bc=Class.forName(P+"BlockObj",true,cl), lc=Class.forName(P+"TextLineObj",true,cl);
    Class<?> wc=Class.forName(P+"WordObj",true,cl);
    Constructor<?> bctor=bc.getDeclaredConstructor(int.class,int.class,int.class,int.class,int.class,int.class,int.class,int.class,int.class);
    Constructor<?> lctor=lc.getDeclaredConstructor(int.class,int.class,int.class,int.class,int.class,int.class,int.class,int.class,int.class);
    bctor.setAccessible(true); lctor.setAccessible(true);
    Method addLine=bc.getDeclaredMethod("AddTextLine",lc), addWord=lc.getDeclaredMethod("AddWord",wc);
    addLine.setAccessible(true); addWord.setAccessible(true);

    Vector out=new Vector();
    TreeMap<Integer,TreeMap<Integer,List<Object>>> headerRow=cells.get(0);
    // Treat the first source row as a header only when every column has
    // content. Otherwise retain the legacy cell-by-cell layout rather than
    // guessing which row contains headings.
    // A heading can be raster-only in one or more columns. Require at least
    // two thirds of the columns to contain compact heading text; the missing
    // label remains an empty visual cell and must not disable all headings.
    boolean repeatHeaders=headerRow!=null
        && headerRow.size()>=Math.max(2,(colCount*2+2)/3)
        && isCompactHeaderRow(headerRow);
    int firstDataRow=repeatHeaders?1:0;
    int totalCells=0;
    for(Map.Entry<Integer,TreeMap<Integer,TreeMap<Integer,List<Object>>>> re:cells.entrySet()) {
      if(re.getKey().intValue()<firstDataRow) continue;
      totalCells+=re.getValue().size();
    }
    int emittedCells=0;
    int stackTop=rows.get(0);
    // Keep each column as one semantic group: its heading is emitted once,
    // immediately followed by all content cells belonging to that column.
    // Row-major emission separates the headings from their associated content
    // when a source table contains more than one body row.
    Set<Integer> emittedHeaderColumns=new HashSet<Integer>();
    for (int c=0;c<colCount;c++) {
      for (Map.Entry<Integer,TreeMap<Integer,TreeMap<Integer,List<Object>>>> re:cells.entrySet()) {
        int r=re.getKey();
        if(r<firstDataRow) continue;
        TreeMap<Integer,List<Object>> cellLines=re.getValue().get(Integer.valueOf(c));
        if(cellLines==null) continue;
        Map.Entry<Integer,TreeMap<Integer,List<Object>>> ce=
            new AbstractMap.SimpleImmutableEntry<Integer,TreeMap<Integer,List<Object>>>(
                Integer.valueOf(c),cellLines);
        int sourceTop=rows.get(r);
        int sourceBottom=rows.get(r+1);
        int tableLeft=cols.get(0), tableRight=cols.get(cols.size()-1);
        int dataHeight=Math.max(1,sourceBottom-sourceTop);
        TreeMap<Integer,List<Object>> headerLines=
            repeatHeaders && emittedHeaderColumns.add(Integer.valueOf(c))?headerRow.get(c):null;
        int headerHeight=headerLines==null?0:Math.max(1,rows.get(1)-rows.get(0));
        int cellHeight=dataHeight+headerHeight;
        int shiftX=tableLeft+12-cols.get(c);
        // Keep the heading as its own Reflow block so its background can
        // be highlighted independently from the data paragraph below it.
        Object headerCell=headerLines==null?null:bctor.newInstance(
            tableLeft,stackTop,tableRight,stackTop+headerHeight,
            n(table,"layer"),HEADER_BACKGROUND_COLOR,1,n(table,"direction"),n(table,"wMode"));
        Object cell=bctor.newInstance(tableLeft,stackTop+headerHeight,tableRight,stackTop+cellHeight,
            n(table,"layer"),n(table,"backgroundColor"),1,n(table,"direction"),n(table,"wMode"));

        // A: repeat the corresponding column heading immediately before
        // this cell's data. Clone it for each occurrence so each row has
        // independent coordinates and source-character selection mappings.
        if(headerLines!=null) {
          // Merge soft-wrapped source baselines for the heading just as for cell data.
          int headerShiftY=stackTop-rows.get(0);
          List<List<Object>> headingVisualLines=new ArrayList<List<Object>>();
          for(List<Object> sourceWords:headerLines.values()) {
            // Preserve each original visual baseline as a separate TextLineObj.
            // Blocker.makeReflowBlocks() already flows words across successive
            // TextLineObjs; flattening them corrupts its coordinate-based spaces.
            List<Object> lineWords=new ArrayList<Object>();
            for(Object sourceWord:sourceWords) lineWords.add(copyWord(sourceWord,cl));
            Collections.sort(lineWords,new Comparator<Object>() {
              public int compare(Object a,Object b) { return n(a,"xBegin")-n(b,"xBegin"); }
            });
            stripTrailingColons(lineWords);
            for(Object w:lineWords) shiftWord(w,shiftX,headerShiftY);
            if(!lineWords.isEmpty()) headingVisualLines.add(lineWords);
          }
          if(!headingVisualLines.isEmpty()) {
            List<Object> lastHeadingLine=headingVisualLines.get(headingVisualLines.size()-1);
            Object lastHeadingWord=lastHeadingLine.get(lastHeadingLine.size()-1);
            appendColon(lastHeadingWord,cl,sourceBlocks);
            Object sourceLine=lines.get(0);
            boolean firstVisualLine=true;
            for(List<Object> lineWords:headingVisualLines) {
              int x1=Integer.MAX_VALUE,y1=Integer.MAX_VALUE,x2=Integer.MIN_VALUE,y2=Integer.MIN_VALUE,fs=0;
              for(Object w:lineWords) {
                x1=Math.min(x1,n(w,"xBegin")); y1=Math.min(y1,n(w,"yBegin"));
                x2=Math.max(x2,n(w,"xEnd")); y2=Math.max(y2,n(w,"yEnd")); fs=n(w,"fontSize");
              }
              int base=n(lineWords.get(0),"baseline");
              Object newLine=lctor.newInstance(x1,y1,x2,y2,base,n(sourceLine,"layer"),fs,
                  n(sourceLine,"direction"),n(sourceLine,"wMode"));
              if(firstVisualLine) markLineStart(lineWords.get(0));
              for(Object w:lineWords) addWord.invoke(newLine,w);
              addLine.invoke(headerCell,newLine);
              firstVisualLine=false;
            }
          }
        }

        // A PDF cell may wrap a single logical sentence onto several source
        // baselines merely because the original column is narrow. Do not
        // preserve those visual wraps as hard Reflow line breaks: flatten all
        // words in this cell into one logical TextLineObj, ordered top-to-
        // bottom and then left-to-right. The Reflow engine will wrap them
        // again using the phone's available width.
        int dataShiftY=stackTop+headerHeight-sourceTop;
        boolean firstDataVisualLine=true;
        for(List<Object> sourceWords:ce.getValue().values()) {
          List<Object> lineWords=new ArrayList<Object>();
          for(Object sourceWord:sourceWords) lineWords.add(copyWord(sourceWord,cl));
          Collections.sort(lineWords,new Comparator<Object>() {
            public int compare(Object a,Object b) { return n(a,"xBegin")-n(b,"xBegin"); }
          });
          for(Object w:lineWords) shiftWord(w,shiftX,dataShiftY);
          if(lineWords.isEmpty()) continue;
          int x1=Integer.MAX_VALUE,y1=Integer.MAX_VALUE,x2=Integer.MIN_VALUE,y2=Integer.MIN_VALUE,fs=0;
          for(Object w:lineWords) {
            x1=Math.min(x1,n(w,"xBegin")); y1=Math.min(y1,n(w,"yBegin"));
            x2=Math.max(x2,n(w,"xEnd")); y2=Math.max(y2,n(w,"yEnd"));
            fs=n(w,"fontSize");
          }
          int base=n(lineWords.get(0),"baseline");
          Object sourceLine=lines.get(0);
          Object newLine=lctor.newInstance(x1,y1,x2,y2,base,n(sourceLine,"layer"),fs,
              n(sourceLine,"direction"),n(sourceLine,"wMode"));
          // A visual source wrap is not a paragraph break. The shared Reflow
          // engine consumes the next TextLineObj in the same flowing block.
          if(firstDataVisualLine) markLineStart(lineWords.get(0));
          for(Object w:lineWords) addWord.invoke(newLine,w);
          addLine.invoke(cell,newLine);
          firstDataVisualLine=false;
        }
        if(headerCell!=null && !((Vector)f(headerCell,"objs").get(headerCell)).isEmpty()) {
          SOURCE_BOUNDS.put(headerCell,new int[]{n(table,"xBegin"),n(table,"yBegin"),n(table,"xEnd"),n(table,"yEnd"),
              emittedCells==0?1:0,0,-Math.max(1,tableMarker)});
          out.addElement(headerCell);
        }
        if (!((Vector)f(cell,"objs").get(cell)).isEmpty()) {
          SOURCE_BOUNDS.put(cell,new int[]{n(table,"xBegin"),n(table,"yBegin"),n(table,"xEnd"),n(table,"yEnd"),
              headerCell==null && emittedCells==0?1:0,emittedCells==totalCells-1?1:0,
              -Math.max(1,tableMarker)});
          out.addElement(cell);
          emittedCells++;
        }
        stackTop += cellHeight;
      }
    }
    return out.isEmpty()?null:out;
  }


  /**
   * Draw a single outside rectangle around the complete stacked table and
   * full-width horizontal separators between its cells. The invisible marker
   * retains the original PDF crop bounds for the long-press viewer.
   */
  public static void addReflowFrame(Object owner,Object reflowBlock,Object sourceBlock,int margin,int pageWidth) {
    try {
      int[] source=SOURCE_BOUNDS.get(sourceBlock);
      if(source==null || source.length<7) return;
      int marker=source[6];
      if(marker>=0) return;

      // Synthetic table cells are text ReflowBlockObj(type 1). The normal
      // text renderer intentionally ignores PathColl children, so place the
      // visible frame in a sibling graphic block (type 3), which follows the
      // exact PathColl rendering path used by RepliGo's native graphics.
      int[] frame=computeFrameBounds(n(reflowBlock,"yBegin"),n(reflowBlock,"yEnd"),
          margin,pageWidth);
      int left=frame[0], top=frame[1], right=frame[2], bottom=frame[3];
      int layer=n(sourceBlock,"layer");
      int verticalTop=top;
      Map<Integer,Integer> tableBottoms=TABLE_BOTTOMS.get(owner);
      if(tableBottoms==null) {
        tableBottoms=Collections.synchronizedMap(new HashMap<Integer,Integer>());
        TABLE_BOTTOMS.put(owner,tableBottoms);
      }
      Integer previous=tableBottoms.get(Integer.valueOf(marker));
      verticalTop=frameVerticalTop(source[4]==1,top,
          previous==null?-1:previous.intValue());

      ClassLoader cl=reflowBlock.getClass().getClassLoader();
      Class<?> reflowClass=Class.forName(P+"ReflowBlockObj",true,cl);
      Object frameBlock=reflowClass.getConstructor(int.class,int.class).newInstance(-1,3);
      f(frameBlock,"xBegin").setInt(frameBlock,left);
      f(frameBlock,"yBegin").setInt(frameBlock,top);
      f(frameBlock,"xEnd").setInt(frameBlock,right);
      f(frameBlock,"yEnd").setInt(frameBlock,bottom);
      f(frameBlock,"scaleNumerator").setInt(frameBlock,1);
      f(frameBlock,"scaleDenominator").setInt(frameBlock,1);
      f(frameBlock,"translateX").setInt(frameBlock,0);
      f(frameBlock,"translateY").setInt(frameBlock,0);

      Class<?> pathColl=Class.forName(P+"PathColl",true,cl);
      Method addPath=frameBlock.getClass().getMethod("AddPathColl",pathColl);
      int color=0xff444444;
      addPath.invoke(frameBlock,makePathColl(left,verticalTop,left+2,bottom,layer,color,cl));
      addPath.invoke(frameBlock,makePathColl(right-2,verticalTop,right,bottom,layer,color,cl));
      addPath.invoke(frameBlock,makePathColl(left,bottom-2,right,bottom,layer,color,cl));
      if(source[4]==1)
        addPath.invoke(frameBlock,makePathColl(left,top,right,top+2,layer,color,cl));

      // The semantic ':' is already emitted by RepliGo's TextObj renderer.
      // Do not overlay a second Android Path glyph: that produced the visually
      // mismatched '::' pair. appendColon() keeps the punctuation in the same
      // TextObj/font run as the bold header text.

      // makeReflowBlocks has already inserted the text cell. Append the
      // graphic frame immediately after it so calcReflow creates a drawable
      // type-1 LineLocation for this type-3 frame block.
      Vector allBlocks=(Vector)f(owner,"reflowBlocks").get(owner);
      allBlocks.addElement(frameBlock);

      tableBottoms.put(Integer.valueOf(marker),Integer.valueOf(bottom));
      if(source[5]==1) {
        tableBottoms.remove(Integer.valueOf(marker));
        if(tableBottoms.isEmpty()) TABLE_BOTTOMS.remove(owner);
      }

      // Store the source-table marker on BOTH the text cell and its graphic
      // frame. The frame blocks are appended to reflowBlocks by this builder,
      // not guaranteed to be adjacent to their text cells. The viewer can
      // therefore hit the complete cell rectangle (including blank padding
      // and separator lines) without relying on list adjacency.
      Object sourceMarker=makePathColl(source[0],source[1],source[2],source[3],layer,0,cl);
      f(sourceMarker,"area").setInt(sourceMarker,marker);
      reflowBlock.getClass().getMethod("AddPathColl",pathColl).invoke(reflowBlock,sourceMarker);
      Object frameSourceMarker=makePathColl(source[0],source[1],source[2],source[3],layer,0,cl);
      f(frameSourceMarker,"area").setInt(frameSourceMarker,marker);
      frameBlock.getClass().getMethod("AddPathColl",pathColl).invoke(frameBlock,frameSourceMarker);

      // The native text selector reads the original page's CharObj array,
      // not the temporary clones used to build the stacked table cells.
      // Publish only the Reflow hit-box coordinates on those original chars.
      syncReflowSelection(sourceBlock);
    } catch(Throwable ignored) {
      // A frame or hit-marker failure must never break text reflow.
    }
  }

  private static void attachOriginalTableMarker(Object table,int tableMarker,ClassLoader cl) {
    try {
      Vector objects=(Vector)f(table,"objs").get(table);
      int marker=-Math.max(1,tableMarker);
      for(int i=0;i<objects.size();i++) {
        Object obj=objects.elementAt(i);
        if(P.concat("PathColl").equals(obj.getClass().getName())
            && n(obj,"area")==marker) return;
      }
      Class<?> pathColl=Class.forName(P+"PathColl",true,cl);
      Object tag=makePathColl(n(table,"xBegin"),n(table,"yBegin"),
          n(table,"xEnd"),n(table,"yEnd"),n(table,"layer"),0,cl);
      f(tag,"area").setInt(tag,marker);
      table.getClass().getMethod("AddPathColl",pathColl).invoke(table,tag);
    } catch(Throwable ignored) {
      // The source-table tag is optional; synthetic-cell rendering remains valid.
    }
  }

  static void syncReflowSelection(Object sourceBlock) {
    try {
      Vector objects=(Vector)f(sourceBlock,"objs").get(sourceBlock);
      for(int i=0;i<objects.size();i++) {
        Object line=objects.elementAt(i);
        if(!line.getClass().getName().equals(P+"TextLineObj")) continue;
        for(Object word=f(line,"firstWord").get(line);word!=null;word=f(word,"nextWord").get(word)) {
          for(Object clone=f(word,"firstChar").get(word);clone!=null;clone=f(clone,"nextChar").get(clone)) {
            Object original=SOURCE_CHARS.get(clone);
            if(original==null) continue;
            copyInt(clone,original,"reflowXBegin");
            copyInt(clone,original,"reflowXEnd");
            copyInt(clone,original,"reflowYBegin");
            copyInt(clone,original,"reflowYEnd");
          }
        }
      }
    } catch(Throwable ignored) {}
  }

  private static void copyInt(Object source,Object target,String name) {
    try { f(target,name).setInt(target,f(source,name).getInt(source)); }
    catch(Throwable ignored) {}
  }

  /**
   * Mark the first character of a synthetic table source line. Blocker uses
   * this private flag to force a new output ReflowTextLineObj at that exact
   * boundary; it does not rely on estimated horizontal spacing or wrapping.
   */
  private static final int TABLE_LINE_START = 0x80;
  private static final int SYSTEM_COLON = 0x100;

  private static void markLineStart(Object word) {
    try {
      Object first=f(word,"firstChar").get(word);
      if(first!=null) {
        Field flags=f(first,"flags");
        flags.setInt(first,flags.getInt(first)|TABLE_LINE_START);
      }
    } catch(Throwable ignored) {}
  }

  /**
   * Add a semantic colon character while reserving its advance with a blank
   * glyph. The visible punctuation is drawn later as a vector outline made
   * from Android's fixed sans-serif Typeface, so no embedded PDF glyph code
   * can turn ':' into an unrelated Vietnamese character.
   */
  private static void stripTrailingColons(List<Object> words) throws Exception {
    // Some PDF extractors store a final colon as a separate WordObj.
    // Remove all trailing colon glyphs before appending exactly one.
    while(!words.isEmpty()) {
      Object word=words.get(words.size()-1);
      Object last=f(word,"lastChar").get(word);
      if(last==null) { words.remove(words.size()-1); continue; }
      if(f(last,"unicodeValue").getChar(last)!=':') break;
      Object previous=f(last,"prevChar").get(last);
      if(previous==null) {
        f(word,"firstChar").set(word,null); f(word,"lastChar").set(word,null);
        words.remove(words.size()-1);
      } else {
        f(previous,"nextChar").set(previous,null); f(word,"lastChar").set(word,previous);
        f(word,"xEnd").setInt(word,n(previous,"xEnd"));
      }
    }
  }

  private static void appendColon(Object word,ClassLoader cl,Vector sourceBlocks) throws Exception {
    Object last=f(word,"lastChar").get(word);
    if(last==null) return;
    Object colon=copyChar(last,cl);
    SOURCE_CHARS.remove(colon);
    f(colon,"unicodeValue").setChar(colon,':');
    try { f(colon,"glyphValue").setChar(colon,'\uffff'); } catch(Throwable ignored) {}
    int left=n(last,"xEnd");
    int advance=Math.max(2,n(last,"fontSize")/3);
    int right=left+advance;
    f(colon,"xBegin").setInt(colon,left);
    f(colon,"xEnd").setInt(colon,right);
    f(colon,"yBegin").setInt(colon,n(last,"yBegin"));
    f(colon,"yEnd").setInt(colon,n(last,"yEnd"));
    try { f(colon,"baseline").setInt(colon,n(last,"baseline")); } catch(Throwable ignored) {}
    try {
      Field flags=f(colon,"flags");
      flags.setInt(colon,flags.getInt(colon)|SYSTEM_COLON);
    } catch(Throwable ignored) {}
    f(last,"nextChar").set(last,colon);
    f(colon,"prevChar").set(colon,last);
    f(word,"lastChar").set(word,colon);
    f(word,"xEnd").setInt(word,right);
  }

  /** Draw the synthetic punctuation with a device-independent system font. */
  private static void appendSystemColonPath(Object frameBlock,Object sourceBlock,ClassLoader cl) {
    try {
      Vector objects=(Vector)f(sourceBlock,"objs").get(sourceBlock);
      Class<?> pathClass=Class.forName("android.graphics.Path",true,cl);
      Class<?> paintClass=Class.forName("android.graphics.Paint",true,cl);
      Class<?> typefaceClass=Class.forName("android.graphics.Typeface",true,cl);
      Object typeface=typefaceClass.getMethod("create",String.class,int.class)
          .invoke(null,"sans-serif",0);
      Object paint=paintClass.getConstructor().newInstance();
      paintClass.getMethod("setAntiAlias",boolean.class).invoke(paint,true);
      paintClass.getMethod("setTypeface",typefaceClass).invoke(paint,typeface);
      paintClass.getMethod("setColor",int.class).invoke(paint,0xff222222);
      paintClass.getMethod("setTextSize",float.class).invoke(paint,12.0f);
      Method getTextPath=paintClass.getMethod("getTextPath",char[].class,int.class,int.class,
          float.class,float.class,pathClass);
      Class<?> rectClass=Class.forName("com.cerience.reader.render.XYRect",true,cl);
      Class<?> pathObjClass=Class.forName("com.cerience.reader.render.PathObj",true,cl);
      Class<?> pathCollClass=Class.forName(P+"PathColl",true,cl);
      Constructor<?> pathCtor=pathObjClass.getConstructor(rectClass,int.class,float.class,
          pathClass,int.class,int.class,rectClass,Array.newInstance(pathClass,0).getClass(),Vector.class);
      Constructor<?> collCtor=pathCollClass.getConstructor(pathObjClass,boolean.class,boolean.class,int.class);
      Method addPath=frameBlock.getClass().getMethod("AddPathColl",pathCollClass);
      char[] glyph=new char[]{':'};
      for(int i=0;i<objects.size();i++) {
        Object line=objects.elementAt(i);
        if(!line.getClass().getName().equals(P+"TextLineObj")) continue;
        for(Object word=f(line,"firstWord").get(line);word!=null;word=f(word,"nextWord").get(word)) {
          for(Object ch=f(word,"firstChar").get(word);ch!=null;ch=f(ch,"nextChar").get(ch)) {
            int flags=n(ch,"flags");
            if((flags&SYSTEM_COLON)==0) continue;
            int x=n(ch,"reflowXBegin"), yTop=n(ch,"reflowYBegin");
            int width=Math.max(2,n(ch,"reflowXEnd")-x);
            int height=Math.max(4,n(ch,"reflowYEnd")-yTop);
            float textSize=Math.max(6.0f,height*1.15f);
            paintClass.getMethod("setTextSize",float.class).invoke(paint,textSize);
            Object path=pathClass.getConstructor().newInstance();
            float baseline=yTop+height*0.88f;
            getTextPath.invoke(paint,glyph,0,1,(float)x,baseline,path);
            Object bounds=rectClass.getConstructor(int.class,int.class,int.class,int.class)
                .newInstance(x,yTop,width,height);
            Object pathObj=pathCtor.newInstance(bounds,0xff222222,0.0f,path,1,1,null,null,null);
            Object coll=collCtor.newInstance(pathObj,false,false,n(sourceBlock,"layer"));
            addPath.invoke(frameBlock,coll);
          }
        }
      }
    } catch(Throwable ignored) {
      // Punctuation drawing must not make the page's normal Reflow fail.
    }
  }

  static int frameVerticalTop(boolean firstCell,int currentTop,int previousBottom) {
    return firstCell || previousBottom<0 ? currentTop : previousBottom;
  }

  /** Invert output = source * numerator / denominator + translate. */
  static int mapOutputToSource(int output,int numerator,int denominator,int translate) {
    if(numerator<=0 || denominator<=0) return output;
    return (int)(((long)output-(long)translate)*(long)denominator/(long)numerator);
  }

  static int[] computeFrameBounds(int reflowTop,int reflowBottom,int margin,int pageWidth) {
    // Keep all four edges inside the actual Reflow viewport. Invalid or
    // oversized margins previously allowed the right edge to collapse onto
    // (or extend beyond) the left edge on narrow layouts.
    int width=Math.max(2,pageWidth);
    int safeMargin=Math.max(0,Math.min(margin,(width-2)/2));
    int left=safeMargin;
    int right=width-safeMargin;

    // These Y values are Reflow output coordinates, not source-PDF bounds.
    // Clamp the top edge to the output page and guarantee a drawable height.
    int top=Math.max(0,reflowTop-3);
    int bottom=Math.max(reflowBottom,top+1)+3;
    return new int[]{left,top,right,bottom};
  }

  private static int sourceBlockHeight(Object sourceBlock) {
    return Math.max(1,n(sourceBlock,"yEnd")-n(sourceBlock,"yBegin"));
  }

  private static void shiftWord(Object word,int dx,int dy) throws Exception {
    shiftField(word,"xBegin",dx); shiftField(word,"xEnd",dx);
    shiftField(word,"yBegin",dy); shiftField(word,"yEnd",dy);
    shiftField(word,"baseline",dy);
    for(Object ch=f(word,"firstChar").get(word);ch!=null;ch=f(ch,"nextChar").get(ch)) {
      shiftField(ch,"xBegin",dx); shiftField(ch,"xEnd",dx);
      shiftField(ch,"yBegin",dy); shiftField(ch,"yEnd",dy);
      shiftField(ch,"baseline",dy);
      shiftField(ch,"reflowXBegin",dx); shiftField(ch,"reflowXEnd",dx);
      shiftField(ch,"reflowYBegin",dy); shiftField(ch,"reflowYEnd",dy);
    }
  }

  private static void shiftField(Object target,String name,int delta) {
    try {
      Field field=target.getClass().getDeclaredField(name);
      field.setAccessible(true);
      field.setInt(target,field.getInt(target)+delta);
    } catch(Throwable ignored) {}
  }

  private static Object makePathColl(int left,int top,int right,int bottom,
                                     int layer,int color,ClassLoader cl) throws Exception {
    Class<?> pathClass=Class.forName("android.graphics.Path",true,cl);
    Object path=pathClass.getDeclaredConstructor().newInstance();
    boolean visible=color!=0;
    if(visible) {
      if(right-left<=2) {
        float x=(left+right)*0.5f;
        pathClass.getMethod("moveTo",float.class,float.class).invoke(path,x,(float)top);
        pathClass.getMethod("lineTo",float.class,float.class).invoke(path,x,(float)bottom);
      } else if(bottom-top<=2) {
        float y=(top+bottom)*0.5f;
        pathClass.getMethod("moveTo",float.class,float.class).invoke(path,(float)left,y);
        pathClass.getMethod("lineTo",float.class,float.class).invoke(path,(float)right,y);
      }
    }
    Class<?> rectClass=Class.forName("com.cerience.reader.render.XYRect",true,cl);
    Object bbox=rectClass.getConstructor(int.class,int.class,int.class,int.class)
        .newInstance(left,top,Math.max(1,right-left),Math.max(1,bottom-top));
    Class<?> pathArrayClass=Array.newInstance(pathClass,0).getClass();
    Class<?> pathObjClass=Class.forName("com.cerience.reader.render.PathObj",true,cl);
    Constructor<?> pathCtor=pathObjClass.getConstructor(rectClass,int.class,float.class,
        pathClass,int.class,int.class,rectClass,pathArrayClass,Vector.class);
    Object pathObj=pathCtor.newInstance(bbox,color,visible?1.25f:0.0f,path,
        visible?2:0,visible?5:0,null,null,null);
    Class<?> pathCollClass=Class.forName(P+"PathColl",true,cl);
    Constructor<?> collCtor=pathCollClass.getConstructor(pathObjClass,boolean.class,boolean.class,int.class);
    boolean horizontal=visible && bottom-top<=2 && right-left>2;
    boolean vertical=visible && right-left<=2 && bottom-top>2;
    return collCtor.newInstance(pathObj,horizontal,vertical,layer);
  }

  private static Object copyWord(Object w,ClassLoader cl) throws Exception {
    Class<?> wc=Class.forName(P+"WordObj",true,cl);
    Constructor<?> ctor=wc.getDeclaredConstructor(int.class,int.class,int.class,int.class,int.class,int.class);
    ctor.setAccessible(true);
    Object copy=ctor.newInstance(n(w,"xBegin"),n(w,"yBegin"),n(w,"xEnd"),n(w,"yEnd"),n(w,"baseline"),n(w,"fontSize"));
    Object original=f(w,"firstChar").get(w), previous=null, first=null, last=null;
    for(Object ch=original;ch!=null;ch=f(ch,"nextChar").get(ch)) {
      Object cloned=copyChar(ch,cl);
      if(first==null) first=cloned;
      if(previous!=null) {
        try { f(previous,"nextChar").set(previous,cloned); } catch(Throwable ignored) {}
        try { f(cloned,"prevChar").set(cloned,previous); } catch(Throwable ignored) {}
      }
      previous=cloned; last=cloned;
    }
    f(copy,"firstChar").set(copy,first);
    f(copy,"lastChar").set(copy,last);
    return copy;
  }
  private static Object copyChar(Object source,ClassLoader cl) throws Exception {
    Class<?> cc=source.getClass();
    Object copy=null;
    try {
      Constructor<?> ctor=cc.getDeclaredConstructor(char.class);
      ctor.setAccessible(true);
      copy=ctor.newInstance((char)f(source,"unicodeValue").getChar(source));
    } catch(Throwable ignored) {
      Constructor<?> ctor=cc.getDeclaredConstructor(int.class,int.class,int.class,int.class,
          int.class,char.class,char.class,Class.forName("com.cerience.reader.render.TextObj",true,cl));
      ctor.setAccessible(true);
      copy=ctor.newInstance(n(source,"xBegin"),n(source,"yBegin"),n(source,"xEnd"),
          n(source,"yEnd"),n(source,"baseline"),f(source,"unicodeValue").getChar(source),
          f(source,"glyphValue").getChar(source),f(source,"textObj").get(source));
    }
    String[] fields={"flags","index","fontSize","reflowXBegin","reflowXEnd","reflowYBegin","reflowYEnd"};
    for(String name:fields) {
      try { f(copy,name).setInt(copy,f(source,name).getInt(source)); } catch(Throwable ignored) {}
    }
    try {
      Object sourceTextObj=f(source,"textObj").get(source);
      f(copy,"textObj").set(copy,table2TextObj(sourceTextObj,cl));
    } catch(Throwable ignored) {}
    Object originalSource=SOURCE_CHARS.get(source);
    SOURCE_CHARS.put(copy,originalSource==null?source:originalSource);
    return copy;
  }

  /**
   * The sample PDFs use embedded CIDFontType0C subsets whose ToUnicode CMaps
   * can map a visible Vietnamese glyph to an unrelated Latin character.
   * Reflow's system-font fallback draws unicodeValue and therefore reproduces
   * that bad mapping. For Table 2 only, parse the embedded CFF charset and
   * render the original CID glyph outlines instead. The source GfxFont and
   * all non-table text remain untouched.
   */
  private static Object table2TextObj(Object sourceTextObj,ClassLoader cl) {
    if(sourceTextObj==null) return null;
    Object cached=TABLE2_TEXT_OBJS.get(sourceTextObj);
    if(cached!=null) return cached;
    Object result=sourceTextObj;
    try {
      Object originalFontObj=f(sourceTextObj,"fontObj").get(sourceTextObj);
      Object originalGfxFont=f(originalFontObj,"gfxFont").get(originalFontObj);
      int fontType=(Integer)originalGfxFont.getClass().getMethod("getType").invoke(originalGfxFont);
      if(fontType!=9) {
        TABLE2_TEXT_OBJS.put(sourceTextObj,result);
        return result;
      }

      Class<?> gfxClass=originalGfxFont.getClass();
      Constructor<?> gfxCtor=gfxClass.getDeclaredConstructor();
      gfxCtor.setAccessible(true);
      Object glyphGfxFont=gfxCtor.newInstance();
      copyInstanceFields(originalGfxFont,glyphGfxFont);

      Object fontStream=findField(originalGfxFont.getClass(),"embFontStr").get(originalGfxFont);
      Class<?> pdfStreamClass=Class.forName("com.cerience.reader.pdf.PDFStream",true,cl);
      Class<?> fofiBase=Class.forName("com.cerience.reader.fofi.FoFiBase",true,cl);
      byte[] fontBytes=(byte[])fofiBase.getMethod("readEmbFontFile",pdfStreamClass).invoke(null,fontStream);
      if(fontBytes==null || fontBytes.length==0) throw new IllegalStateException("Missing embedded CFF font bytes");

      Class<?> cffClass=Class.forName("com.cerience.reader.fofi.FoFiType1C",true,cl);
      Object cff=cffClass.getMethod("make",byte[].class,int.class).invoke(null,fontBytes,fontBytes.length);
      if(cff==null) throw new IllegalStateException("Embedded CFF font could not be parsed");
      int[] cidToGid=(int[])cffClass.getMethod("getCIDToGIDMap").invoke(cff);
      if(cidToGid==null || cidToGid.length==0) throw new IllegalStateException("CFF font has no CID-to-GID map");

      findField(glyphGfxFont.getClass(),"fontFile").set(glyphGfxFont,cff);
      findField(glyphGfxFont.getClass(),"charToGlyphTable").set(glyphGfxFont,cidToGid);
      findField(glyphGfxFont.getClass(),"glyphPaths").set(glyphGfxFont,findField(cffClass,"glyphPaths").get(cff));
      findField(glyphGfxFont.getClass(),"glyphPathLoaded").set(glyphGfxFont,findField(cffClass,"glyphPathLoaded").get(cff));
      findField(glyphGfxFont.getClass(),"glyphBoxHeight").setFloat(glyphGfxFont,
          findField(cffClass,"glyphBoxHeight").getFloat(cff));
      findField(glyphGfxFont.getClass(),"fontSrc").setInt(glyphGfxFont,1);

      Class<?> fontObjClass=Class.forName("com.cerience.reader.render.FontObj",true,cl);
      Class<?> gfxBase=Class.forName("com.cerience.reader.pdf.GfxFont",true,cl);
      int style=findField(originalFontObj.getClass(),"style").getInt(originalFontObj);
      int[] transform=(int[])findField(originalFontObj.getClass(),"baseTransform").get(originalFontObj);
      Constructor<?> fontCtor=fontObjClass.getConstructor(int.class,int.class,boolean.class,boolean.class,
          int.class,float.class,int.class,int.class,int.class,int.class,int.class,gfxBase,int.class);
      Object glyphFontObj=fontCtor.newInstance(
          findField(originalFontObj.getClass(),"fontSize").getInt(originalFontObj),
          findField(originalFontObj.getClass(),"color").getInt(originalFontObj),
          (style&16)!=0,(style&32)!=0,
          findField(originalFontObj.getClass(),"strokeColor").getInt(originalFontObj),
          findField(originalFontObj.getClass(),"strokeWidth").getFloat(originalFontObj),
          transform[0],transform[1],transform[2],transform[3],
          findField(originalFontObj.getClass(),"rotation").getInt(originalFontObj),
          glyphGfxFont,findField(originalFontObj.getClass(),"hashCode").getInt(originalFontObj));

      Class<?> xyRectClass=Class.forName("com.cerience.reader.render.XYRect",true,cl);
      Class<?> textObjClass=Class.forName("com.cerience.reader.render.TextObj",true,cl);
      Object bbox=findField(sourceTextObj.getClass(),"userBBox").get(sourceTextObj);
      Object glyphTextObj=textObjClass.getConstructor(xyRectClass,fontObjClass).newInstance(bbox,glyphFontObj);
      try {
        findField(glyphTextObj.getClass(),"color").setInt(glyphTextObj,
            findField(sourceTextObj.getClass(),"color").getInt(sourceTextObj));
      } catch(Throwable ignored) {}
      result=glyphTextObj;
    } catch(Throwable ignored) {
      // Unsupported/malformed font: retain the source text object rather than
      // failing page loading. The glyph path is enabled only when fully built.
    }
    TABLE2_TEXT_OBJS.put(sourceTextObj,result);
    return result;
  }

  private static void copyInstanceFields(Object source,Object target) throws Exception {
    for(Class<?> type=source.getClass();type!=null && type!=Object.class;type=type.getSuperclass()) {
      for(Field field:type.getDeclaredFields()) {
        if(Modifier.isStatic(field.getModifiers())) continue;
        field.setAccessible(true);
        field.set(target,field.get(source));
      }
    }
  }

  private static Field findField(Class<?> type,String name) throws Exception {
    for(Class<?> current=type;current!=null && current!=Object.class;current=current.getSuperclass()) {
      try {
        Field field=current.getDeclaredField(name);
        field.setAccessible(true);
        return field;
      } catch(NoSuchFieldException ignored) {}
    }
    throw new NoSuchFieldException(name);
  }

  /**
   * A first table band is a repeatable heading only when it is vertically
   * compact. Some scanned tables have no vector rule below their column
   * labels, so the first detected band also contains the first data row.
   * Repeating that tall band as a heading would silently discard the first
   * data row and duplicate its contents before every later cell.
   */
  static boolean isCompactHeaderRow(
      TreeMap<Integer,TreeMap<Integer,List<Object>>> headerRow) {
    if(headerRow==null || headerRow.isEmpty()) return false;
    int min=Integer.MAX_VALUE, max=Integer.MIN_VALUE, maxLinesInCell=0, font=12;
    for(TreeMap<Integer,List<Object>> cell:headerRow.values()) {
      if(cell==null || cell.isEmpty()) return false;
      maxLinesInCell=Math.max(maxLinesInCell,cell.size());
      for(Integer baseline:cell.keySet()) {
        min=Math.min(min,baseline.intValue());
        max=Math.max(max,baseline.intValue());
        List<Object> words=cell.get(baseline);
        if(words!=null && !words.isEmpty()) font=Math.max(font,n(words.get(0),"fontSize"));
      }
    }
    return maxLinesInCell<=2 && max-min<=Math.max(24,(font*2));
  }

  /**
   * Recover a raster-only separator below a compact table heading. Only the
   * first vector-bounded band is considered: later large gaps are often
   * paragraph spacing inside long cells and must not create false rows.
   */
  static List<Integer> inferHeaderSeparator(List<Object> lines,List<Integer> rowBounds,
                                             List<Integer> colBounds) {
    if(lines==null || rowBounds==null || rowBounds.size()<2
        || colBounds==null || colBounds.size()<3) return rowBounds;
    final int top=rowBounds.get(0).intValue();
    final int firstRule=rowBounds.get(1).intValue();
    TreeMap<Integer,Set<Integer>> baselineColumns=new TreeMap<Integer,Set<Integer>>();
    int font=12;
    for(Object line:lines) {
      try {
        int baseline=n(line,"baseline");
        if(baseline<=top || baseline>=firstRule) continue;
        Set<Integer> occupied=baselineColumns.get(Integer.valueOf(baseline));
        if(occupied==null) {
          occupied=new HashSet<Integer>();
          baselineColumns.put(Integer.valueOf(baseline),occupied);
        }
        for(Object word=f(line,"firstWord").get(line);word!=null;word=f(word,"nextWord").get(word)) {
          int col=interval(colBounds,(n(word,"xBegin")+n(word,"xEnd"))/2);
          if(col>=0 && col<colBounds.size()-1) occupied.add(Integer.valueOf(col));
          font=Math.max(1,n(word,"fontSize"));
        }
      } catch(Throwable ignored) {}
    }
    if(baselineColumns.size()<2) return rowBounds;
    List<Integer> baselines=new ArrayList<Integer>(baselineColumns.keySet());
    int minimumGap=Math.max(17,(font*13)/10);
    // A heading may wrap onto two visual baselines (for example
    // "Trạng thái" / "HBeAg"). Do not require each individual baseline to
    // occupy several columns: union the occupied columns across the compact
    // heading band, then compare its LAST baseline with the first data line.
    // This avoids mistaking the second line of a wrapped heading for data.
    for(int headerEnd=0;headerEnd<baselines.size() && headerEnd<3;headerEnd++) {
      int firstHeader=baselines.get(0).intValue();
      int lastHeader=baselines.get(headerEnd).intValue();
      if(lastHeader-firstHeader>Math.max(30,font*3)) break;
      Set<Integer> headingColumns=new HashSet<Integer>();
      for(int h=0;h<=headerEnd;h++)
        headingColumns.addAll(baselineColumns.get(baselines.get(h)));
      if(headingColumns.size()<2 || headerEnd+1>=baselines.size()) continue;
      int firstData=baselines.get(headerEnd+1).intValue();
      if(firstData-lastHeader<minimumGap) continue;
      Set<Integer> dataColumns=new HashSet<Integer>();
      // The first data row is often staggered vertically across columns, so
      // its first words do not necessarily share one baseline. Inspect a
      // short window after the heading rather than requiring simultaneous
      // occupancy on one line.
      for(int d=headerEnd+1;d<baselines.size() && d<=headerEnd+3;d++) {
        if(baselines.get(d).intValue()-firstData>Math.max(24,font*2)) break;
        dataColumns.addAll(baselineColumns.get(baselines.get(d)));
      }
      if(dataColumns.size()<2) continue;
      int separator=lastHeader+Math.max(2,font/6);
      if(separator<=top+font || separator>=firstRule-font) continue;
      List<Integer> result=new ArrayList<Integer>(rowBounds);
      result.add(1,Integer.valueOf(separator));
      return result;
    }
    return rowBounds;
  }

  private static List<Integer> withOuterBounds(List<Integer> bounds,int left,int right) {
    List<Integer> values=new ArrayList<Integer>();
    if(bounds!=null) values.addAll(bounds);
    values.add(Integer.valueOf(left));
    values.add(Integer.valueOf(right));
    List<Integer> sorted=cluster(values,5);
    if(sorted.isEmpty()) return sorted;
    if(sorted.get(0).intValue()!=left) sorted.add(0,Integer.valueOf(left));
    if(sorted.get(sorted.size()-1).intValue()!=right) sorted.add(Integer.valueOf(right));
    return sorted;
  }

  /**
   * Infer raster-only column dividers from the repeated left edge of each
   * visual text line. Lines belonging to one column overlap horizontally;
   * adjacent columns leave a stable gutter. This is deliberately based on
   * whole-line extents, not individual word spaces, so spaces inside a
   * sentence are not mistaken for table columns.
   */
  static List<Integer> inferColumnBounds(List<Object> lines,int tableLeft,int tableRight) {
    // A TextLineObj is not necessarily a table-cell line: PDF extraction can
    // put words from several adjacent cells on the same baseline. Therefore
    // inspect the gaps BETWEEN WORDS, not the full extent of the TextLineObj.
    List<GapBand> gaps=new ArrayList<GapBand>();
    List<LineBand> lineBands=new ArrayList<LineBand>();
    List<Integer> fontSizes=new ArrayList<Integer>();
    if(lines==null) return withOuterBounds(new ArrayList<Integer>(),tableLeft,tableRight);

    for(Object line:lines) {
      try {
        List<Object> words=new ArrayList<Object>();
        for(Object w=f(line,"firstWord").get(line);w!=null;w=f(w,"nextWord").get(w))
          words.add(w);
        if(words.isEmpty()) continue;
        Collections.sort(words,new Comparator<Object>() {
          public int compare(Object a,Object b) { return n(a,"xBegin")-n(b,"xBegin"); }
        });
        int baseline=n(line,"baseline");
        int lineLeft=n(words.get(0),"xBegin"), lineRight=n(words.get(words.size()-1),"xEnd");
        if(lineRight>tableLeft && lineLeft<tableRight) {
          LineBand lineBand=new LineBand(Math.max(tableLeft,lineLeft),Math.min(tableRight,lineRight));
          lineBand.count=1;
          lineBands.add(lineBand);
        }
        int fs=Math.max(1,n(words.get(0),"fontSize"));
        fontSizes.add(Integer.valueOf(fs));
        int minGap=Math.max(12,(fs*11)/10);
        for(int i=1;i<words.size();i++) {
          int left=n(words.get(i-1),"xEnd"), right=n(words.get(i),"xBegin");
          int gap=right-left;
          if(gap>=minGap && right>tableLeft && left<tableRight) {
            int center=left+(gap/2);
            if(center>tableLeft+minGap && center<tableRight-minGap)
              gaps.add(new GapBand(center,right,baseline,gap));
          }
        }
      } catch(Throwable ignored) {}
    }

    int[] sizes=new int[fontSizes.size()];
    for(int i=0;i<sizes.length;i++) sizes[i]=fontSizes.get(i).intValue();
    Arrays.sort(sizes);
    int medianFont=sizes.length==0?12:sizes[sizes.length/2];
    int tolerance=Math.max(5,medianFont/2);
    int minGap=Math.max(12,(medianFont*11)/10);

    // Cluster repeated large whitespace gaps by X. A table gutter must
    // recur at nearly the same absolute X coordinate on several independent
    // baselines. Use a fixed cluster anchor (not the previous sample): the
    // previous implementation allowed chaining, so a long sequence of
    // ordinary word spaces could merge into one broad, false "column band".
    Collections.sort(gaps,new Comparator<GapBand>() {
      public int compare(GapBand a,GapBand b) { return a.rightStart-b.rightStart; }
    });
    List<GapCandidate> candidates=new ArrayList<GapCandidate>();
    int i=0;
    while(i<gaps.size()) {
      int anchor=gaps.get(i).rightStart, sumMidpoints=0, count=0, maxGap=0;
      Set<Integer> baselines=new HashSet<Integer>();
      int j=i;
      while(j<gaps.size() && gaps.get(j).rightStart-anchor<=tolerance) {
        GapBand g=gaps.get(j);
        // Cluster by the repeated start of the right-hand text run, but place
        // the divider at the center of the whitespace interval. The text-run
        // start is a useful grouping anchor, not the physical column boundary:
        // using it directly shifts dividers into the neighboring cell. Averaging
        // midpoints only within this stable anchor band avoids mixing unrelated
        // intra-cell gaps that happen to have similar centers.
        sumMidpoints+=g.x; count++; maxGap=Math.max(maxGap,g.gap);
        baselines.add(Integer.valueOf(g.baseline));
        j++;
      }
      if(baselines.size()>=2) {
        int x=sumMidpoints/Math.max(1,count);
        if(x>tableLeft+minGap && x<tableRight-minGap) {
          candidates.add(new GapCandidate(x,baselines.size(),maxGap));
          int minLeft=Integer.MAX_VALUE, maxLeft=Integer.MIN_VALUE;
          int minRight=Integer.MAX_VALUE, maxRight=Integer.MIN_VALUE;
          int sumLeft=0, sumRight=0, sumGap=0;
          StringBuilder samples=new StringBuilder();
          for(int k=i;k<j;k++) {
            GapBand g=gaps.get(k);
            int left=g.rightStart-g.gap, right=g.rightStart;
            minLeft=Math.min(minLeft,left); maxLeft=Math.max(maxLeft,left);
            minRight=Math.min(minRight,right); maxRight=Math.max(maxRight,right);
            sumLeft+=left; sumRight+=right; sumGap+=g.gap;
            if(samples.length()<900) samples.append(g.baseline).append(':')
              .append(left).append('-').append(right).append("(m").append(g.x).append("),");
          }
          System.err.println("TABLE_GAP_DETAIL mid="+x+" n="+count+" support="+baselines.size()
            +" leftMean="+(sumLeft/count)+" leftRange="+minLeft+".."+maxLeft
            +" rightMean="+(sumRight/count)+" rightRange="+minRight+".."+maxRight
            +" gapMean="+(sumGap/count)+" samples="+samples);
        }
      }
      i=j;
    }

    // Do not turn every repeated inter-word space into a column. Rank gutter
    // candidates by independent-line support first, then by actual whitespace
    // width. This is especially important for scanned four-column tables:
    // several ordinary word spaces can recur, but the true column gutters
    // recur across many more baselines and are substantially wider.
    System.err.println("TABLE_GAP_DIAGNOSTIC lines="+lineBands.size()+" minSupport="+(lineBands.size()<=4?2:Math.max(3,(int)Math.ceil(lineBands.size()*0.08))));
    for(GapCandidate c:candidates) System.err.println("TABLE_GAP_CANDIDATE x="+c.x+" support="+c.baselines+" maxGap="+c.maxGap);
    Collections.sort(candidates,new Comparator<GapCandidate>() {
      public int compare(GapCandidate a,GapCandidate b) {
        if(a.baselines!=b.baselines) return b.baselines-a.baselines;
        if(a.maxGap!=b.maxGap) return b.maxGap-a.maxGap;
        return a.x-b.x;
      }
    });
    int minimumSupport=lineBands.size()<=4?2:Math.max(3,(int)Math.ceil(lineBands.size()*0.08));
    List<Integer> selected=new ArrayList<Integer>();
    for(GapCandidate candidate:candidates) {
      if(candidate.baselines<minimumSupport) continue;
      boolean duplicate=false;
      for(Integer x:selected)
        if(Math.abs(x.intValue()-candidate.x)<=Math.max(tolerance,minGap)) {
          duplicate=true; break;
        }
      if(!duplicate) selected.add(Integer.valueOf(candidate.x));
    }
    // A table's gutter count cannot exceed the number of independent,
    // repeated column starts visible in the source. Keep the strongest
    // candidates; lower-ranked repeated spaces are not structural dividers.
    if(selected.size()>3) selected=new ArrayList<Integer>(selected.subList(0,3));
    Collections.sort(selected);
    List<Integer> inferred=selected;

    // Fallback for PDFs that store each cell as a separate TextLineObj, so
    // there are no within-line word gaps to inspect. Repeated line starts and
    // ends can still reveal stable gutters between adjacent text columns.
    if(inferred.isEmpty()) {
      Collections.sort(lineBands,new Comparator<LineBand>() {
        public int compare(LineBand a,LineBand b) { return a.left-b.left; }
      });
      List<LineBand> merged=new ArrayList<LineBand>();
      for(LineBand next:lineBands) {
        if(merged.isEmpty()) { merged.add(next); continue; }
        LineBand current=merged.get(merged.size()-1);
        if(next.left<=current.right+minGap) {
          current.right=Math.max(current.right,next.right);
          current.count++;
        } else merged.add(next);
      }
      for(int k=0;k<merged.size()-1;k++) {
        LineBand a=merged.get(k), b=merged.get(k+1);
        int gap=b.left-a.right;
        if(gap>=minGap && a.count>=2 && b.count>=2)
          inferred.add(Integer.valueOf(a.right+gap/2));
      }
    }

    Collections.sort(inferred);
    List<Integer> bounds=new ArrayList<Integer>();
    bounds.add(Integer.valueOf(tableLeft));
    for(Integer x:inferred) {
      if(x.intValue()<=bounds.get(bounds.size()-1).intValue()+tolerance
          || x.intValue()>=tableRight-tolerance) continue;
      if(bounds.size()>1 && x.intValue()-bounds.get(bounds.size()-1).intValue()<minGap) continue;
      bounds.add(x);
    }
    bounds.add(Integer.valueOf(tableRight));
    return bounds;
  }

  private static final class GapCandidate {
    final int x,baselines,maxGap;
    GapCandidate(int x,int baselines,int maxGap) {
      this.x=x; this.baselines=baselines; this.maxGap=maxGap;
    }
  }

  private static final class GapBand {
    final int x,rightStart,baseline,gap;
    GapBand(int x,int rightStart,int baseline,int gap) { this.x=x; this.rightStart=rightStart; this.baseline=baseline; this.gap=gap; }
  }

  private static List<Integer> startsToBounds(List<LineBand> starts,int left,int right) {
    List<Integer> bounds=new ArrayList<Integer>();
    bounds.add(Integer.valueOf(left)); bounds.add(Integer.valueOf(right));
    return bounds;
  }

  private static final class LineBand {
    int left,right,count;
    LineBand(int left,int right) { this.left=left; this.right=right; this.count=0; }
  }

  private static boolean wallInRow(List<Wall> walls,int x,int top,int bottom) {
    int need=Math.min(Math.max(1,(bottom-top)*45/100),14);
    for (Wall w:walls) if (Math.abs(w.x-x)<=6 && Math.min(w.end,bottom)-Math.max(w.start,top)>=need) return true;
    return false;
  }
  private static final class Wall {
    final int x,start,end;
    Wall(int x,int a,int b){this.x=x;start=a;end=b;}
  }
  private static List<Integer> cluster(List<Integer> values,int tolerance) {
    Collections.sort(values); List<Integer> out=new ArrayList<Integer>();
    if(values.isEmpty()) return out;
    int sum=values.get(0),count=1;
    for(int i=1;i<values.size();i++){
      int v=values.get(i);
      if(v-sum/count<=tolerance){sum+=v;count++;}
      else{out.add(sum/count);sum=v;count=1;}
    }
    out.add(sum/count); return out;
  }
  /**
   * Locate the first interval whose right edge is >= value. The lower-bound
   * search preserves the original inclusive-edge rule: a point exactly on a
   * divider belongs to the interval before that divider.
   */
  static int interval(List<Integer> bounds,int value) {
    if (bounds == null || bounds.size() < 2
        || value < bounds.get(0).intValue()
        || value > bounds.get(bounds.size()-1).intValue()) return -1;
    int low = 1, high = bounds.size()-1;
    while (low < high) {
      int mid = low + ((high-low) >>> 1);
      if (bounds.get(mid).intValue() >= value) high = mid;
      else low = mid + 1;
    }
    return low - 1;
  }
  /**
   * Find the nearest existing baseline in logarithmic time. A cell may contain
   * hundreds of words but usually only a small number of visual lines; scanning
   * every baseline for every word made dense tables needlessly quadratic.
   * Ties deliberately prefer the lower baseline, matching the previous
   * ascending-key iteration order.
   */
  static Integer near(TreeMap<Integer,?> map,int value,int tolerance) {
    if (map == null || map.isEmpty() || tolerance < 0) return null;
    Integer lower = map.floorKey(Integer.valueOf(value));
    Integer upper = map.ceilingKey(Integer.valueOf(value));
    if (lower == null) {
      return upper != null && (long)upper.intValue() - value <= tolerance ? upper : null;
    }
    if (upper == null) {
      return (long)value - lower.intValue() <= tolerance ? lower : null;
    }
    long lowerDistance = (long)value - lower.intValue();
    long upperDistance = (long)upper.intValue() - value;
    Integer best = lowerDistance <= upperDistance ? lower : upper;
    return Math.min(lowerDistance, upperDistance) <= tolerance ? best : null;
  }
  private static Field f(Object o,String name) throws Exception {
    Field x=o.getClass().getDeclaredField(name); x.setAccessible(true); return x;
  }
  private static int n(Object o,String name) {
    try{return f(o,name).getInt(o);}catch(Throwable e){return 0;}
  }
  private static boolean z(Object o,String name) {
    try{return f(o,name).getBoolean(o);}catch(Throwable e){return false;}
  }
}