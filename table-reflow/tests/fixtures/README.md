# HBeAg page-13 regression fixture

Source: the user-provided one-page PDF `Bảng lỗi 2.pdf` (the printed page number is 13).

The compressed `hbeag-page13-words.tsv.gz.b64` file contains the PDF text-layer words and their rounded PDF-space bounding boxes. Each decoded TSV record is:

`gold_row<TAB>gold_column<TAB>x0<TAB>y0<TAB>x1<TAB>y1<TAB>text`

The gold cell labels were assigned against the visible table in the rendered PDF, not inferred by the code under test. This gives the regression test an independent expected answer for every extractable word.

Expected grid (word-cell labels; not a raster-detector oracle):
- The previous approximate inner boundaries x = 112, 189, 396 PDF points must not be used as exact raster line coordinates.
- For the embedded 1109-pixel-wide page image, `ImageObj.calcMatrix()` fits the bitmap to the page `userBBox`/`devBBox`. Using the page width 511.4202 points gives `x_page = pixel_x * 511.4202 / 1109` (with the page origin supplied separately).
- The measured vertical raster peaks at pixel x = 243, 411, 856 therefore map to approximately x = 112.06, 189.53, 394.75 PDF points. The third peak still differs from the old approximate 396-point label and needs its own boundary calibration; do not hide this residual with a constant offset.
- The older image-rectangle/crop-box normalization (which produced about 106.1, 186.7, 400.2) is not the transform used by `ImageObj.calcMatrix()` and must not be used to validate the app's raster detector.
- 6 rows (one heading row and five data rows) with horizontal boundaries approximately y = 56.12, 86, 189.56, 308.96, 419.36, 509.36, 642.8 PDF points.
- Only the two outside vertical strokes and the lower horizontal row separators are available as vector paths. The inner column dividers and header-bottom separator are visible in the rendered page but are raster-only.

The visible heading in row 0, column 2 (`Đặc điểm`) has no extractable text-layer word in this PDF. It is therefore represented as a geometrically present but text-empty cell; the fixture does not fabricate glyphs for it. The other 23 cells have extracted text and are checked word-for-word (whitespace-normalized).

The regression test deliberately builds source `TextLineObj` instances from the PDF word geometry and runs the real `TableReflowBuilder.prepare()` path. It checks that Table 1 remains the first, unchanged source block and that Table 2 emits exactly the expected non-empty cells in row-major order.
