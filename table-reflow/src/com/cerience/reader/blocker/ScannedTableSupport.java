package com.cerience.reader.blocker;

import java.lang.reflect.*;
import java.util.*;

/**
 * Reflow-only support for scanned tables. It creates a synthetic type-3 block
 * from OCR TextLineObj references and leaves the original page render objects
 * and source Blocker.blocks untouched.
 */
public final class ScannedTableSupport {
  private static final String P="com.cerience.reader.blocker.";
  private ScannedTableSupport(){}

  public static Vector apply(Object owner,Vector source,Vector output,boolean rasterMode){
    try{
      ClassLoader cl=owner.getClass().getClassLoader();
      Grid grid=rasterMode?detectRaster(owner,cl):detectOcr(owner,source,cl,n(owner,"pageWidth"),n(owner,"pageHeight"));
      if(grid==null)return output;
      return applyGrid(source,output,grid,cl);
    }catch(Throwable ignored){return output;}
  }

  private static Vector applyGrid(Vector source,Vector output,Grid grid,ClassLoader cl)throws Exception{
    int rows=grid.ys.length-1,cols=grid.xs.length-1;
    if(rows<2||cols<2)return output;
    ArrayList<ArrayList<ArrayList<Object>>> cells=new ArrayList<ArrayList<ArrayList<Object>>>();
    for(int r=0;r<rows;r++){
      ArrayList<ArrayList<Object>> row=new ArrayList<ArrayList<Object>>();
      for(int c=0;c<cols;c++)row.add(new ArrayList<Object>());
      cells.add(row);
    }
    IdentityHashMap<Object,Boolean> tableLines=new IdentityHashMap<Object,Boolean>();
    IdentityHashMap<Object,Boolean> sourceTextBlocks=new IdentityHashMap<Object,Boolean>();
    IdentityHashMap<Object,Boolean> lastRowBlocks=new IdentityHashMap<Object,Boolean>();
    IdentityHashMap<Object,Integer> lastRowBaseline=new IdentityHashMap<Object,Integer>();
    int assigned=0,populated=0,minLayer=Integer.MAX_VALUE;
    for(int bi=0;bi<source.size();bi++){
      Object block=source.elementAt(bi);
      if(n(block,"type")!=1)continue;
      Vector objs=(Vector)field(block,"objs").get(block);
      boolean hasTableLine=false;
      for(int oi=0;oi<objs.size();oi++){
        Object line=objs.elementAt(oi);
        if(!line.getClass().getName().equals(P+"TextLineObj"))continue;
        int row=interval(grid.ys,n(line,"baseline"));
        int col=interval(grid.xs,n(line,"xBegin"));
        if(row<0||row>=rows||col<0||col>=cols)continue;
        cells.get(row).get(col).add(line);
        tableLines.put(line,Boolean.TRUE);
        hasTableLine=true;assigned++;
        minLayer=Math.min(minLayer,n(line,"layer"));
        if(row==rows-1){
          lastRowBlocks.put(block,Boolean.TRUE);
          Integer previous=lastRowBaseline.get(block);
          int baseline=n(line,"baseline");
          if(previous==null||baseline>previous.intValue())
            lastRowBaseline.put(block,Integer.valueOf(baseline));
        }
      }
      if(hasTableLine)sourceTextBlocks.put(block,Boolean.TRUE);
    }

    // Attach an OCR continuation line directly to the final table row when
    // it belongs to a text block that already contributed text to that row.
    // This deliberately leaves the detected grid unchanged: only the missed
    // trailing line is moved into the final cell, rather than widening the
    // table or changing its row/column boundaries.
    for(int bi=0;bi<source.size();bi++){
      Object block=source.elementAt(bi);
      if(!lastRowBlocks.containsKey(block))continue;
      Vector objs=(Vector)field(block,"objs").get(block);
      Integer lastBaselineValue=lastRowBaseline.get(block);
      if(lastBaselineValue==null)continue;
      int lastBaseline=lastBaselineValue.intValue();
      for(int oi=0;oi<objs.size();oi++){
        Object line=objs.elementAt(oi);
        if(!line.getClass().getName().equals(P+"TextLineObj")||tableLines.containsKey(line))continue;
        int baseline=n(line,"baseline");
        int font=Math.max(12,n(line,"fontSize"));
        if(baseline<=lastBaseline||baseline-lastBaseline>Math.max(24,font*5))continue;
        int x=n(line,"xBegin");
        int col=interval(grid.xs,x);
        if(col<0||col>=cols||x<grid.xs[0]||x>grid.xs[cols])continue;
        cells.get(rows-1).get(col).add(line);
        tableLines.put(line,Boolean.TRUE);
        assigned++;
        minLayer=Math.min(minLayer,n(line,"layer"));
      }
    }
    if(assigned<(grid.raster?2:6))return output;
    for(int r=0;r<rows;r++)for(int c=0;c<cols;c++){
      ArrayList<Object> cell=cells.get(r).get(c);
      if(!cell.isEmpty())populated++;
      Collections.sort(cell,new Comparator<Object>(){
        public int compare(Object a,Object b){
          int y=n(a,"baseline")-n(b,"baseline");
          return y!=0?y:n(a,"xBegin")-n(b,"xBegin");
        }
      });
    }
    if(populated<2)return output;

    Class<?> bc=Class.forName(P+"BlockObj",true,cl);
    Class<?> lc=Class.forName(P+"TextLineObj",true,cl);
    Constructor<?> ctor=bc.getDeclaredConstructor(int.class,int.class,int.class,int.class,
        int.class,int.class,int.class,int.class,int.class);
    ctor.setAccessible(true);
    Object table=ctor.newInstance(grid.xs[0],grid.ys[0],grid.xs[cols],grid.ys[rows],
        minLayer==Integer.MAX_VALUE?grid.layer:minLayer,-1,3,0,0);
    Method addLine=bc.getDeclaredMethod("AddTextLine",lc);addLine.setAccessible(true);
    for(int r=0;r<rows;r++)for(int c=0;c<cols;c++)
      for(Object line:cells.get(r).get(c))addLine.invoke(table,line);
    // AddTextLine computes text bounds; restore the detected table rectangle so
    // the existing BlockZoomDialog crops the complete scanned table.
    setInt(table,"xBegin",grid.xs[0]);setInt(table,"yBegin",grid.ys[0]);
    setInt(table,"xEnd",grid.xs[cols]);setInt(table,"yEnd",grid.ys[rows]);

    // Table Viewer uses a negative-area PathColl marker to select its
    // source-aware crop path. This OCR-scanned table is synthetic (not present
    // in Blocker.blocks), so attach the marker explicitly. Also keep the
    // bottom of a short OCR continuation line as viewer metadata only; do not
    // move the line or alter normal Reflow's table/cell structure.
    int cropBottom=computeViewerTextBottom(source,grid,cells,tableLines);
    // Use a per-object marker rather than source.size()+1: different pages can
    // have the same number of BlockObjs and share one static crop registry.
    int marker=(System.identityHashCode(table)&0x3fffffff)+1;
    TableReflowBuilder.registerScannedTableCropBounds(table,marker,cropBottom);

    Vector result=new Vector(output.size()+1);
    boolean inserted=false,found=false;
    for(int i=0;i<output.size();i++){
      Object block=output.elementAt(i);
      if(sourceTextBlocks.containsKey(block)){
        found=true;
        if(!inserted){result.addElement(table);inserted=true;}
        Object residual=cloneWithoutTableLines(block,tableLines,cl);
        if(residual!=null)result.addElement(residual);
      }else result.addElement(block);
    }
    return found&&inserted?result:output;
  }

