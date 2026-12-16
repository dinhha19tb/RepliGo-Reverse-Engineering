# Runtime image-coordinate trace (Table 2 investigation)

Status: implementation recipe only. No runtime instrumentation or APK is claimed by this document.

## Why this is the next step

The decompiled `ImageObj.render(RenderComps)` has two ordinary-image paths that call the private `calcMatrix(..., Matrix)` immediately before drawing. The exact APK Smali exists at:

`apktool/smali/com/cerience/reader/render/ImageObj.smali`

The relevant renderer method is `.method public render(Lcom/cerience/reader/render/RenderComps;)V`. The matrix builder is `.method private calcMatrix(...)`.

## Capture point

Instrument both ordinary-image call sites in `render`, immediately after:

```smali
invoke-direct/range {...}, Lcom/cerience/reader/render/ImageObj;->calcMatrix(...Landroid/graphics/Matrix;)V
```

There are separate paths for the clip-path branch and the no-clip-path branch. Do not instrument only one.

At each point, capture:

- `this.userBBox`: left/top/right/bottom (or x/y/width/height from the backing XYRect).
- `devBBox`: left/top/right/bottom.
- `encImgObj.rotationMirror`.
- `encImgObj.getBitmapWidth()`, `getBitmapHeight()`.
- `this.flags` and `this.transform[0..5]`.
- `renderComps.scaleNumerator`, `scaleDenominator`, `translateX`, `translateY`.
- `Matrix.getValues(float[9])` from the just-built matrix.
- `getTileSize()`: null or width/height.

Use a stable prefix such as `IMG_TRACE|` and emit one record per image render. Avoid logging image pixel contents.

## Interpretation rules

1. For non-tiled images, `calcMatrix` fits the transformed bitmap bounds into `devBBox`. The latter is derived from `userBBox` and the active render scale/translation.
2. For tiled images, the matrix target is a local rectangle `(0,0,tileWidth*scale,tileHeight*scale)`; this matrix alone does not encode the tile's page-space origin. The caller/renderer must supply the tile anchor separately.
3. `rotationMirror == 5` uses the six-value `transform` array and `ulx/uly` directly; record these values as well as the resulting matrix.
4. The matrix values use Android's 3x3 order: `[MSCALE_X, MSKEW_X, MTRANS_X, MSKEW_Y, MSCALE_Y, MTRANS_Y, MPERSP_0, MPERSP_1, MPERSP_2]`.
5. Do not infer native PDF coordinates from raster peak x positions or from page width alone.

## Correlation still required

`ImageObj.render` does not receive a page number or stable image index. Add those labels at the owner/caller that iterates the page's RenderObj collection, or correlate by render sequence plus a page identifier from the page-render task. Do not invent page/image identifiers inside ImageObj.

For tiled images, trace the tile origin where the tile-specific ImageObj/RenderObj is created or where the tile is positioned. `getTileSize()` only supplies dimensions.

## Validation protocol

1. Open the exact Table 2 PDF in the instrumented reader.
2. Capture all `IMG_TRACE` records for the target page at one fixed zoom.
3. Repeat at a second zoom; user-space `userBBox` should remain stable while device matrix/bounds change with RenderComps.
4. Repeat with the page panned; user-space bounds should remain stable while translations change.
5. Identify the table image by comparing bitmap dimensions, rotation/mirror, and its mapped bounds with the rendered page. Do not select it solely by raster x coordinate.
6. Only after the actual page-space bounds and tile origin are established should they be fed into `ImageCoordinateMapper` and compared cell-by-cell against the fixture.

## Build boundary

The repository contains an Apktool Smali tree and build tooling, but this note does not modify the original APK, the `main` branch, or the existing production Smali tree. Apply instrumentation only in a disposable diagnostic copy or a dedicated diagnostic branch, then assemble/rebuild and verify the APK before collecting logs.
