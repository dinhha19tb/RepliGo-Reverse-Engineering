package com.cerience.reader.blocker;

/** Immutable page-coordinate grid inferred from OCR text geometry. */
final class TableScanGrid {
    final int[] xs;
    final int[] ys;
    final int layer;
    TableScanGrid(int[] xsA,int[] ysA,int layerA){xs=xsA;ys=ysA;layer=layerA;}
}