  /**
   * Finds the last visible OCR word belonging to the final table cell for
   * Table Viewer cropping. The ordinary Reflow content is not changed.
   *
   * OCR sometimes stores the last wrapped line as a separate TextLineObj and
   * even as a separate source BlockObj. Such a line can be visible in normal
   * Reflow while lying just below the geometric grid inferred from the
   * multi-column baselines. Match it to a populated final-row column by its
   * x-start and close baseline; reject unrelated paragraph headings farther
   * below or in another column.
   */
  private static int computeViewerTextBottom(Vector source,Grid grid,
      ArrayList<ArrayList<ArrayList<Object>>> cells,
      IdentityHashMap<Object,Boolean> tableLines) {
    int rows=grid.ys.length-1,cols=grid.xs.length-1;
    int bottom=grid.ys[rows],lastBaseline=Integer.MIN_VALUE,medianFont=12;
    ArrayList<Integer> fonts=new ArrayList<Integer>();
    ArrayList<ArrayList<Integer>> lastRowAnchors=new ArrayList<ArrayList<Integer>>();
    for(int c=0;c<cols;c++)lastRowAnchors.add(new ArrayList<Integer>());

    // Collect original-PDF word bounds and stable column starts from the last
    // detected row. The grid/cell mapping itself is deliberately untouched.
    for(int c=0;c<cols;c++){
      ArrayList<Object> cell=cells.get(rows-1).get(c);
      for(Object line:cell){
        int baseline=n(line,"baseline");
        lastBaseline=Math.max(lastBaseline,baseline);
        lastRowAnchors.get(c).add(Integer.valueOf(n(line,"xBegin")));
        if(n(line,"fontSize")>0)fonts.add(Integer.valueOf(n(line,"fontSize")));
        bottom=Math.max(bottom,lineBottom(line));
      }
    }
    if(lastBaseline==Integer.MIN_VALUE)return bottom;
    Collections.sort(fonts);
    if(!fonts.isEmpty())medianFont=fonts.get(fonts.size()/2).intValue();
    int baselineWindow=Math.max(32,medianFont*4);
    int xTolerance=Math.max(18,medianFont*2);

    // A continuation must start in a column populated in the last table row
    // and align with that cell's own OCR x-start, not just somewhere inside
    // the full table rectangle. This avoids absorbing the next section title.
    for(int bi=0;bi<source.size();bi++){
      Object block=source.elementAt(bi);
      if(n(block,"type")!=1)continue;
      Vector objs;
      try{objs=(Vector)field(block,"objs").get(block);}catch(Throwable ignored){continue;}
      for(int oi=0;oi<objs.size();oi++){
        Object line=objs.elementAt(oi);
        if(line==null||!line.getClass().getName().equals(P+"TextLineObj")
            ||tableLines.containsKey(line)||n(line,"wMode")!=0)continue;
        int baseline=n(line,"baseline");
        if(baseline<=lastBaseline||baseline-lastBaseline>baselineWindow)continue;
        int col=interval(grid.xs,n(line,"xBegin"));
        if(col<0||col>=cols||lastRowAnchors.get(col).isEmpty())continue;
        boolean aligned=false;
        int x=n(line,"xBegin");
        for(Integer anchor:lastRowAnchors.get(col)){
          if(Math.abs(x-anchor.intValue())<=xTolerance){aligned=true;break;}
        }
        if(!aligned)continue;
        bottom=Math.max(bottom,lineBottom(line));
      }
    }
    return bottom;
  }

