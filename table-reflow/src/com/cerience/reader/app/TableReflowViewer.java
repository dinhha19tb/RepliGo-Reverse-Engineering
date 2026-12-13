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
    boolean tableHit = false;
    try {
      Object state = call(view, "getRenderState", new Class<?>[0]);
      if (state == null) return fallback(view, event);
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

      // getPagePoint() is already in the active Reflow coordinate system.
      Object pagePoint = call(view, "getPagePoint",
          new Class<?>[]{int.class, float.class, float.class}, page, sx, sy);
      if (pagePoint == null) return fallback(view, event);
      int reflowX = number(field(pagePoint, "x"));
      int reflowY = number(field(pagePoint, "y"));

      Vector blocks = (Vector)call(pdf, "getReflowBlocks", new Class<?>[]{int.class}, page);
      if (blocks == null || blocks.isEmpty()) return fallback(view, event);

      // Each synthetic text cell carries the shared negative source-table marker.
      // Resolve that marker to the original type-3 table block immediately above
      // the synthetic cells, rather than mapping source-PDF coordinates onto the
      // already reflowed bitmap (which can crop just one generated cell).
      int[] hit = findMarker(blocks, reflowX, reflowY);
      if (hit == null) return fallback(view, event);
      tableHit = true;

      Object originalTable = findOriginalTableBlock(blocks, hit[0]);
      if (originalTable == null) {
        synchronized (SHOWN_EVENTS) { SHOWN_EVENTS.remove(event); }
        return false; // Never fall through to the single-cell graphic-frame viewer.
      }

      Object rect = blockRect(originalTable, cl);
      Object screenRect = call(view, "getScreenRect",
          new Class<?>[]{int.class, Class.forName("com.cerience.reader.render.XYRect", true, cl)},
          page, rect);
      if (screenRect == null) return false;

      Object pageBitmap = field(rc, "bm");
      if (pageBitmap == null)
        pageBitmap = call(pdf, "getPageBitmap", new Class<?>[]{int.class}, page);
      if (pageBitmap == null) return false;

      int left = number(field(screenRect, "left"));
      int top = number(field(screenRect, "top"));
      int right = number(field(screenRect, "right"));
      int bottom = number(field(screenRect, "bottom"));
      int bw = ((Number)call(pageBitmap, "getWidth", new Class<?>[0])).intValue();
      int bh = ((Number)call(pageBitmap, "getHeight", new Class<?>[0])).intValue();
      left = Math.max(0, Math.min(bw, left));
      top = Math.max(0, Math.min(bh, top));
      right = Math.max(0, Math.min(bw, right));
      bottom = Math.max(0, Math.min(bh, bottom));
      if (right <= left || bottom <= top) return false;

      Class<?> bitmap = Class.forName("android.graphics.Bitmap", true, cl);
      Object crop = bitmap.getMethod("createBitmap", bitmap, int.class, int.class, int.class, int.class)
          .invoke(null, pageBitmap, left, top, right-left, bottom-top);
      if (crop == null) return false;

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
      // If this was a table-cell hit, do not invoke the generic block zoom:
      // that path selects the adjacent synthetic frame and shows one cell.
      return tableHit ? false : fallback(view, event);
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
  /**
   * Returns {negative source marker, index of the synthetic text cell}.
   * The visible cell frame is a sibling type-3 block, so include that sibling
   * in hit-testing as well as the text block's glyph bounds.
   */
  private static int[] findMarker(Vector blocks, int x, int y) throws Exception {
    for (int i = blocks.size()-1; i >= 0; i--) {
      Object block = blocks.elementAt(i);
      Vector objs = (Vector)field(block, "objs");
      if (objs == null || objs.isEmpty()) continue;
      int marker = 0;
      for (int j = 0; j < objs.size(); j++) {
        Object obj = objs.elementAt(j);
        if (isPathColl(obj)) {
          int area = number(field(obj, "area"));
          if (area < 0) marker = area;
        }
      }
      if (marker >= 0) continue;

      boolean inText = x >= number(field(block, "xBegin"))
          && x < number(field(block, "xEnd"))
          && y >= number(field(block, "yBegin"))
          && y < number(field(block, "yEnd"));
      boolean inFrame = false;
      if (i + 1 < blocks.size()) {
        Object sibling = blocks.elementAt(i + 1);
        if (number(field(sibling, "type")) == 3) {
          int l = number(field(sibling, "xBegin"));
          int t = number(field(sibling, "yBegin"));
          int r = number(field(sibling, "xEnd"));
          int b = number(field(sibling, "yEnd"));
          inFrame = r > l && b > t && x >= l && x < r && y >= t && y < b;
        }
      }
      if (inText || inFrame) return new int[]{marker, i};
    }
    return null;
  }

  /**
   * prepare() preserves the source type-3 table before appending its generated
   * text cells. makeReflowBlocks() preserves that order in getReflowBlocks(),
   * so the nearest preceding type-3 block before the first marked cell is the
   * original table displayed above the Reflow table.
   */
  private static Object findOriginalTableBlock(Vector blocks, int marker) throws Exception {
    // A press can land on any row. Resolve the FIRST generated cell carrying
    // this table marker, otherwise a later cell would pick the previous cell's
    // sibling frame (also type 3) and reopen only that single cell.
    int firstMarkedIndex = -1;
    for (int i = 0; i < blocks.size(); i++) {
      Object block = blocks.elementAt(i);
      Vector objs = (Vector)field(block, "objs");
      if (objs == null) continue;
      boolean hasMarker = false;
      for (int j = 0; j < objs.size(); j++) {
        Object obj = objs.elementAt(j);
        if (isPathColl(obj) && number(field(obj, "area")) == marker) {
          hasMarker = true;
          break;
        }
      }
      if (hasMarker) { firstMarkedIndex = i; break; }
    }
    if (firstMarkedIndex < 0) return null;

    // The original source table block is preserved immediately before the
    // generated cells by TableReflowBuilder.prepare().
    for (int i = firstMarkedIndex - 1; i >= 0; i--) {
      Object candidate = blocks.elementAt(i);
      if (number(field(candidate, "type")) != 3) continue;
      int left = number(field(candidate, "xBegin"));
      int top = number(field(candidate, "yBegin"));
      int right = number(field(candidate, "xEnd"));
      int bottom = number(field(candidate, "yEnd"));
      if (right > left && bottom > top) return candidate;
    }
    return null;
  }

  private static Object blockRect(Object block, ClassLoader cl) throws Exception {
    Class<?> rectClass = Class.forName("com.cerience.reader.render.XYRect", true, cl);
    Object rect = rectClass.getConstructor().newInstance();
    int left = number(field(block, "xBegin"));
    int top = number(field(block, "yBegin"));
    int right = number(field(block, "xEnd"));
    int bottom = number(field(block, "yEnd"));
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
