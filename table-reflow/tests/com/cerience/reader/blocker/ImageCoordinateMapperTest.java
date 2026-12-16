package com.cerience.reader.blocker;

/**
 * Standalone coordinate-mapping regression tests. Matrices below model the
 * bitmap-to-device matrices emitted by ImageObj.calcMatrix after its rotation,
 * mirror and rect-to-rect operations.
 */
public final class ImageCoordinateMapperTest {
  public static void main(String[] args) {
    testExplicitImageBoundsMapping();
    testTileImage();
    testRotatedImage();
    testMirroredImages();
    testCropAndRenderNormalization();
    testSingularMatrixRejected();
    System.out.println("ImageCoordinateMapper tests: PASS");
  }

  private static void testExplicitImageBoundsMapping() {
    // Synthetic affine example using the PDF's embedded-image rectangle.
    // This verifies matrix inversion only; it does NOT establish that this
    // rectangle equals the native ImageObj.userBBox used by the app.
    float sx = 532.08f / 1109f, sy = 745.2f / 1553f;
    ImageCoordinateMapper m = mapper(new float[]{sx,0,-10.4728f, 0,sy,-4.364f, 0,0,1}, 1f, 0, 0);
    near(-10.4728, m.toPage(0, 0).x, 1e-4, "image left bound");
    near(521.6072, m.toPage(1109, 0).x, .02, "image right bound");
    near(-4.364, m.toPage(0, 0).y, 1e-3, "image top bound");
    roundTrip(m, 243, 800);
  }

  private static void testTileImage() {
    // calcMatrix's tile branch fits the bitmap to tileSize*renderScale.
    float scale = 1.5f;
    float sx = 256f * scale / 512f, sy = 128f * scale / 256f;
    ImageCoordinateMapper m = mapper(new float[]{sx,0,0, 0,sy,0, 0,0,1},
        scale, 0, 0, 100, 200);
    near(100, m.toPage(0, 0).x, 1e-5, "tile origin X");
    near(200, m.toPage(0, 0).y, 1e-5, "tile origin Y");
    near(356, m.toPage(512, 256).x, 1e-4, "tile width in page units");
    near(328, m.toPage(512, 256).y, 1e-4, "tile height in page units");
    roundTrip(m, 123.5, 201.25);
  }

  private static void testRotatedImage() {
    // 90 degree rotation: (x,y) -> (-y,x), then rect-to-rect translation.
    // Matrix represents the final ImageObj.calcMatrix output.
    ImageCoordinateMapper m = mapper(new float[]{0,-2,400, 2,0,20, 0,0,1}, 2f, 10, 4);
    near(145, m.toPage(100, 50).x, 1e-5, "rotated X");
    near(108, m.toPage(100, 50).y, 1e-5, "rotated Y");
    roundTrip(m, 100, 50);
  }

  private static void testMirroredImages() {
    ImageCoordinateMapper horizontal = mapper(
        new float[]{-1,0,300, 0,1,20, 0,0,1}, 1f, 0, 0);
    near(200, horizontal.toPage(100, 20).x, 1e-5, "horizontal mirror");
    roundTrip(horizontal, 100, 20);

    ImageCoordinateMapper vertical = mapper(
        new float[]{1,0,20, 0,-1,300, 0,0,1}, 1f, 0, 0);
    near(120, vertical.toPage(20, 180).y, 1e-5, "vertical mirror");
    roundTrip(vertical, 20, 180);
  }

  private static void testCropAndRenderNormalization() {
    // Image is clipped/offset in device space; RenderComps maps device pixels
    // back to PDF page coordinates with non-zero translation.
    ImageCoordinateMapper m = mapper(
        new float[]{.5f,0,15, 0,.5f,25, 0,0,1}, .5f, 10, 20);
    near(30, m.toPage(20, 20).x, 1e-5, "translated/cropped X");
    near(30, m.toPage(20, 20).y, 1e-5, "translated/cropped Y");
    roundTrip(m, 20, 20);
  }

  private static void testSingularMatrixRejected() {
    boolean rejected = false;
    try { mapper(new float[]{1,2,0, 2,4,0, 0,0,1}, 1, 0, 0); }
    catch (IllegalArgumentException expected) { rejected = true; }
    check(rejected, "singular image transform must be rejected");
  }

  private static ImageCoordinateMapper mapper(float[] matrix, float scale, float tx, float ty) {
    return new ImageCoordinateMapper(matrix, scale, tx, ty);
  }
  private static ImageCoordinateMapper mapper(float[] matrix, float scale, float tx, float ty,
      double pageOriginX, double pageOriginY) {
    return new ImageCoordinateMapper(matrix, scale, tx, ty, pageOriginX, pageOriginY);
  }
  private static void roundTrip(ImageCoordinateMapper m, double x, double y) {
    ImageCoordinateMapper.Point p = m.toPage(x, y);
    ImageCoordinateMapper.Point q = m.toBitmap(p.x, p.y);
    near(x, q.x, 1e-5, "round-trip X");
    near(y, q.y, 1e-5, "round-trip Y");
  }
  private static void near(double expected, double actual, double tolerance, String label) {
    if (Math.abs(expected-actual)>tolerance)
      throw new AssertionError(label+": expected "+expected+" got "+actual);
  }
  private static void check(boolean ok, String message) {
    if (!ok) throw new AssertionError(message);
  }
}
