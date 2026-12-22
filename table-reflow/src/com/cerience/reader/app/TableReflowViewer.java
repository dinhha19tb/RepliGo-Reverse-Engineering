package com.cerience.reader.app;

import java.lang.reflect.*;
import java.util.Vector;
import java.util.Collections;
import java.util.WeakHashMap;

/**
 * Long-press bridge for cell-split tables.
 * It locates the synthetic cell by its reflow-space bounds, then crops the
 * original PDF page bitmap using the source-coordinate rectangle markers.
 * All Android/RepliGo types are accessed reflectively so the helper remains
 * independently compilable by the lightweight CI javac step.
 */
public final class TableReflowViewer {
  // A long-press may be delivered through more than one platform path.
  // Keep the MotionEvent identity briefly (weakly) so one gesture can only
  // create one dialog.
  // MotionEvent instances are pooled and may be recycled/reused by Android.
  // Key by the RenderView and the gesture's downTime instead of the event object,
  // so a later long-press cannot be mistaken for an earlier recycled event.
  private static final java.util.Map<Object, Long> SHOWN_GESTURES =
      Collections.synchronizedMap(new WeakHashMap<Object, Long>());
  private TableReflowViewer() {}

  public static boolean show(Object view, Object event) {
    if (view == null || event == null) return false;
    long gestureDownTime;
    try {
      gestureDownTime = ((Number)call(event, "getDownTime", new Class<?>[0])).longValue();
    } catch (Throwable unavailable) {
      try {
        gestureDownTime = ((Number)call(event, "getEventTime", new Class<?>[0])).longValue();
      } catch (Throwable noTimestamp) {
        return fallback(view, event);
      }
    }
    synchronized (SHOWN_GESTURES) {
      Long previous = SHOWN_GESTURES.get(view);
      if (previous != null && previous.longValue() == gestureDownTime) return true;
      SHOWN_GESTURES.put(view, Long.valueOf(gestureDownTime));
    }
    boolean tableHit = false;
    try {
      Object state = call(view, "getRenderState", new Class<?>[0]);
      if (state == null) return fallback(view, event);
      Object pdf = field(state, "pdfRender");
      if (pdf == null) return fallback(view, event);

      float sx = ((Number)call(event, "getX", new Class<?>[0])).floatValue();
      float sy = ((Number)call(event, "getY", new Class<?>[0])).floatValue();
      ClassLoader cl = view.getClass().getClassLoader();

      // Try both page sources. pageNum is the active Reflow page, while
      // getPageFromPoint() is the legacy hit-test used by build #34. Depending
      // on scroll position and the original-page layout, either can be stale.
      int activePage = number(field(state, "pageNum"));
      Object rc = field(state, "rc");
      int pointPage = 0;
      if (rc != null) {
        try {
          Class<?> xyPoint = Class.forName("com.cerience.reader.render.XYPoint", true, cl);
          Object screenPoint = xyPoint.getConstructor(int.class, int.class)
              .newInstance(Math.round(sx), Math.round(sy));
          pointPage = ((Number)call(rc, "getPageFromPoint",
              new Class<?>[]{xyPoint}, screenPoint)).intValue();
        } catch (Throwable ignored) {}
      }

      int[] candidates = new int[]{activePage, pointPage};
      int page = 0, reflowX = 0, reflowY = 0;
      Vector blocks = null;
      int[] hit = null;
      for (int candidateIndex = 0; candidateIndex < candidates.length; candidateIndex++) {
        int candidatePage = candidates[candidateIndex];
        if (candidatePage <= 0 || (candidateIndex == 1 && candidatePage == candidates[0])) continue;
        Object pagePoint = call(view, "getPagePoint",
            new Class<?>[]{int.class, float.class, float.class}, candidatePage, sx, sy);
        if (pagePoint == null) continue;
        int candidateX = number(field(pagePoint, "x"));
        int candidateY = number(field(pagePoint, "y"));
        Vector candidateBlocks = (Vector)call(pdf, "getReflowBlocks",
            new Class<?>[]{int.class}, candidatePage);
        if (candidateBlocks == null || candidateBlocks.isEmpty()) continue;
        int[] candidateHit = findMarker(candidateBlocks, candidateX, candidateY);
        if (candidateHit != null) {
          page = candidatePage;
          reflowX = candidateX;
          reflowY = candidateY;
          blocks = candidateBlocks;
          hit = candidateHit;
          break;
        }
        logMiss(candidatePage, candidateX, candidateY, candidateBlocks);
      }
      if (hit == null) return fallback(view, event);
      tableHit = true;
      Class<?> bitmap = Class.forName("android.graphics.Bitmap", true, cl);

      // Table 1 is the untouched source graphic emitted before the synthetic
      // Table 2 cells. When the actual hit is that original block, use the
      // native table-zoom crop path against that exact block only. Do not call
      // BlockZoomDialog.show() here: its reverse scan can select an overlapping
      // synthetic cell/frame instead of the original table.
      Object hitBlock = blocks.elementAt(hit[1]);
      Object originalTableBlock = findOriginalTableBlock(blocks, hit[0]);
      if (hitBlock == originalTableBlock) {
        if (showOriginalBlockZoom(view, rc, originalTableBlock, page, bitmap, cl))
          return true;
        logFailure("Original Table 1 zoom bitmap unavailable (page=" + page + ")", null);
        return false;
      }

      // The marker PathColl itself stores the original PDF-space rectangle.
      // Do not search preceding type-3 Reflow blocks: those are transformed
      // graphics and may be a synthetic one-cell frame, not the source table.
      // The marker bounds are in the ORIGINAL PDF page coordinate space.
      // Never pass them through RenderView.getScreenRect(): in Reflow that
      // matrix maps the reflowed layout, not the original PDF page.
      Object pageBitmap = call(pdf, "getPageBitmap", new Class<?>[]{int.class}, page);
      if (pageBitmap != null) {
        // Prefer the original PDF page bitmap when the page cache has one.
        Object pageCache = field(pdf, "pageCache");
        int pdfWidth = ((Number)call(pageCache, "getPageWidth", new Class<?>[]{int.class}, page)).intValue();
        int pdfHeight = ((Number)call(pageCache, "getPageHeight", new Class<?>[]{int.class}, page)).intValue();
        int bw = ((Number)call(pageBitmap, "getWidth", new Class<?>[0])).intValue();
        int bh = ((Number)call(pageBitmap, "getHeight", new Class<?>[0])).intValue();
        if (pdfWidth > 0 && pdfHeight > 0 && bw > 0 && bh > 0) {
          int leftPdf = hit[2], topPdf = hit[3], rightPdf = hit[4], bottomPdf = hit[5];

          // The source graphic's marker can end a little above the final OCR
          // baseline. Table Viewer must include the complete text that RepliGo
          // already stores inside the original table block, without changing
          // the synthetic cell structure or the normal Reflow layout.
          Object sourceTable = findOriginalTableBlock(blocks, hit[0]);
          bottomPdf = Math.max(bottomPdf, lastTextLineBottom(sourceTable, bottomPdf));

          int left = (int)((long)leftPdf * bw / pdfWidth);
          int top = (int)((long)topPdf * bh / pdfHeight);
          int right = (int)(((long)rightPdf * bw + pdfWidth - 1) / pdfWidth);
          int bottom = (int)(((long)bottomPdf * bh + pdfHeight - 1) / pdfHeight);
          left = Math.max(0, Math.min(bw, left));
          top = Math.max(0, Math.min(bh, top));
          right = Math.max(0, Math.min(bw, right));
          bottom = Math.max(0, Math.min(bh, bottom));
          if (right > left && bottom > top) {
            Object crop = bitmap.getMethod("createBitmap", bitmap, int.class, int.class, int.class, int.class)
                .invoke(null, pageBitmap, left, top, right-left, bottom-top);
            if (crop != null) {
              showViewer(view, crop, cl);
              return true;
            }
          }
        }
      }

      // Reflow mode may not retain the original PDF page bitmap in PageCache.
      // Crop the tagged original table graphic from the current Reflow canvas,
      // never the synthetic one-cell border block.
      if (showOriginalTableFromReflow(view, rc, blocks, hit[0], page, bitmap, cl)) return true;
      logFailure("Original table bitmap unavailable (page=" + page + ", marker=" + hit[0] + ")", null);
      return false;
    } catch (Throwable failure) {
      logFailure("Table Reflow viewer failed", failure);
      // If this was a table-cell hit, do not invoke the generic block zoom:
      // that path selects the adjacent synthetic frame and shows one cell.
      return tableHit ? false : fallback(view, event);
    }
  }


