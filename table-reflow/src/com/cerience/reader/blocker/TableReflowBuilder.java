package com.cerience.reader.blocker;

import java.lang.reflect.*;
import java.util.*;

/** Creates a reflow-only row/column view; never mutates the original page blocks. */
public final class TableReflowBuilder {
  private static final String P = "com.cerience.reader.blocker.";
  private TableReflowBuilder() {}

  public static Vector prepare(Object owner) {
    try {
      Vector src = (Vector) f(owner, "blocks").get(owner);
      Vector out = new Vector(src.size() + 8);
      for (int i = 0; i < src.size(); i++) {
        Object b = src.elementAt(i);
        if (n(b, "type") == 3) {
          Vector cells = split(b, owner.getClass().getClassLoader(), i + 1);
          if (cells == null || cells.isEmpty()) out.addElement(b);
          else for (int j = 0; j < cells.size(); j++) out.addElement(cells.elementAt(j));
        } else out.addElement(b);
      }
      return out;
    } catch (Throwable e) {
      try { return (Vector) f(owner, "blocks").get(owner); }
      catch (Throwable ignored) { return new Vector(); }
    }
  }

  private static Vector split(Object table, ClassLoader cl, int tableMarker) throws Exception {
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
    List<Integer> cols=cluster(vx,5), rows=cluster(hy,5);
    if (lines.isEmpty() || cols.size()<3 || rows.size()<2) return null;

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
            col=interval(cols,x1); break;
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
    for (Map.Entry<Integer,TreeMap<Integer,TreeMap<Integer,List<Object>>>> re:cells.entrySet()) {
      int r=re.getKey();
      for (Map.Entry<Integer,TreeMap<Integer,List<Object>>> ce:re.getValue().entrySet()) {
        int c=ce.getKey(), left=cols.get(c), right=cols.get(c+1), top=rows.get(r), bottom=rows.get(r+1);
        Object cell=bctor.newInstance(left,top,right,bottom,n(table,"layer"),n(table,"backgroundColor"),1,n(table,"direction"),n(table,"wMode"));
        for (Map.Entry<Integer,List<Object>> le:ce.getValue().entrySet()) {
          List<Object> ws=le.getValue();
          Collections.sort(ws,new Comparator<Object>() {
            public int compare(Object a,Object b) { return n(a,"xBegin")-n(b,"xBegin"); }
          });
          int x1=Integer.MAX_VALUE,y1=Integer.MAX_VALUE,x2=Integer.MIN_VALUE,y2=Integer.MIN_VALUE,fs=0,base=0;
          for (Object w:ws) {
            x1=Math.min(x1,n(w,"xBegin")); y1=Math.min(y1,n(w,"yBegin"));
            x2=Math.max(x2,n(w,"xEnd")); y2=Math.max(y2,n(w,"yEnd"));
            fs=n(w,"fontSize"); base=n(w,"baseline");
          }
          Object sourceLine=lines.get(0);
          Object newLine=lctor.newInstance(x1,y1,x2,y2,base,n(sourceLine,"layer"),fs,n(sourceLine,"direction"),n(sourceLine,"wMode"));
          for (Object w:ws) addWord.invoke(newLine,w);
          addLine.invoke(cell,newLine);
        }
        if (!((Vector)f(cell,"objs").get(cell)).isEmpty()) {
          markCell(cell, tableMarker);
          out.addElement(cell);
        }
      }
    }
    return out.isEmpty()?null:out;
  }


  private static void markCell(Object cell,int tableMarker) {
    try {
      f(cell,"tableReflowMarker").setInt(cell,-Math.max(1,tableMarker));
    } catch(Throwable ignored) {
      // Marker metadata is optional; do not disrupt text reflow.
    }
  }

