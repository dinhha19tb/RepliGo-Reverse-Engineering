# RepliGo Reader 4.2.9 – Reverse Engineering

## Table Zoom Reflow

The `table-zoom-reflow` branch keeps the original table block in Reflow output, followed immediately by the generated stacked, single-column table cells. The original block retains the existing long-press zoom path; generated cells retain the Table Reflow frame and source-table viewer marker.

The stacked Reflow table uses the same continuous outside frame as `table-reflow`: left and right edges join across every generated cell, each cell adds a full-width horizontal separator, and only the first/last cells add the outer top/bottom edges. Source-PDF bounds remain in the invisible hit-test marker for the original-table viewer.