  /**
   * A tap on a synthetic table cell selects the word under the finger using
   * RepliGo's native ObjRange/selection renderer. Returning false leaves all
   * non-table taps to the normal link, annotation and overlay-bar handlers.
   */
  public static boolean selectWord(Object view, Object event) {
    if (view == null || event == null) return false;
    try {
      Object state = call(view, "getRenderState", new Class<?>[0]);
      if (state == null) return false;
      Object pdf = field(state, "pdfRender");
      if (pdf == null) return false;
      float sx = ((Number)call(event, "getX", new Class<?>[0])).floatValue();
      float sy = ((Number)call(event, "getY", new Class<?>[0])).floatValue();
      ClassLoader cl = view.getClass().getClassLoader();
      int activePage = number(field(state, "pageNum"));
      int pointPage = 0;
      Object rc = field(state, "rc");
      if (rc != null) {
        try {
          Class<?> xyPoint = Class.forName("com.cerience.reader.render.XYPoint", true, cl);
          Object screenPoint = xyPoint.getConstructor(int.class, int.class)
              .newInstance(Math.round(sx), Math.round(sy));
          pointPage = ((Number)call(rc, "getPageFromPoint",
              new Class<?>[]{xyPoint}, screenPoint)).intValue();
        } catch (Throwable ignored) {}
      }

      int[] candidates = new int[]{activePage, pointPage};
      int page = 0;
      Object pagePoint = null;
      for (int i = 0; i < candidates.length; i++) {
        int candidate = candidates[i];
        if (candidate <= 0 || (i == 1 && candidate == candidates[0])) continue;
        Object candidatePoint = call(view, "getPagePoint",
            new Class<?>[]{int.class, float.class, float.class}, candidate, sx, sy);
        if (candidatePoint == null) continue;
        Vector blocks = (Vector)call(pdf, "getReflowBlocks",
            new Class<?>[]{int.class}, candidate);
        if (blocks == null || blocks.isEmpty()) continue;
        if (findMarker(blocks, number(field(candidatePoint, "x")),
            number(field(candidatePoint, "y"))) != null) {
          page = candidate;
          pagePoint = candidatePoint;
          break;
        }
      }
      if (pagePoint == null) return false;

      boolean readMode = bool(field(state, "readMode"));
      Class<?> pointClass = pagePoint.getClass();
      Object range = call(pdf, "getObjRangeFromPoints",
          new Class<?>[]{pointClass, pointClass, boolean.class, boolean.class,
              boolean.class, boolean.class, int.class},
          pagePoint, pagePoint, false, readMode, false, true, page);
      if (range == null) return false;

      setField(view, "selectionRange", range);
      setField(view, "selectionMode", Integer.valueOf(2));
      setField(view, "selectionTool", Integer.valueOf(0));
      setField(view, "selectionBlockObj", null);
      call(view, "invalidate", new Class<?>[0]);
      call(view, "startActionMode", new Class<?>[0]);
      return true;
    } catch (Throwable failure) {
      logFailure("Table Reflow tap selection failed", failure);
      return false;
    }
  }