  /**
   * Draw a visible cell frame through the same underline-rectangle path that
   * RenderContext already paints for ReflowTextLineObj. A PathColl placed in
   * ReflowBlockObj.objs is not visited by the reflow line-location renderer,
   * so it cannot be used for the visible border.
   *
   * A source-coordinate marker is still stored as a PathColl for hit testing.
   */
  public static void addReflowFrame(Object reflowBlock,Object sourceBlock,int margin) {
    try {
      int marker=f(sourceBlock,"tableReflowMarker").getInt(sourceBlock);
      if(marker>=0) return;

      Vector objs=(Vector)f(reflowBlock,"objs").get(reflowBlock);
      Object firstLine=null;
      for(int i=0;i<objs.size();i++) {
        Object candidate=objs.elementAt(i);
        if(candidate!=null && candidate.getClass().getName().equals(
            "com.cerience.reader.blocker.ReflowTextLineObj")) {
          firstLine=candidate;
          break;
        }
      }
      if(firstLine==null) return;

      int pad=Math.max(3,Math.min(8,margin/2));
      int left=n(reflowBlock,"xBegin")-pad;
      int top=n(reflowBlock,"yBegin")-pad;
      int right=n(reflowBlock,"xEnd")+pad;
      int bottom=n(reflowBlock,"yEnd")+pad;
      if(right<=left || bottom<=top) return;
      int thick=2;
      int width=right-left, height=bottom-top;

      Field underlineField=f(firstLine,"underlines");
      Vector underlines=(Vector)underlineField.get(firstLine);
      if(underlines==null) {
        underlines=new Vector(4,4);
        underlineField.set(firstLine,underlines);
      }
      ClassLoader cl=reflowBlock.getClass().getClassLoader();
      Class<?> rectClass=Class.forName("com.cerience.reader.render.XYRect",true,cl);
      Constructor<?> rectCtor=rectClass.getConstructor(int.class,int.class,int.class,int.class);
      // RenderContext paints each XYRect as a filled rectangle, so four narrow
      // edges form a reliable outline without changing text glyph colors.
      underlines.addElement(rectCtor.newInstance(left,top,width,thick));
      underlines.addElement(rectCtor.newInstance(left,bottom-thick,width,thick));
      underlines.addElement(rectCtor.newInstance(left,top,thick,height));
      underlines.addElement(rectCtor.newInstance(right-thick,top,thick,height));

      int sourceLeft=n(sourceBlock,"xBegin"), sourceTop=n(sourceBlock,"yBegin");
      int sourceRight=n(sourceBlock,"xEnd"), sourceBottom=n(sourceBlock,"yEnd");
      int layer=n(sourceBlock,"layer");
      Object sourceMarker=makePathColl(sourceLeft,sourceTop,sourceRight,sourceBottom,
          layer,0,cl);
      f(sourceMarker,"area").setInt(sourceMarker,marker);
      Class<?> pathColl=Class.forName(P+"PathColl",true,cl);
      Method addPath=reflowBlock.getClass().getMethod("AddPathColl",pathColl);
      addPath.invoke(reflowBlock,sourceMarker);
    } catch(Throwable ignored) {
      // A failed decoration must never break the underlying text reflow.
    }
  }

  private static Object makePathColl(int left,int top,int right,int bottom,
                                     int layer,int color,ClassLoader cl) throws Exception {
    Class<?> pathClass=Class.forName("android.graphics.Path",true,cl);
    Object path=pathClass.getDeclaredConstructor().newInstance();
    boolean visible=color!=0;
    if(visible) {
      pathClass.getMethod("moveTo",float.class,float.class).invoke(path,(float)left,(float)top);
      pathClass.getMethod("lineTo",float.class,float.class).invoke(path,(float)right,(float)top);
      pathClass.getMethod("lineTo",float.class,float.class).invoke(path,(float)right,(float)bottom);
      pathClass.getMethod("lineTo",float.class,float.class).invoke(path,(float)left,(float)bottom);
      pathClass.getMethod("close").invoke(path);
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
    return collCtor.newInstance(pathObj,false,false,layer);
  }

  private static Object copyWord(Object w,ClassLoader cl) throws Exception {
    Class<?> wc=Class.forName(P+"WordObj",true,cl);
    Constructor<?> ctor=wc.getDeclaredConstructor(int.class,int.class,int.class,int.class,int.class,int.class);
    ctor.setAccessible(true);
    Object copy=ctor.newInstance(n(w,"xBegin"),n(w,"yBegin"),n(w,"xEnd"),n(w,"yEnd"),n(w,"baseline"),n(w,"fontSize"));
    f(copy,"firstChar").set(copy,f(w,"firstChar").get(w));
    f(copy,"lastChar").set(copy,f(w,"lastChar").get(w));
    return copy;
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
  private static int interval(List<Integer> b,int v) {
    for(int i=0;i<b.size()-1;i++) if(v>=b.get(i)&&v<=b.get(i+1)) return i;
    return -1;
  }
  private static Integer near(TreeMap<Integer,?> map,int v,int tol) {
    Integer best=null; int dist=Integer.MAX_VALUE;
    for(Integer k:map.keySet()){int d=Math.abs(k-v);if(d<dist){dist=d;best=k;}}
    return dist<=tol?best:null;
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