  private static int lineBottom(Object line) {
    int bottom=n(line,"yEnd");
    try{
      Object word=field(line,"firstWord").get(line);
      while(word!=null){
        bottom=Math.max(bottom,n(word,"yEnd"));
        word=field(word,"nextWord").get(word);
      }
    }catch(Throwable ignored){}
    return bottom;
  }

  private static Object cloneWithoutTableLines(Object source,IdentityHashMap<Object,Boolean> moved,
      ClassLoader cl)throws Exception{
    Class<?> bc=Class.forName(P+"BlockObj",true,cl);
    Constructor<?> ctor=bc.getDeclaredConstructor(int.class,int.class,int.class,int.class,
        int.class,int.class,int.class,int.class,int.class);ctor.setAccessible(true);
    Object copy=ctor.newInstance(n(source,"xBegin"),n(source,"yBegin"),n(source,"xEnd"),
        n(source,"yEnd"),n(source,"layer"),n(source,"backgroundColor"),n(source,"type"),
        n(source,"direction"),n(source,"wMode"));
    Vector objs=(Vector)field(source,"objs").get(source);
    Method addLine=bc.getDeclaredMethod("AddTextLine",Class.forName(P+"TextLineObj",true,cl));
    Method addObj=bc.getDeclaredMethod("AddObj",Object.class);
    addLine.setAccessible(true);addObj.setAccessible(true);
    int kept=0;
    for(int i=0;i<objs.size();i++){
      Object obj=objs.elementAt(i);
      if(moved.containsKey(obj))continue;
      if(obj.getClass().getName().equals(P+"TextLineObj"))addLine.invoke(copy,obj);
      else addObj.invoke(copy,obj);
      kept++;
    }
    return kept==0?null:copy;
  }