  private static void setField(Object target, String name, Object value) throws Exception {
    Class<?> type = target.getClass();
    while (type != null) {
      try {
        Field f = type.getDeclaredField(name);
        f.setAccessible(true);
        if (f.getType() == int.class && value instanceof Number) {
          f.setInt(target, ((Number)value).intValue());
        } else {
          f.set(target, value);
        }
        return;
      } catch (NoSuchFieldException ignored) {
        type = type.getSuperclass();
      }
    }
    throw new NoSuchFieldException(name);
  }

  private static void logMiss(int page, int x, int y, Vector blocks) {
    try {
      StringBuilder details = new StringBuilder();
      details.append("page=").append(page).append(" point=").append(x).append(',').append(y)
          .append(" blocks=").append(blocks == null ? -1 : blocks.size());
      if (blocks != null) {
        int shown = 0;
        for (int i = blocks.size()-1; i >= 0 && shown < 12; i--) {
          Object block = blocks.elementAt(i);
          Vector objs = (Vector)field(block, "objs");
          boolean marked = false;
          if (objs != null) for (int j=0;j<objs.size();j++) {
            Object obj=objs.elementAt(j);
            if (isPathColl(obj) && number(field(obj,"area")) < 0) { marked=true; break; }
          }
          if (marked) {
            details.append(" [").append(i).append(":")
                .append(number(field(block,"type"))).append(' ')
                .append(number(field(block,"xBegin"))).append(',')
                .append(number(field(block,"yBegin"))).append('-')
                .append(number(field(block,"xEnd"))).append(',')
                .append(number(field(block,"yEnd"))).append(']');
            shown++;
          }
        }
      }
      Class.forName("android.util.Log").getMethod("d", String.class, String.class)
          .invoke(null, "TableReflowViewer", details.toString());
    } catch (Throwable ignored) {}
  }

