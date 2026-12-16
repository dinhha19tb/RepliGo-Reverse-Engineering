# HBeAg page-13 regression fixture

Source: the user-provided one-page PDF `Bảng lỗi 2.pdf` (the printed page number is 13).

The compressed `hbeag-page13-words.tsv.gz.b64` file contains the PDF text-layer words and their rounded PDF-space bounding boxes. Each decoded TSV record is:

`gold_row<TAB>gold_column<TAB>x0<TAB>y0<TAB>x1<TAB>y1<TAB>text`

The gold cell labels were assigned against the visible table in the rendered PDF, not inferred by the code under test. This gives the regression test an independent expected answer for every extractable word.

Coordinate-system findings and current limitation:

- `ImageObj.calcMatrix()` uses `devBBox` for a non-tiled image. `devBBox` is calculated from `ImageObj.userBBox` by `RenderObj.calcDevBBox()`, including the active `RenderComps` scale and translation.
- For tiled images, `calcMatrix()` instead fits the bitmap to `tileSize * renderScale`; the tile's page-space origin must be supplied separately.
- `ImageObj.userBBox` is assigned directly from the `bboxA` constructor argument. In the Java sources available here, the native PDF renderer supplies that argument; its exact per-image values are not exposed by the Java call site. Therefore the PDF's PyMuPDF image rectangle and the visible page width are not sufficient proof of the actual app transform.
- The earlier formula using page width 511.4202 points, and the resulting raster positions x=112.06, 189.53, 394.75, are withdrawn as a verified app-coordinate oracle. Likewise, the alternative image-rectangle/crop-box values are only a geometric interpretation of the embedded image, not a confirmed `ImageObj.userBBox`.
- The raster peaks at pixel x=243, 411, 856 remain measurements in bitmap-pixel space only. Do not feed them to `TableReflowBuilder` until the runtime `ImageObj.userBBox`, bitmap dimensions, rotation/mirror, tile size/origin, and `RenderComps` scale/translation have been captured for this PDF.
- The standalone mapper tests validate affine inversion, rotation, mirroring, and tile-origin handling using synthetic matrices. They do not call Android's private `ImageObj.calcMatrix()` and do not validate the PDF's actual raster line coordinates.

The current text fixture remains a text-layer regression fixture: 6 rows (one heading row and five data rows). The visible heading in row 0, column 2 (`Đặc điểm`) has no extractable text-layer word in this PDF. It is represented as a geometrically present but text-empty cell; the fixture does not fabricate glyphs for it. The other 23 cells have extracted text and are checked word-for-word (whitespace-normalized).

The regression test builds source `TextLineObj` instances from the PDF word geometry and runs the real `TableReflowBuilder.prepare()` path. It checks that Table 1 remains the first, unchanged source block and that Table 2 emits exactly the expected non-empty cells in row-major order.