  // Direction 1: inspect the decoded full-page raster for long horizontal and
  // vertical dark runs. Only a coherent grid with >=3 lines each way is used.
  private static Grid detectRaster(Object owner,ClassLoader cl)throws Exception{
    Vector imageColls=(Vector)field(owner,"imageColls").get(owner);
    int pageW=n(owner,"pageWidth"),pageH=n(owner,"pageHeight");
    Grid best=null;long bestArea=0;
    for(int i=0;i<imageColls.size();i++){
      Object coll=imageColls.elementAt(i);
      Vector images=(Vector)field(coll,"imageObjs").get(coll);
      for(int j=0;j<images.size();j++){
        Object image=images.elementAt(j),enc=field(image,"encImgObj").get(image);
        if(enc==null||n(enc,"rotationMirror")!=0)continue;
        Object box=field(image,"userBBox").get(image);
        int bx=n(box,"f166x"),by=n(box,"f167y"),bw=n(box,"width"),bh=n(box,"height");
        if(bw<pageW*65/100||bh<pageH*65/100)continue;
        Object bitmap=enc.getClass().getMethod("getBitmap").invoke(enc);
        if(bitmap==null)continue;
        Class<?> bt=bitmap.getClass();
        int w=((Integer)bt.getMethod("getWidth").invoke(bitmap)).intValue();
        int h=((Integer)bt.getMethod("getHeight").invoke(bitmap)).intValue();
        if(w<300||h<300||w>2500||h>2500)continue;
        Method getPixels=bt.getMethod("getPixels",int[].class,int.class,int.class,
            int.class,int.class,int.class,int.class);
        int[] row=new int[w],run=new int[w],runStart=new int[w],bestRun=new int[w],bestStart=new int[w];
        ArrayList<Line> hsRaw=new ArrayList<Line>();
        for(int y=0;y<h;y++){
          getPixels.invoke(bitmap,row,0,w,0,y,w,1);
          int longest=0,longStart=0,current=0,currentStart=0;
          for(int x=0;x<w;x++){
            if(dark(row[x])){
              if(current==0)currentStart=x;
              current++;
              run[x]++;if(run[x]==1)runStart[x]=y;
              if(run[x]>bestRun[x]){bestRun[x]=run[x];bestStart[x]=runStart[x];}
            }else{current=0;run[x]=0;}
            if(current>longest){longest=current;longStart=currentStart;}
          }
          if(longest>=w*52/100)hsRaw.add(new Line(y,longStart,longStart+longest-1));
        }
        ArrayList<Line> vsRaw=new ArrayList<Line>();
        for(int x=0;x<w;x++)if(bestRun[x]>=h*18/100)
          vsRaw.add(new Line(x,bestStart[x],bestStart[x]+bestRun[x]-1));
        ArrayList<Line> hs=merge(hsRaw,2),vs=merge(vsRaw,2);
        ArrayList<Line> goodH=new ArrayList<Line>(),goodV=new ArrayList<Line>();
        for(Line line:hs){int hits=0;for(Line v:vs)
          if(v.pos>=line.start-4&&v.pos<=line.end+4&&line.pos>=v.start-5&&line.pos<=v.end+5)hits++;
          if(hits>=3)goodH.add(line);
        }
        for(Line line:vs){int hits=0;for(Line q:hs)
          if(line.pos>=q.start-4&&line.pos<=q.end+4&&q.pos>=line.start-5&&q.pos<=line.end+5)hits++;
          if(hits>=3)goodV.add(line);
        }
        if(goodH.size()<3||goodV.size()<3)continue;
        Collections.sort(goodH,new Comparator<Line>(){public int compare(Line a,Line b){return a.pos-b.pos;}});
        Collections.sort(goodV,new Comparator<Line>(){public int compare(Line a,Line b){return a.pos-b.pos;}});
        int[] xs=new int[goodV.size()],ys=new int[goodH.size()];
        for(int k=0;k<xs.length;k++)xs[k]=bx+goodV.get(k).pos*bw/w;
        for(int k=0;k<ys.length;k++)ys[k]=by+goodH.get(k).pos*bh/h;
        long area=(long)(xs[xs.length-1]-xs[0])*(long)(ys[ys.length-1]-ys[0]);
        if(area>bestArea&&xs[xs.length-1]-xs[0]>pageW/5&&ys[ys.length-1]-ys[0]>pageH/10){
          bestArea=area;best=new Grid(xs,ys,n(coll,"layer"),true);
        }
      }
    }
    return best;
  }