  private static void logFailure(String message, Throwable failure) {
    try {
      Class<?> log = Class.forName("android.util.Log");
      log.getMethod("e", String.class, String.class, Throwable.class)
          .invoke(null, "TableReflowViewer", message, failure);
    } catch (Throwable ignored) {}
  }

  /**
   * Hit-test against the actual Reflow table frame, not ReflowBlockObj's
   * text-only bounds. AddReflowTextLine() derives those bounds from glyphs,
   * so blank padding inside a cell and the outer frame are outside the block.
   *
   * Each synthetic table cell carries one negative-area source marker
   * (original PDF coordinates) plus visible frame PathColls (Reflow
   * coordinates). The negative marker identifies the source table; the
   * positive-area paths define the clickable cell rectangle.
   */
  /**
   * Returns {negative source marker, index of the synthetic text cell,
   * original PDF left, top, right and bottom}. The marker PathColl is kept
   * on each synthetic cell and retains the full source-table rectangle.
   * The visible cell frame is a sibling type-3 block, so include that sibling
   * in hit-testing as well as the text block's glyph bounds.
   */
  private static int[] findMarker(Vector blocks, int x, int y) throws Exception {
    for (int i = blocks.size()-1; i >= 0; i--) {
      Object block = blocks.elementAt(i);
      Vector objs = (Vector)field(block, "objs");
      if (objs == null || objs.isEmpty()) continue;

      int marker = 0;
      Object sourceMarker = null;
      int frameLeft = Integer.MAX_VALUE, frameTop = Integer.MAX_VALUE;
      int frameRight = Integer.MIN_VALUE, frameBottom = Integer.MIN_VALUE;
      for (int j = 0; j < objs.size(); j++) {
        Object obj = objs.elementAt(j);
        if (!isPathColl(obj)) continue;
        int area = number(field(obj, "area"));
        if (area < 0) {
          marker = area;
          sourceMarker = obj;
          continue;
        }

        // Restore build #34's positive PathColl hit area. In newer builders
        // these paths may live on a separate frame block instead of the text
        // block, so inspect every marked block rather than assuming adjacency.
        int l = number(field(obj, "xBegin"));
        int t = number(field(obj, "yBegin"));
        int r = number(field(obj, "xEnd"));
        int b = number(field(obj, "yEnd"));
        if (r > l && b > t) {
          frameLeft = Math.min(frameLeft, l);
          frameTop = Math.min(frameTop, t);
          frameRight = Math.max(frameRight, r);
          frameBottom = Math.max(frameBottom, b);
        }
      }
      if (marker >= 0 || sourceMarker == null) continue;

      boolean inFrame = frameLeft < frameRight && frameTop < frameBottom
          && x >= frameLeft && x < frameRight && y >= frameTop && y < frameBottom;
      boolean inBlock = x >= number(field(block, "xBegin"))
          && x < number(field(block, "xEnd"))
          && y >= number(field(block, "yBegin"))
          && y < number(field(block, "yEnd"));

      // Compatibility with intermediate builds that kept a separate type-3
      // frame as the next block but did not yet copy the source marker to it.
      boolean inSiblingFrame = false;
      if (!inFrame && !inBlock && i + 1 < blocks.size()) {
        Object sibling = blocks.elementAt(i + 1);
        if (number(field(sibling, "type")) == 3) {
          int l = number(field(sibling, "xBegin"));
          int t = number(field(sibling, "yBegin"));
          int r = number(field(sibling, "xEnd"));
          int b = number(field(sibling, "yEnd"));
          inSiblingFrame = r > l && b > t && x >= l && x < r && y >= t && y < b;
        }
      }

      if (inFrame || inBlock || inSiblingFrame) {
        return new int[]{marker, i,
            number(field(sourceMarker, "xBegin")), number(field(sourceMarker, "yBegin")),
            number(field(sourceMarker, "xEnd")), number(field(sourceMarker, "yEnd"))};
      }
    }
    return null;
  }

