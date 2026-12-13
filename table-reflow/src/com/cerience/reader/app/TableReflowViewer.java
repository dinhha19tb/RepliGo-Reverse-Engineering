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
  private static final java.util.Map<Object, Boolean> SHOWN_EVENTS =
      Collections.synchronizedMap(new WeakHashMap<Object, Boolean>());
  private TableReflowViewer() {}

  public static boolean show(Object view, Object event) {
    if (view == null || event == null) return false;
    synchronized (SHOWN_EVENTS) {
      if (SHOWN_EVENTS.containsKey(event)) return true;
      SHOWN_EVENTS.put(event, Boolean.TRUE);
    }
    try {
      Object state = call(view, "getRenderState", new Class<?>[0]);
      if (state == null) return fallback(view, event);

      // Do not gate table hit-testing on RenderState.readMode.  That flag is
      // also used by the normal selection pipeline and is not a reliable
      // indicator that a page currently has generated Reflow blocks.  The
      // marker lookup below is the authoritative table-Reflow check.
      Object rc = field(state, "rc");
      Object pdf = field(state, "pdfRender");
      if (rc == null || pdf == null) return fallback(view, event);

      float sx = ((Number)call(event, "getX", new Class<?>[0])).floatValue();
      float sy = ((Number)call(event, "getY", new Class<?>[0])).floatValue();
      ClassLoader cl = view.getClass().getClassLoader();
      Class<?> xyPoint = Class.forName("com.cerience.reader.render.XYPoint", true, cl);
      Object screenPoint = xyPoint.getConstructor(int.class, int.class)
          .newInstance(Math.round(sx), Math.round(sy));
      int page = ((Number)call(rc, "getPageFromPoint", new Class<?>[]{xyPoint}, screenPoint)).intValue();
      if (page <= 0) return fallback(view, event);

      // RenderView.getPagePoint() uses the current page matrix. In Reflow
      // mode that matrix is already the Reflow layout transform, so the
      // returned point matches ReflowBlockObj bounds. Do not apply
      // CpdfRender.getReflowPoint() a second time.
      Object pagePoint = call(view, "getPagePoint",
          new Class<?>[]{int.class, float.class, float.class}, page, sx, sy);
      if (pagePoint == null) return fallback(view, event);
      int reflowX = number(field(pagePoint, "x"));
      int reflowY = number(field(pagePoint, "y"));

      Vector blocks = (Vector)call(pdf, "getReflowBlocks", new Class<?>[]{int.class}, page);
      if (blocks == null || blocks.isEmpty()) return fallback(view, event);

      // The containing block is hit-tested in Reflow coordinates. Its marker
      // PathColl separately retains the original PDF rectangle for cropping.
      Integer marker = findMarker(blocks, reflowX, reflowY);
      if (marker == null) return fallback(view, event);

      int left = Integer.MAX_VALUE, top = Integer.MAX_VALUE;
      int right = Integer.MIN_VALUE, bottom = Integer.MIN_VALUE;
      for (int i = 0; i < blocks.size(); i++) {
        Object block = blocks.elementAt(i);
        Vector objs = (Vector)field(block, "objs");
        if (objs == null) continue;
        for (int j = 0; j < objs.size(); j++) {
          Object obj = objs.elementAt(j);
          if (!isPathColl(obj) || number(field(obj, "area")) != marker.intValue()) continue;
          left = Math.min(left, number(field(obj, "xBegin")));
          top = Math.min(top, number(field(obj, "yBegin")));
          right = Math.max(right, number(field(obj, "xEnd")));
          bottom = Math.max(bottom, number(field(obj, "yEnd")));
        }
      }
      if (left >= right || top >= bottom) return fallback(view, event);

      Object pageBitmap = call(pdf, "getPageBitmap", new Class<?>[]{int.class}, page);
      // getPageBitmap() only returns a cached preview or the renderer's
      // currently reused page bitmap. It is commonly null while Reflow is
      // active, although RenderContext still owns the bitmap being displayed.
      // Reuse that bitmap rather than abandoning a valid table hit.
      if (pageBitmap == null) pageBitmap = field(rc, "bm");
      if (pageBitmap == null) return fallback(view, event);

      // Convert all four source-page corners through the PDF's page CTM.
      Object p1 = userToDevice(pdf, left, top, page);
      Object p2 = userToDevice(pdf, right, top, page);
      Object p3 = userToDevice(pdf, left, bottom, page);
      Object p4 = userToDevice(pdf, right, bottom, page);
      int l = Math.min(Math.min(number(field(p1,"x")), number(field(p2,"x"))),
                       Math.min(number(field(p3,"x")), number(field(p4,"x"))));
      int t = Math.min(Math.min(number(field(p1,"y")), number(field(p2,"y"))),
                       Math.min(number(field(p3,"y")), number(field(p4,"y"))));
      int r = Math.max(Math.max(number(field(p1,"x")), number(field(p2,"x"))),
                       Math.max(number(field(p3,"x")), number(field(p4,"x"))));
      int b = Math.max(Math.max(number(field(p1,"y")), number(field(p2,"y"))),
                       Math.max(number(field(p3,"y")), number(field(p4,"y"))));

      int bw = ((Number)call(pageBitmap,"getWidth",new Class<?>[0])).intValue();
      int bh = ((Number)call(pageBitmap,"getHeight",new Class<?>[0])).intValue();
      l = Math.max(0, Math.min(bw, l));
      t = Math.max(0, Math.min(bh, t));
      r = Math.max(0, Math.min(bw, r));
      b = Math.max(0, Math.min(bh, b));
      if (r <= l || b <= t) return fallback(view, event);

      Class<?> bitmap = Class.forName("android.graphics.Bitmap", true, cl);
      Object crop = bitmap.getMethod("createBitmap", bitmap, int.class, int.class, int.class, int.class)
          .invoke(null, pageBitmap, l, t, r-l, b-t);
      if (crop == null) return fallback(view, event);

      Object context = call(view, "getContext", new Class<?>[0]);
      Class<?> dialog = Class.forName("com.cerience.reader.app.BlockZoomDialog", true, cl);
      Method showViewer = dialog.getDeclaredMethod("showViewer",
          Class.forName("android.content.Context", true, cl), bitmap, int.class);
      showViewer.setAccessible(true);
      showViewer.invoke(null, context, crop, 3);
      return true;
    } catch (Throwable failure) {
      synchronized (SHOWN_EVENTS) { SHOWN_EVENTS.remove(event); }
      logFailure("Table Reflow viewer failed", failure);
      return fallback(view, event);
    }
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
  private static Integer findMarker(Vector blocks, int x, int y) throws Exception {
    for (int i = blocks.size()-1; i >= 0; i--) {
      Object block = blocks.elementAt(i);
      Vector objs = (Vector)field(block, "objs");
      if (objs == null || objs.isEmpty()) continue;

      int marker = 0;
      int left = Integer.MAX_VALUE, top = Integer.MAX_VALUE;
      int right = Integer.MIN_VALUE, bottom = Integer.MIN_VALUE;
      for (int j = 0; j < objs.size(); j++) {
        Object obj = objs.elementAt(j);
        if (!isPathColl(obj)) continue;

        int area = number(field(obj, "area"));
        if (area < 0) {
          marker = area;
          continue;
        }

        // Frame PathColls use Reflow coordinates. The negative marker stays
        // in original PDF coordinates and must never participate in hit-test.
        int x1 = number(field(obj, "xBegin"));
        int y1 = number(field(obj, "yBegin"));
        int x2 = number(field(obj, "xEnd"));
        int y2 = number(field(obj, "yEnd"));
        if (x2 <= x1 || y2 <= y1) continue;
        left = Math.min(left, x1);
        top = Math.min(top, y1);
        right = Math.max(right, x2);
        bottom = Math.max(bottom, y2);
      }

      if (marker < 0) {
        // Prefer the visible frame hit area (including blank cell padding).
        // Some RepliGo builds normalize or omit graphic bounds while keeping
        // text-derived block bounds; accept those as a fallback so a press
        // on a cell's text still opens the source table.
        boolean inFrame = left < right && top < bottom
            && x >= left && x < right && y >= top && y < bottom;
        boolean inText = x >= number(field(block, "xBegin"))
            && x < number(field(block, "xEnd"))
            && y >= number(field(block, "yBegin"))
            && y < number(field(block, "yEnd"));
        if (inFrame || inText) return Integer.valueOf(marker);
      }
    }
    return null;
  }

  private static Object userToDevice(Object pdf,int x,int y,int page) throws Exception {
    return call(pdf,"cvtUserToDev",new Class<?>[]{float.class,float.class,int.class},
        (float)x,(float)y,page);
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
    Method m=target.getClass().getMethod(name,signature);
    m.setAccessible(true);
    return m.invoke(target,args);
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