  // Direction 2: derive row bands from repeated OCR baselines and columns from
  // repeated x-start anchors. No image pixels or PathColl objects are queried.
  private static Grid detectOcr(Object owner,Vector source,ClassLoader cl,int pageW,int pageH)throws Exception{
    ArrayList<Object> lines=new ArrayList<Object>();
    for(int i=0;i<source.size();i++){
      Object block=source.elementAt(i);if(n(block,"type")!=1)continue;
      Vector objs=(Vector)field(block,"objs").get(block);
      for(int j=0;j<objs.size();j++){
        Object line=objs.elementAt(j);
        if(line.getClass().getName().equals(P+"TextLineObj")&&n(line,"wMode")==0)lines.add(line);
      }
    }
    if(lines.size()<6)return null;
    Collections.sort(lines,new Comparator<Object>(){public int compare(Object a,Object b){return n(a,"baseline")-n(b,"baseline");}});
    ArrayList<Integer> fonts=new ArrayList<Integer>();
    for(Object line:lines)if(n(line,"fontSize")>0)fonts.add(n(line,"fontSize"));
    Collections.sort(fonts);int font=fonts.isEmpty()?12:fonts.get(fonts.size()/2);
    int tolerance=Math.max(5,font/2);
    ArrayList<Band> bands=new ArrayList<Band>();
    for(Object line:lines){
      Band target=null;
      for(int i=bands.size()-1;i>=0;i--){Band b=bands.get(i);if(n(line,"baseline")-b.y>tolerance*2)break;
        if(Math.abs(n(line,"baseline")-b.y)<=tolerance){target=b;break;}}
      if(target==null)bands.add(new Band(n(line,"baseline"),line));
      else{target.lines.add(line);target.y=(target.y*(target.lines.size()-1)+n(line,"baseline"))/target.lines.size();}
    }
    ArrayList<Band> rows=new ArrayList<Band>();
    for(Band b:bands)if(anchorCount(b.lines,Math.max(24,font*2))>=2)rows.add(b);
    if(rows.size()<3)return null;
    int minX=Integer.MAX_VALUE,maxX=Integer.MIN_VALUE,minY=Integer.MAX_VALUE,maxY=Integer.MIN_VALUE,layer=Integer.MAX_VALUE;
    ArrayList<Integer> anchors=new ArrayList<Integer>();
    for(Band b:rows)for(Object line:b.lines){
      minX=Math.min(minX,n(line,"xBegin"));maxX=Math.max(maxX,n(line,"xEnd"));
      minY=Math.min(minY,n(line,"yBegin"));maxY=Math.max(maxY,n(line,"yEnd"));
      layer=Math.min(layer,n(line,"layer"));addAnchor(anchors,n(line,"xBegin"),Math.max(24,font*2));
    }
    // Borderless tables may have a picture-only column. OCR anchors alone
    // then stop at the last text column and incorrectly shrink the table.
    // Include only medium-sized images whose vertical range overlaps the
    // multi-column OCR region; ignore full-page scans/background images.
    int textMinY=minY,textMaxY=maxY;
    int imageRight=maxX,imageLeft=Integer.MAX_VALUE;
    try{
      Vector imageColls=(Vector)field(owner,"imageColls").get(owner);
      for(int ci=0;ci<imageColls.size();ci++){
        Object coll=imageColls.elementAt(ci);
        Vector images=(Vector)field(coll,"imageObjs").get(coll);
        for(int ii=0;ii<images.size();ii++){
          Object image=images.elementAt(ii);
          Object box=field(image,"userBBox").get(image);
          int ix=n(box,"f166x"),iy=n(box,"f167y"),iw=n(box,"width"),ih=n(box,"height");
          if(iw<font*4||ih<font*4||iw>pageW*55/100||ih>pageH*55/100)continue;
          if(iy+ih<textMinY-font*3||iy>textMaxY+font*3)continue;
          // A picture-only column must extend the text region to the right;
          // unrelated illustrations embedded between paragraphs are ignored.
          if(ix<maxX-font*3)continue;
          imageLeft=Math.min(imageLeft,ix);
          imageRight=Math.max(imageRight,ix+iw);
          minY=Math.min(minY,iy);
          maxY=Math.max(maxY,iy+ih);
          layer=Math.min(layer,n(coll,"layer"));
        }
      }
    }catch(Throwable ignored){}
    if(imageLeft!=Integer.MAX_VALUE)addAnchor(anchors,imageLeft,Math.max(24,font*2));
    Collections.sort(anchors);
    if(anchors.size()<2||anchors.size()>5||textMaxY-textMinY<Math.max(80,pageH/12))return null;
    int[] xs=new int[anchors.size()+1],ys=new int[rows.size()+1];
    xs[0]=Math.max(0,minX-font);
    for(int i=1;i<anchors.size();i++)xs[i]=(anchors.get(i-1)+anchors.get(i))/2;
    xs[xs.length-1]=Math.min(pageW,Math.max(maxX+font,imageRight));
    for(int i=1;i<xs.length;i++)if(xs[i]<=xs[i-1])return null;
    ys[0]=Math.max(0,minY-font);
    for(int i=1;i<rows.size();i++){
      int prevBottom=Integer.MIN_VALUE,nextTop=Integer.MAX_VALUE;
      for(Object line:rows.get(i-1).lines)prevBottom=Math.max(prevBottom,n(line,"yEnd"));
      for(Object line:rows.get(i).lines)nextTop=Math.min(nextTop,n(line,"yBegin"));
      ys[i]=(prevBottom+nextTop)/2;
    }
    ys[ys.length-1]=Math.min(pageH,maxY+font);
    for(int i=1;i<ys.length;i++)if(ys[i]<=ys[i-1])return null;
    return new Grid(xs,ys,layer==Integer.MAX_VALUE?0:layer,false);
  }