  /**
   * Apply the table-zoom branch's block-to-screen crop to the original Table 1
   * block only. This is intentionally separate from the synthetic Table 2
   * path below, whose full-table source crop and cell hit-testing stay intact.
   */
  private static boolean showOriginalBlockZoom(Object view,Object rc,Object original,
      int page,Class<?> bitmap,ClassLoader cl) throws Exception {
    if (original == null || rc == null) return false;
    Object canvasBitmap = field(rc, "bm");
    if (canvasBitmap == null) return false;

    Class<?> rectClass = Class.forName("com.cerience.reader.render.XYRect", true, cl);
    int leftPdf = number(field(original, "xBegin"));
    int topPdf = number(field(original, "yBegin"));
    int rightPdf = number(field(original, "xEnd"));
    int bottomPdf = lastReflowBlockBottom(original, number(field(original, "yEnd")));
    if (rightPdf <= leftPdf || bottomPdf <= topPdf) return false;
    Object blockRect = rectClass.getConstructor(int.class,int.class,int.class,int.class)
        .newInstance(leftPdf, topPdf, rightPdf-leftPdf, bottomPdf-topPdf);
    Object screenRect = call(view, "getScreenRect",
        new Class<?>[]{int.class,rectClass}, page, blockRect);
    if (screenRect == null) return false;

    int bw = ((Number)call(canvasBitmap,"getWidth",new Class<?>[0])).intValue();
    int bh = ((Number)call(canvasBitmap,"getHeight",new Class<?>[0])).intValue();
    int left = Math.max(0, Math.min(bw, number(field(screenRect,"left"))));
    int top = Math.max(0, Math.min(bh, number(field(screenRect,"top"))));
    int right = Math.max(0, Math.min(bw, number(field(screenRect,"right"))));
    int bottom = Math.max(0, Math.min(bh, number(field(screenRect,"bottom"))));
    if (right <= left || bottom <= top) return false;

    Object crop = bitmap.getMethod("createBitmap",bitmap,int.class,int.class,int.class,int.class)
        .invoke(null,canvasBitmap,left,top,right-left,bottom-top);
    if (crop == null) return false;
    showViewer(view,crop,cl);
    return true;
  }

