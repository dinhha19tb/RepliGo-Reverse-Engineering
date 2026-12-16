package com.cerience.reader.blocker;

/**
 * Pure-Java inverse mapping for raster coordinates produced by ImageObj.calcMatrix().
 *
 * The six affine values are Android Matrix values in order:
 * [scaleX, skewY, skewX, scaleY, translateX, translateY].
 * They map bitmap pixel coordinates to device coordinates. Device coordinates
 * are converted back to PDF user/page coordinates using RenderComps' scale and
 * translation. This class deliberately does not duplicate ImageObj.calcMatrix:
 * callers must obtain the matrix from that method (or an exact equivalent).
 */
public final class ImageCoordinateMapper {
  private final double a, b, c, d, tx, ty;
  private final double renderScale, renderTx, renderTy, pageOriginX, pageOriginY;
  private final double determinant;

  public ImageCoordinateMapper(float[] bitmapToDevice, float renderScale,
      float renderTranslateX, float renderTranslateY) {
    this(bitmapToDevice, renderScale, renderTranslateX, renderTranslateY, 0, 0);
  }

  /** pageOrigin is required for ImageObj's tile branch, whose calcMatrix maps
   * the tile into a local tileSize rectangle rather than userBBox. */
  public ImageCoordinateMapper(float[] bitmapToDevice, float renderScale,
      float renderTranslateX, float renderTranslateY, double pageOriginX, double pageOriginY) {
    if (bitmapToDevice == null || bitmapToDevice.length < 9)
      throw new IllegalArgumentException("A 3x3 Android Matrix is required");
    if (!(renderScale > 0) || Float.isInfinite(renderScale) || Float.isNaN(renderScale))
      throw new IllegalArgumentException("renderScale must be finite and positive");
    a = bitmapToDevice[0]; c = bitmapToDevice[1]; tx = bitmapToDevice[2];
    b = bitmapToDevice[3]; d = bitmapToDevice[4]; ty = bitmapToDevice[5];
    this.renderScale = renderScale;
    renderTx = renderTranslateX;
    renderTy = renderTranslateY;
    this.pageOriginX = pageOriginX;
    this.pageOriginY = pageOriginY;
    determinant = a * d - b * c;
    if (Math.abs(determinant) < 1.0e-12)
      throw new IllegalArgumentException("Image matrix is not invertible");
  }

  /** Maps a bitmap pixel location to PDF user/page coordinates. */
  public Point toPage(double pixelX, double pixelY) {
    double dx = a * pixelX + c * pixelY + tx;
    double dy = b * pixelX + d * pixelY + ty;
    return new Point(pageOriginX + (dx - renderTx) / renderScale, pageOriginY + (dy - renderTy) / renderScale);
  }

  /** Maps a PDF user/page location back to bitmap pixels. */
  public Point toBitmap(double pageX, double pageY) {
    double dx = (pageX - pageOriginX) * renderScale + renderTx - tx;
    double dy = (pageY - pageOriginY) * renderScale + renderTy - ty;
    return new Point((d * dx - c * dy) / determinant,
        (-b * dx + a * dy) / determinant);
  }

  public static final class Point {
    public final double x, y;
    Point(double x, double y) { this.x = x; this.y = y; }
    @Override public String toString() { return "(" + x + ", " + y + ")"; }
  }
}