  private static int anchorCount(List<Object> lines,int tolerance){
    ArrayList<Integer> anchors=new ArrayList<Integer>();
    for(Object line:lines)addAnchor(anchors,n(line,"xBegin"),tolerance);
    return anchors.size();
  }
  private static void addAnchor(ArrayList<Integer> anchors,int x,int tolerance){
    for(int i=0;i<anchors.size();i++)if(Math.abs(anchors.get(i)-x)<=tolerance){
      anchors.set(i,(anchors.get(i)+x)/2);return;
    }
    anchors.add(x);
  }
  private static boolean dark(int color){
    int gray=(((color>>16)&255)*30+((color>>8)&255)*59+(color&255)*11)/100;
    return gray<190;
  }
  private static ArrayList<Line> merge(ArrayList<Line> raw,int tolerance){
    ArrayList<Line> out=new ArrayList<Line>();if(raw.isEmpty())return out;
    int p=raw.get(0).pos,sum=p,count=1,start=raw.get(0).start,end=raw.get(0).end;
    for(int i=1;i<raw.size();i++){Line l=raw.get(i);
      if(l.pos-p<=tolerance){sum+=l.pos;count++;start=Math.min(start,l.start);end=Math.max(end,l.end);}
      else{out.add(new Line(sum/count,start,end));sum=l.pos;count=1;start=l.start;end=l.end;}
      p=l.pos;
    }
    out.add(new Line(sum/count,start,end));return out;
  }
  private static int interval(int[] bounds,int value){
    if(bounds==null||bounds.length<2||value<bounds[0]||value>bounds[bounds.length-1])return -1;
    int low=1,high=bounds.length-1;
    while(low<high){int mid=(low+high)>>>1;if(bounds[mid]>=value)high=mid;else low=mid+1;}
    return low-1;
  }
  private static int n(Object o,String name){try{return field(o,name).getInt(o);}catch(Throwable e){return 0;}}
  private static void setInt(Object o,String name,int value)throws Exception{field(o,name).setInt(o,value);}
  private static Field field(Object o,String name)throws Exception{
    for(Class<?> c=o.getClass();c!=null&&c!=Object.class;c=c.getSuperclass()){
      try{Field f=c.getDeclaredField(name);f.setAccessible(true);return f;}catch(NoSuchFieldException ignored){}
    }
    throw new NoSuchFieldException(name);
  }
  private static final class Grid{
    final int[] xs,ys;final int layer;final boolean raster;
    Grid(int[] x,int[] y,int l,boolean r){xs=x;ys=y;layer=l;raster=r;}
  }
  private static final class Line{
    final int pos,start,end;Line(int p,int s,int e){pos=p;start=s;end=e;}
  }
  private static final class Band{
    int y;final ArrayList<Object> lines=new ArrayList<Object>();
    Band(int y,Object line){this.y=y;lines.add(line);}
  }
}