  private static boolean showOriginalTableFromReflow(Object view,Object rc,Vector blocks,
      int marker,int page,Class<?> bitmap,ClassLoader cl) throws Exception {
    Object original = findOriginalTableBlock(blocks, marker);
    if (original == null) return false;
    Object canvasBitmap = field(rc, "bm");
    if (canvasBitmap == null) return false;

    Class<?> rectClass = Class.forName("com.cerience.reader.render.XYRect", true, cl);
    int x = number(field(original,"xBegin"));
    int y = number(field(original,"yBegin"));
    int right = number(field(original,"xEnd"));
    int bottom = lastReflowBlockBottom(original, number(field(original,"yEnd")));
    if (right <= x || bottom <= y) return false;
    Object blockRect = rectClass.getConstructor(int.class,int.class,int.class,int.class)
        .newInstance(x,y,right-x,bottom-y);
    Object screenRect = call(view, "getScreenRect",
        new Class<?>[]{int.class,rectClass}, page, blockRect);
    if (screenRect == null) return false;

    int bw = ((Number)call(canvasBitmap,"getWidth",new Class<?>[0])).intValue();
    int bh = ((Number)call(canvasBitmap,"getHeight",new Class<?>[0])).intValue();
    int left = Math.max(0, Math.min(bw, number(field(screenRect,"left"))));
    int top = Math.max(0, Math.min(bh, number(field(screenRect,"top"))));
    int screenRight = Math.max(0, Math.min(bw, number(field(screenRect,"right"))));
    int screenBottom = Math.max(0, Math.min(bh, number(field(screenRect,"bottom"))));
    if (screenRight <= left || screenBottom <= top) return false;

    Object crop = bitmap.getMethod("createBitmap",bitmap,int.class,int.class,int.class,int.class)
        .invoke(null,canvasBitmap,left,top,screenRight-left,screenBottom-top);
    if (crop == null) return false;
    showViewer(view,crop,cl);
    return true;
  }

  /**
   * Return the lowest source-PDF y coordinate occupied by text lines inside
   * the original table graphic. The table marker is based on the graphic
   * bounds, which can be slightly shorter than the final OCR text baseline.
   * Reading TextLineObj/WordObj bounds from that same original block avoids
   * adding an arbitrary crop margin that could include the paragraph below.
   */
  /**
   * Return the bottom of the source OCR words transformed into the current
   * ReflowBlockObj coordinate space. The bitmap-cache crop uses PDF coordinates
   * and must call lastTextLineBottom(); canvas/screen crops use Reflow
   * coordinates and must apply the block's scale and translateY.
   */
  private static int lastReflowBlockBottom(Object reflowBlock, int fallbackBottom) {
    if (reflowBlock == null) return fallbackBottom;
    try {
      int sourceBottom=lastTextLineBottom(reflowBlock,Integer.MIN_VALUE);
      if(sourceBottom==Integer.MIN_VALUE)return fallbackBottom;
      int numerator=number(field(reflowBlock,"scaleNumerator"));
      int denominator=number(field(reflowBlock,"scaleDenominator"));
      int translateY=number(field(reflowBlock,"translateY"));
      if(numerator<=0||denominator<=0)return fallbackBottom;
      long mapped=((long)sourceBottom*(long)numerator)/(long)denominator+(long)translateY;
      if(mapped>Integer.MAX_VALUE)mapped=Integer.MAX_VALUE;
      if(mapped<Integer.MIN_VALUE)mapped=Integer.MIN_VALUE;
      return Math.max(fallbackBottom,(int)mapped);
    } catch(Throwable ignored) {
      return fallbackBottom;
    }
  }

  private static int lastTextLineBottom(Object sourceTable, int fallbackBottom) {
    if (sourceTable == null) return fallbackBottom;
    int bottom = fallbackBottom;
    try {
      Vector objs = (Vector)field(sourceTable, "objs");
      if (objs == null) return fallbackBottom;
      int marker = 0;
      for (int i = 0; i < objs.size(); i++) {
        Object obj = objs.elementAt(i);
        if (obj == null) continue;
        if (isPathColl(obj)) {
          int area = number(field(obj, "area"));
          if (area < 0) marker = -area;
          continue;
        }
        if (!"com.cerience.reader.blocker.TextLineObj".equals(obj.getClass().getName()))
          continue;
        Object word = field(obj, "firstWord");
        while (word != null) {
          bottom = Math.max(bottom, number(field(word, "yEnd")));
          word = field(word, "nextWord");
        }
      }
      // The untouched source graphic often contains only image/path objects,
      // not OCR TextLineObjs. TableReflowBuilder records the final original-PDF
      // word baseline while it partitions the source table into synthetic
      // cells. Use that source-space value, never the reflow-space cell bounds.
      if (marker > 0) {
        Class<?> builder = Class.forName("com.cerience.reader.blocker.TableReflowBuilder", true,
            sourceTable.getClass().getClassLoader());
        Method sourceBottom = builder.getMethod("sourceTextBottom", int.class, int.class);
        bottom = ((Number) sourceBottom.invoke(null, marker, bottom)).intValue();
      }
    } catch (Throwable ignored) {
      return fallbackBottom;
    }
    return bottom;
  }

  private static Object findOriginalTableBlock(Vector blocks,int marker) throws Exception {
    if (blocks == null) return null;
    // The untouched source table is emitted before its synthetic cells and
    // their frame blocks, so the first matching type-3 block is the original.
    for (int i=0;i<blocks.size();i++) {
      Object block=blocks.elementAt(i);
      if (number(field(block,"type")) != 3) continue;
      Vector objs=(Vector)field(block,"objs");
      if (objs == null) continue;
      for (int j=0;j<objs.size();j++) {
        Object obj=objs.elementAt(j);
        if (isPathColl(obj) && number(field(obj,"area")) == marker) return block;
      }
    }
    return null;
  }

  private static void showViewer(Object view,Object crop,ClassLoader cl) throws Exception {
    Object context=call(view,"getContext",new Class<?>[0]);
    Class<?> bitmap=Class.forName("android.graphics.Bitmap",true,cl);
    Class<?> dialog=Class.forName("com.cerience.reader.app.BlockZoomDialog",true,cl);
    Method showViewer=dialog.getDeclaredMethod("showViewer",
        Class.forName("android.content.Context",true,cl),bitmap,int.class);
    showViewer.setAccessible(true);
    showViewer.invoke(null,context,crop,3);
  }

  private static Object blockRect(int[] hit, ClassLoader cl) throws Exception {
    if(hit==null || hit.length<6) throw new IllegalArgumentException("Missing source table bounds");
    Class<?> rectClass = Class.forName("com.cerience.reader.render.XYRect", true, cl);
    Object rect = rectClass.getConstructor().newInstance();
    int left=hit[2], top=hit[3], right=hit[4], bottom=hit[5];
    if(right<=left || bottom<=top) throw new IllegalArgumentException("Invalid source table bounds");
    rectClass.getField("x").setInt(rect, left);
    rectClass.getField("y").setInt(rect, top);
    rectClass.getField("width").setInt(rect, right-left);
    rectClass.getField("height").setInt(rect, bottom-top);
    return rect;
  }

  private static boolean fallback(Object view,Object event) {
    try {
      ClassLoader cl=view.getClass().getClassLoader();
      Class<?> dialog=Class.forName("com.cerience.reader.app.BlockZoomDialog",true,cl);
      Class<?> motion=Class.forName("android.view.MotionEvent",true,cl);
      Method m=dialog.getMethod("show",view.getClass(),motion);
      Object result=m.invoke(null,view,event);
      return Boolean.TRUE.equals(result);
    } catch(Throwable ignored) {
      return false;
    }
  }

  private static boolean isPathColl(Object value) {
    return value != null && "com.cerience.reader.blocker.PathColl".equals(value.getClass().getName());
  }

  private static Object call(Object target,String name,Class<?>[] signature,Object... args) throws Exception {
    Class<?> type=target.getClass();
    while(type!=null) {
      try {
        Method m=type.getDeclaredMethod(name,signature);
        m.setAccessible(true);
        return m.invoke(target,args);
      } catch(NoSuchMethodException ignored) {
        type=type.getSuperclass();
      }
    }
    throw new NoSuchMethodException(target.getClass().getName()+"."+name);
  }

  private static Object field(Object target,String name) throws Exception {
    Class<?> c=target.getClass();
    while(c!=null) {
      try {
        Field f=c.getDeclaredField(name);
        f.setAccessible(true);
        return f.get(target);
      } catch(NoSuchFieldException ignored) { c=c.getSuperclass(); }
    }
    throw new NoSuchFieldException(name);
  }

  private static int number(Object value) {
    return ((Number)value).intValue();
  }

  private static boolean bool(Object value) {
    return Boolean.TRUE.equals(value);
  }
}
