package com.cerience.reader.blocker;

import android.graphics.Path;
import android.graphics.Point;
import android.support.v4.view.ViewCompat;
import android.support.v4.widget.ExploreByTouchHelper;
import android.text.Spannable;
import android.text.style.URLSpan;
import android.text.util.Linkify;
import com.cerience.reader.app.Utils;
import com.cerience.reader.cpdf.PdfAnnot;
import com.cerience.reader.pdf.CpdfRender;
import com.cerience.reader.pdf.Gfx8BitFont;
import com.cerience.reader.pdf.GfxFont;
import com.cerience.reader.pdf.Link;
import com.cerience.reader.pdf.LinkAction;
import com.cerience.reader.pdf.LinkURI;
import com.cerience.reader.pdf.Links;
import com.cerience.reader.render.FontObj;
import com.cerience.reader.render.ImageObj;
import com.cerience.reader.render.PDFObserver;
import com.cerience.reader.render.PathObj;
import com.cerience.reader.render.RenderObj;
import com.cerience.reader.render.TextObj;
import com.cerience.reader.render.XYPoint;
import com.cerience.reader.render.XYRect;
import java.util.Enumeration;
import java.util.Vector;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class Blocker {
    private static final char BULLET_CHAR = 8226;
    private static final char CJK_MAX = 64106;
    private static final char CJK_MIN = 12352;
    private static final char EMDASH = 151;
    private static final char ENDASH = 150;
    private static final int HINDI_MAX = 2431;
    private static final int HINDI_MIN = 2304;
    private static final int MEDSPACEPAD = 30;
    public static final int RESOLUTION = 300;
    private static final int SMALLSPACEPAD = 20;
    private static final int TABLEPAD = 10;
    private static boolean bLinksEnabled = false;
    private Vector<CharObj> charObjArray;
    private String charValArray;
    TextLineObj curTextLine;
    WordObj curWord;
    TextLineObj firstTextLine;
    BlockObj lastSpecialBlock;
    ImageColl lastSpecialImageColl;
    PathColl lastSpecialPathColl;
    TextLineObj lastTextLine;
    TextObj lastTextObj;
    private int layerCount;
    LineArray lineArray;
    private int pageHeight;
    private Vector<PageRect> pageLinks;
    private int pageWidth;
    private CpdfRender pdfRender;
    Vector<ReflowBlockObj> reflowAnnotBlocks;
    Vector<ReflowBlockObj> reflowBlocks;
    private boolean bNoGraphics = false;
    private boolean bNoBackgrounds = false;
    private boolean bLastCJKChar = false;
    private boolean bHasHiddenText = false;
    Vector<BlockObj> blocks = new Vector<>(50, 50);
    public Vector<PathColl> pathColls = new Vector<>(50, 50);
    Vector<ImageColl> imageColls = new Vector<>(5, 5);
    int lastSpecialBlockNumber = 0;
    boolean bPageHasHindiChars = false;

    public static class ReflowCharInfo {
        CharObj character;
        FontObj fontObj;
        int fontSize;
        int width;

        ReflowCharInfo() {
        }
    }

    public static class ReflowWordInfo {
        Vector<ReflowCharInfo> characters = new Vector<>(10, 10);
        int maxFontSize;
        int numCJKChars;
        int spaceSize;
        int width;

        ReflowWordInfo() {
        }
    }

    public static class LineMergeInfo {
        int LeftWordWidth;
        int SpaceAtLeftFromAboveLine;
        int SpaceAtLeftFromBelowLine;
        int SpaceAtLeftFromMaxLine;
        int SpaceAtRightFromAboveLine;
        int SpaceAtRightFromBelowLine;
        int SpaceAtRightFromMaxLine;
        TextLineObj textLine;

        LineMergeInfo() {
        }
    }

    public Blocker(CpdfRender pdfRenderA, int pageWidthA, int pageHeightA) {
        this.pdfRender = pdfRenderA;
        this.pageWidth = pageWidthA;
        this.pageHeight = pageHeightA;
        this.lineArray = new LineArray(this.pageWidth, this.pageHeight);
    }

    public void recycleObjs() {
        this.blocks.clear();
        this.blocks = null;
        this.pathColls.clear();
        this.pathColls = null;
        this.imageColls.clear();
        this.imageColls = null;
        this.charValArray = null;
        if (this.charObjArray != null) {
            this.charObjArray.clear();
            this.charObjArray = null;
        }
        this.pageLinks = null;
    }

    public void makeBlocks(PDFObserver pdfObserver) {
        mergeTextLines(pdfObserver);
        fixUpWordsInTextLine();
        if (pdfObserver == null || !pdfObserver.pdfCancelled()) {
            findParagraphs();
            if (pdfObserver == null || !pdfObserver.pdfCancelled()) {
                findTables();
                if (pdfObserver == null || !pdfObserver.pdfCancelled()) {
                    makeTextBlockObjs();
                    if (pdfObserver == null || !pdfObserver.pdfCancelled()) {
                        findBlockBackgrounds();
                        if (pdfObserver == null || !pdfObserver.pdfCancelled()) {
                            findUnderlines();
                            if (pdfObserver == null || !pdfObserver.pdfCancelled()) {
                                findGraphics();
                                if (pdfObserver == null || !pdfObserver.pdfCancelled()) {
                                    sortBlocks(pdfObserver);
                                    if (pdfObserver == null || !pdfObserver.pdfCancelled()) {
                                        this.charValArray = getCharValArray();
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public void addTextObj(TextObj textObj, int specialBlockNumberA) {
        int charWidth;
        int offset;
        if (this.lastTextObj != null && textObj.text[0] == this.lastTextObj.text[0] && Math.abs(textObj.userBBox.f166x - this.lastTextObj.userBBox.f166x) <= (offset = Math.max(this.lastTextObj.userBBox.height / 16, 4)) && Math.abs(textObj.userBBox.f167y - this.lastTextObj.userBBox.f167y) <= offset && Math.abs(textObj.userBBox.width - this.lastTextObj.userBBox.width) <= 2 && Math.abs(textObj.userBBox.height - this.lastTextObj.userBBox.height) <= 2) {
            if (this.curWord != null && this.curWord.lastChar != null) {
                this.curWord.lastChar.textObj = textObj;
                return;
            }
            return;
        }
        if (specialBlockNumberA != 0) {
            if (specialBlockNumberA != this.lastSpecialBlockNumber) {
                this.lastSpecialBlock = new BlockObj(textObj.userBBox.f166x, textObj.userBBox.f167y, textObj.userBBox.f166x + textObj.userBBox.width, textObj.userBBox.f167y + textObj.userBBox.height, 0, -1, 2, 0, 0);
                addBlock(this.lastSpecialBlock);
                this.lastSpecialBlockNumber = specialBlockNumberA;
                this.curTextLine = null;
            }
            if (textObj.userBBox.f166x < this.lastSpecialBlock.xBegin) {
                this.lastSpecialBlock.xBegin = textObj.userBBox.f166x;
            }
            if (textObj.userBBox.f167y < this.lastSpecialBlock.yBegin) {
                this.lastSpecialBlock.yBegin = textObj.userBBox.f167y;
            }
            if (textObj.userBBox.f166x + textObj.userBBox.width > this.lastSpecialBlock.xEnd) {
                this.lastSpecialBlock.xEnd = textObj.userBBox.f166x + textObj.userBBox.width;
            }
            if (textObj.userBBox.f167y + textObj.userBBox.height > this.lastSpecialBlock.yEnd) {
                this.lastSpecialBlock.yEnd = textObj.userBBox.f167y + textObj.userBBox.height;
            }
            this.lastSpecialPathColl = null;
            this.lastSpecialImageColl = null;
        } else if (this.lastSpecialBlockNumber != 0) {
            this.lastSpecialBlockNumber = 0;
            this.curTextLine = null;
        }
        this.lastTextObj = textObj;
        char[] textObjBuf = textObj.getStringBuffer();
        char[] glyphBuf = textObj.getGlyphBuffer();
        int fontSize = textObj.getFontSize();
        this.bHasHiddenText = ((textObj.fontObj.style & 48) == 0) | this.bHasHiddenText;
        int len = Math.min(textObjBuf.length, glyphBuf.length);
        int[] xyPts = textObj.getXYUserPts();
        GfxFont gfxFont = textObj.fontObj.gfxFont;
        boolean bIsCID = gfxFont != null && gfxFont.isCIDFont();
        boolean bIs8Bit = (gfxFont == null || bIsCID) ? false : true;
        boolean bIsType3 = gfxFont.getType() == 5;
        double fontHeight = 0.0d;
        if (bIsType3) {
            float[] fontMat = gfxFont.getFontMatrix();
            float[] fontBBox = gfxFont.getFontBBox();
            fontHeight = Math.max(Math.abs((fontBBox[3] - fontBBox[1]) * fontMat[0]), 1.0f);
        }
        if ((bIsCID || bIs8Bit) && textObj.wMode == 0) {
            int[] widths = null;
            if (bIs8Bit) {
                widths = ((Gfx8BitFont) gfxFont).getWidthsArray();
            }
            boolean bHasEncoding = gfxFont.getToUnicode() != null;
            int[] charToGlyphTable = gfxFont.charToGlyphTable;
            Path[] glyphPaths = gfxFont.glyphPaths;
            int lastX = this.curWord != null ? this.curWord.xEnd : xyPts[0];
            int[] charWidths = new int[len];
            int[] charSpacing = new int[len];
            int minSpaceWidth = fontSize / 5;
            int numberSpaces = 0;
            int numCJKChars = 0;
            int smallDistanceThreshold = fontSize / 8;
            int numberSmallDistances = 0;
            int maxDistBetweenChars = 0;
            for (int i = 0; i < len; i++) {
                int xyIndex = i * 2;
                char glyph = glyphBuf[i];
                if (!bIs8Bit || glyph >= 256) {
                    if (i < len - 1) {
                        charWidth = xyPts[xyIndex + 2] - xyPts[xyIndex];
                    } else {
                        charWidth = (textObj.userBBox.f166x + textObj.userBBox.width) - xyPts[xyIndex];
                    }
                } else if (bIsType3) {
                    charWidth = (int) (((double) (widths[glyph] * fontSize)) / (1000.0d * fontHeight));
                } else {
                    charWidth = ((widths[glyph] * fontSize) + 999) / 1000;
                }
                charWidths[i] = charWidth;
                int spacing = xyPts[xyIndex] - lastX;
                charSpacing[i] = spacing;
                lastX = xyPts[xyIndex] + charWidth;
                if (bHasEncoding) {
                    char ch = textObjBuf[i];
                    if (textObjBuf[i] == ' ') {
                        numberSpaces++;
                    } else if (ch >= 12352 && ch <= 64106) {
                        numCJKChars++;
                    } else if (textObjBuf[i] >= HINDI_MIN && textObjBuf[i] <= HINDI_MAX) {
                        this.bPageHasHindiChars = true;
                    }
                }
                if (spacing > maxDistBetweenChars) {
                    maxDistBetweenChars = spacing;
                }
                if (spacing < smallDistanceThreshold && i > 0) {
                    numberSmallDistances++;
                }
            }
            if (this.bPageHasHindiChars && !bIs8Bit && charToGlyphTable != null) {
                char[] indexes = new char[len];
                for (int i2 = 0; i2 < len; i2++) {
                    indexes[i2] = (char) charToGlyphTable[glyphBuf[i2]];
                }
                float[] gfxFontWidths = new float[len];
                textObj.fontObj.gfxFont.getGlyphWidths(indexes, 0, len, fontSize, gfxFontWidths);
                for (int i3 = 0; i3 < len; i3++) {
                    charWidths[i3] = (int) (gfxFontWidths[i3] + 0.5f);
                }
                for (int i4 = 1; i4 < len; i4++) {
                    charSpacing[i4] = xyPts[i4 * 2] - (xyPts[(i4 - 1) * 2] + charWidths[i4 - 1]);
                }
            }
            int avgWordSize = numberSpaces > 0 ? len / numberSpaces : len;
            if (avgWordSize >= 8 && (maxDistBetweenChars <= minSpaceWidth + 1 || numberSmallDistances > (len * 2) / 3)) {
                minSpaceWidth = fontSize / 7;
            }
            boolean bAddSpaces = (numberSpaces == 0 || avgWordSize >= 8) && numCJKChars < len;
            boolean bNewWord = false;
            for (int i5 = 0; i5 < len; i5++) {
                int xyIndex2 = i5 * 2;
                if (bHasEncoding) {
                    if ((bAddSpaces || i5 == 0) && charSpacing[i5] >= minSpaceWidth && (i5 == len - 1 || charSpacing[i5 + 1] + charSpacing[i5] > minSpaceWidth)) {
                        bNewWord = true;
                    }
                    if (this.bLastCJKChar || numCJKChars > 0) {
                        char ch2 = textObjBuf[i5];
                        if (ch2 >= 12352 && ch2 <= 64106) {
                            if (!this.bLastCJKChar || i5 == 0 || charWidths[i5 - 1] > fontSize + 2) {
                                bNewWord = true;
                            }
                            this.bLastCJKChar = true;
                        } else {
                            if (this.bLastCJKChar && ch2 > '.') {
                                bNewWord = true;
                            }
                            this.bLastCJKChar = false;
                        }
                    }
                    int w = charWidths[i5];
                    if (this.bLastCJKChar && w > fontSize + 2 && i5 < len - 1 && textObjBuf[i5 + 1] > '.') {
                        w = fontSize;
                    }
                    if (this.bPageHasHindiChars && textObjBuf[i5] == ' ' && charToGlyphTable != null) {
                        int index = charToGlyphTable[glyphBuf[i5]];
                        synchronized (gfxFont.glyphPathLoaded) {
                            if (!gfxFont.glyphPathLoaded[index]) {
                                gfxFont.loadGlyphPath(index);
                            }
                        }
                        Path path = glyphPaths[index];
                        if (path != null) {
                            textObjBuf[i5] = 160;
                        }
                    }
                    addChar(xyPts[xyIndex2], xyPts[xyIndex2 + 1] - fontSize, w, (fontSize * 4) / 3, textObjBuf[i5], glyphBuf[i5], textObj, bNewWord);
                    bNewWord = false;
                } else {
                    int glyphIndex = 0;
                    if (charToGlyphTable != null) {
                        glyphIndex = charToGlyphTable[glyphBuf[i5]];
                        synchronized (gfxFont.glyphPathLoaded) {
                            if (!gfxFont.glyphPathLoaded[glyphIndex]) {
                                gfxFont.loadGlyphPath(glyphIndex);
                            }
                        }
                    }
                    if (charToGlyphTable != null && glyphPaths[glyphIndex] == null) {
                        bNewWord = true;
                    } else {
                        if (charSpacing[i5] >= minSpaceWidth) {
                            bNewWord = true;
                        }
                        addChar(xyPts[xyIndex2], xyPts[xyIndex2 + 1] - fontSize, charWidths[i5], (fontSize * 4) / 3, textObjBuf[i5], glyphBuf[i5], textObj, bNewWord);
                        bNewWord = false;
                    }
                }
            }
            return;
        }
        if (textObj.wMode == 1) {
            for (int i6 = 0; i6 < len; i6++) {
                int xyIndex3 = i6 * 2;
                addChar(xyPts[xyIndex3], xyPts[xyIndex3 + 1] - fontSize, fontSize, (fontSize * 4) / 3, textObjBuf[i6], glyphBuf[i6], textObj, false);
            }
            return;
        }
        if (len > 1) {
            for (int i7 = 0; i7 < len; i7++) {
                int xyIndex4 = i7 * 2;
                if (i7 < len - 1) {
                    addChar(xyPts[xyIndex4], xyPts[xyIndex4 + 1] - ((fontSize * 2) / 3), xyPts[xyIndex4 + 2] - xyPts[xyIndex4], fontSize, textObjBuf[i7], glyphBuf[i7], textObj, false);
                } else {
                    int charWidth2 = (textObj.userBBox.f166x + textObj.userBBox.width) - xyPts[xyIndex4];
                    addChar(xyPts[xyIndex4], xyPts[xyIndex4 + 1] - ((fontSize * 2) / 3), charWidth2, fontSize, textObjBuf[i7], glyphBuf[i7], textObj, false);
                }
            }
            return;
        }
        if (len == 1) {
            addChar(xyPts[0], xyPts[1] - ((fontSize * 2) / 3), (fontSize * 2) / 3, fontSize, textObjBuf[0], glyphBuf[0], textObj, false);
        }
    }

    private void addChar(int x, int y, int dx, int dy, char c, char glyph, TextObj textObj, boolean bNewWord) {
        int fontSize = textObj.getFontSize();
        if (c != ' ') {
            boolean bNewTextLine = false;
            if (this.curTextLine == null) {
                bNewTextLine = true;
            } else if (textObj.wMode == 0) {
                if (y > this.curTextLine.yEnd - 2 || y + dy < this.curTextLine.yBegin + 2 || this.curTextLine.wMode != 0) {
                    bNewTextLine = true;
                } else if (x + dx < this.curTextLine.xEnd) {
                    if (x + dx < this.curTextLine.lastWord.lastChar.xBegin) {
                        bNewTextLine = true;
                    }
                } else if (x > this.curTextLine.xEnd + 150) {
                    int textObjBaseline = textObj.getXYUserPts()[1];
                    if (textObjBaseline != this.curTextLine.baseline) {
                        bNewTextLine = true;
                    }
                }
            } else if (x > this.curTextLine.xEnd - 2 || x + dx < this.curTextLine.xBegin + 2 || this.curTextLine.wMode != 1) {
                bNewTextLine = true;
            } else if (y + dy < this.curTextLine.yEnd && y + dy < this.curTextLine.lastWord.lastChar.yBegin) {
                bNewTextLine = true;
            }
            if (bNewTextLine) {
                int baseline = textObj.getXYUserPts()[1];
                int i = this.layerCount;
                this.layerCount = i + 1;
                this.curTextLine = new TextLineObj(x, y, x + dx, y + dy, baseline, i, fontSize, textObj.direction, textObj.wMode);
                addTextLine(this.curTextLine);
                this.curWord = null;
            }
            if (this.curWord == null || bNewWord) {
                this.curWord = new WordObj(x, y, x + dx, y + dy, y + dy, fontSize);
                this.curTextLine.AddWord(this.curWord);
            }
            this.curWord.AddChar(new CharObj(x, y, x + dx, y + dy, y + dy, c, glyph, textObj));
            if (textObj.wMode == 0) {
                this.curTextLine.xEnd = this.curWord.xEnd;
                this.curTextLine.yBegin = Math.min(this.curTextLine.yBegin, this.curWord.yBegin);
                this.curTextLine.yEnd = Math.max(this.curTextLine.yEnd, this.curWord.yEnd);
                return;
            }
            this.curTextLine.yEnd = this.curWord.yEnd;
            this.curTextLine.xBegin = Math.min(this.curTextLine.xBegin, this.curWord.xBegin);
            this.curTextLine.xEnd = Math.max(this.curTextLine.xEnd, this.curWord.xEnd);
            return;
        }
        this.curWord = null;
    }

    public void addPath(PathObj pathObjA, int specialBlockNumberA) {
        boolean bHorLine = false;
        boolean bVertLine = false;
        if (pathObjA.getGroupNum() == 0) {
            if (specialBlockNumberA != 0) {
                if (specialBlockNumberA != this.lastSpecialBlockNumber) {
                    this.lastSpecialBlock = new BlockObj(pathObjA.userBBox.f166x, pathObjA.userBBox.f167y, pathObjA.userBBox.f166x + pathObjA.userBBox.width, pathObjA.userBBox.f167y + pathObjA.userBBox.height, 0, -1, 2, 0, 0);
                    addBlock(this.lastSpecialBlock);
                    this.lastSpecialBlockNumber = specialBlockNumberA;
                    this.lastSpecialPathColl = null;
                }
                if (this.lastSpecialPathColl == null) {
                    this.lastSpecialPathColl = new PathColl(pathObjA, false, false, 0);
                    this.lastSpecialBlock.AddPathColl(this.lastSpecialPathColl);
                }
                this.lastSpecialPathColl.addPathObj(pathObjA);
                this.lastSpecialBlock.xBegin = Math.min(this.lastSpecialPathColl.xBegin, this.lastSpecialBlock.xBegin);
                this.lastSpecialBlock.yBegin = Math.min(this.lastSpecialPathColl.yBegin, this.lastSpecialBlock.yBegin);
                this.lastSpecialBlock.xEnd = Math.max(this.lastSpecialPathColl.xEnd, this.lastSpecialBlock.xEnd);
                this.lastSpecialBlock.yEnd = Math.max(this.lastSpecialPathColl.yEnd, this.lastSpecialBlock.yEnd);
                this.curTextLine = null;
                this.lastSpecialImageColl = null;
                return;
            }
            this.lastSpecialBlockNumber = 0;
            int width = pathObjA.userBBox.width;
            if (width <= 0) {
                width = 1;
            }
            int height = pathObjA.userBBox.height;
            if (height <= 0) {
                height = 1;
            }
            int xBegin = pathObjA.userBBox.f166x;
            int yBegin = pathObjA.userBBox.f167y;
            if (height < MEDSPACEPAD) {
                int aspectRatio = (height * 100) / width;
                if (aspectRatio <= 34 && yBegin >= 0 && yBegin < this.pageHeight) {
                    bHorLine = true;
                }
            }
            if (width < MEDSPACEPAD) {
                int aspectRatio2 = (width * 100) / height;
                if (aspectRatio2 <= 34 && xBegin >= 0 && xBegin < this.pageWidth) {
                    bVertLine = true;
                }
            }
            if (bHorLine) {
                Vector<PathColl>[] vectorArr = this.lineArray.horLines;
                if (vectorArr[yBegin] != null) {
                    PathColl pathColl = vectorArr[yBegin].lastElement();
                    if (pathColl.xEnd + MEDSPACEPAD >= xBegin && pathColl.xBegin - 30 < xBegin + width) {
                        if (xBegin < pathColl.xBegin) {
                            pathColl.xBegin = xBegin;
                        }
                        if (xBegin + width > pathColl.xEnd) {
                            pathColl.xEnd = xBegin + width;
                        }
                        pathColl.pathObjs.addElement(pathObjA);
                        return;
                    }
                    int i = this.layerCount;
                    this.layerCount = i + 1;
                    PathColl pathColl2 = new PathColl(pathObjA, bHorLine, bVertLine, i);
                    this.pathColls.addElement(pathColl2);
                    vectorArr[yBegin].addElement(pathColl2);
                    return;
                }
                int i2 = this.layerCount;
                this.layerCount = i2 + 1;
                PathColl pathColl3 = new PathColl(pathObjA, bHorLine, bVertLine, i2);
                this.pathColls.addElement(pathColl3);
                vectorArr[yBegin] = new Vector<>(5, 5);
                vectorArr[yBegin].addElement(pathColl3);
                return;
            }
            if (bVertLine) {
                Vector<PathColl>[] vectorArr2 = this.lineArray.vertLines;
                if (vectorArr2[xBegin] != null) {
                    PathColl pathColl4 = vectorArr2[xBegin].lastElement();
                    if (pathColl4.yEnd + MEDSPACEPAD >= yBegin && pathColl4.yBegin - 30 < yBegin + height) {
                        if (yBegin < pathColl4.yBegin) {
                            pathColl4.yBegin = yBegin;
                        }
                        if (yBegin + height > pathColl4.yEnd) {
                            pathColl4.yEnd = yBegin + height;
                        }
                        pathColl4.pathObjs.addElement(pathObjA);
                        return;
                    }
                    int i3 = this.layerCount;
                    this.layerCount = i3 + 1;
                    PathColl pathColl5 = new PathColl(pathObjA, bHorLine, bVertLine, i3);
                    this.pathColls.addElement(pathColl5);
                    vectorArr2[xBegin].addElement(pathColl5);
                    return;
                }
                int i4 = this.layerCount;
                this.layerCount = i4 + 1;
                PathColl pathColl6 = new PathColl(pathObjA, bHorLine, bVertLine, i4);
                this.pathColls.addElement(pathColl6);
                vectorArr2[xBegin] = new Vector<>(5, 5);
                vectorArr2[xBegin].addElement(pathColl6);
                return;
            }
            int i5 = this.layerCount;
            this.layerCount = i5 + 1;
            this.pathColls.addElement(new PathColl(pathObjA, bHorLine, bVertLine, i5));
        }
    }

    public void addImage(ImageObj imageObjA, int specialBlockNumberA) {
        if (specialBlockNumberA != 0) {
            if (specialBlockNumberA != this.lastSpecialBlockNumber) {
                this.lastSpecialBlock = new BlockObj(imageObjA.userBBox.f166x, imageObjA.userBBox.f167y, imageObjA.userBBox.f166x + imageObjA.userBBox.width, imageObjA.userBBox.f167y + imageObjA.userBBox.height, 0, -1, 2, 0, 0);
                addBlock(this.lastSpecialBlock);
                this.lastSpecialBlockNumber = specialBlockNumberA;
                this.curTextLine = null;
                this.lastSpecialImageColl = null;
            }
            if (this.lastSpecialImageColl == null) {
                this.lastSpecialImageColl = new ImageColl(imageObjA, 0);
                this.lastSpecialBlock.AddImageColl(this.lastSpecialImageColl);
            }
            this.lastSpecialImageColl.addImageObj(imageObjA);
            this.lastSpecialBlock.xBegin = Math.min(this.lastSpecialImageColl.xBegin, this.lastSpecialBlock.xBegin);
            this.lastSpecialBlock.yBegin = Math.min(this.lastSpecialImageColl.yBegin, this.lastSpecialBlock.yBegin);
            this.lastSpecialBlock.xEnd = Math.max(this.lastSpecialImageColl.xEnd, this.lastSpecialBlock.xEnd);
            this.lastSpecialBlock.yEnd = Math.max(this.lastSpecialImageColl.yEnd, this.lastSpecialBlock.yEnd);
            this.curTextLine = null;
            this.lastSpecialPathColl = null;
            return;
        }
        this.lastSpecialBlockNumber = 0;
        ImageColl imageColl = null;
        boolean bOverlap = false;
        if (this.imageColls.size() > 0) {
            ImageColl imageColl2 = this.imageColls.lastElement();
            imageColl = imageColl2;
            XYRect bbox = imageObjA.userBBox;
            if (bbox.f166x >= imageColl.xBegin && bbox.f167y >= imageColl.yBegin && bbox.f166x + bbox.width <= imageColl.xEnd && bbox.f167y + bbox.height <= imageColl.yEnd) {
                bOverlap = true;
            } else if (bbox.f166x < imageColl.xEnd && bbox.f167y < imageColl.yEnd && bbox.f166x + bbox.width > imageColl.xBegin && bbox.f167y + bbox.height > imageColl.yBegin) {
                int xBegin = Math.max(bbox.f166x, imageColl.xBegin);
                int yBegin = Math.max(bbox.f167y, imageColl.yBegin);
                int xEnd = Math.min(bbox.f166x + bbox.width, imageColl.xEnd);
                int yEnd = Math.min(bbox.f167y + bbox.height, imageColl.yEnd);
                int area = (xEnd - xBegin) * (yEnd - yBegin);
                if (imageColl.area > 0) {
                    float ratio = area / imageColl.area;
                    if (ratio > 0.5f && ratio < 1.5d) {
                        bOverlap = true;
                    }
                }
            }
        }
        if (bOverlap) {
            XYRect bbox2 = imageObjA.userBBox;
            imageColl.imageObjs.addElement(imageObjA);
            imageColl.xBegin = Math.min(bbox2.f166x, imageColl.xBegin);
            imageColl.yBegin = Math.min(bbox2.f167y, imageColl.yBegin);
            imageColl.xEnd = Math.max(bbox2.f166x + bbox2.width, imageColl.xEnd);
            imageColl.yEnd = Math.max(bbox2.f167y + bbox2.height, imageColl.yEnd);
            return;
        }
        int i = this.layerCount;
        this.layerCount = i + 1;
        ImageColl imageColl3 = new ImageColl(imageObjA, i);
        this.imageColls.addElement(imageColl3);
    }

    private void addTextLine(TextLineObj textLine) {
        if (this.lastSpecialBlockNumber != 0) {
            this.lastSpecialBlock.AddTextLine(textLine);
            return;
        }
        if (this.firstTextLine == null) {
            this.firstTextLine = textLine;
            this.lastTextLine = textLine;
        } else {
            this.lastTextLine.nextTextLine = textLine;
            textLine.prevTextLine = this.lastTextLine;
            this.lastTextLine = textLine;
        }
    }

    private void mergeTextLines(PDFObserver pdfObserver) {
        int progressCount = 0;
        TextLineObj textLine1 = this.firstTextLine;
        while (textLine1 != null) {
            if (textLine1.wMode == 0) {
                int maxSpacing = textLine1.fontSize;
                int closestSpacing = maxSpacing + 1;
                TextLineObj closestTextLine = null;
                for (TextLineObj textLine2 = this.firstTextLine; textLine2 != null; textLine2 = textLine2.nextTextLine) {
                    if (textLine2 != textLine1) {
                        boolean merge = true;
                        if (textLine2.yBegin > textLine1.yEnd || textLine2.yEnd < textLine1.yBegin) {
                            merge = false;
                        } else if (textLine2.xBegin < textLine1.xEnd - 20) {
                            if (textLine1.baseline != textLine2.baseline || textLine2.xBegin < textLine1.xBegin) {
                                merge = false;
                            } else {
                                boolean bHindi = false;
                                if (textLine1.firstWord.firstChar.unicodeValue >= HINDI_MIN && textLine1.firstWord.firstChar.unicodeValue <= 2559) {
                                    bHindi = true;
                                } else if (textLine1.firstWord.firstChar.unicodeValue >= HINDI_MIN && textLine1.firstWord.firstChar.unicodeValue <= 2559) {
                                    bHindi = true;
                                }
                                if (!bHindi) {
                                    merge = false;
                                }
                            }
                        } else if (textLine2.xBegin - textLine1.xEnd > maxSpacing) {
                            merge = false;
                        }
                        if (merge && (closestTextLine == null || textLine2.xBegin - textLine1.xEnd < closestSpacing)) {
                            closestTextLine = textLine2;
                            closestSpacing = textLine2.xBegin - textLine1.xEnd;
                        }
                    }
                }
                boolean merge2 = false;
                if (closestTextLine != null) {
                    merge2 = true;
                    if (closestSpacing >= MEDSPACEPAD && textLine1.nextTextLine != null && textLine1.nextTextLine != closestTextLine && Math.abs(textLine1.nextTextLine.layer - textLine1.layer) < Math.abs(closestTextLine.layer - textLine1.layer)) {
                        merge2 = false;
                    }
                }
                if (merge2 && closestTextLine.wMode == 0) {
                    combineTextLines(textLine1, closestTextLine);
                } else {
                    textLine1 = textLine1.nextTextLine;
                }
                progressCount++;
                if (progressCount == 20) {
                    progressCount = 0;
                    if (pdfObserver != null && pdfObserver.pdfCancelled()) {
                        return;
                    }
                } else {
                    continue;
                }
            } else {
                textLine1 = textLine1.nextTextLine;
            }
        }
    }

    private void fixUpWordsInTextLine() {
        for (TextLineObj textLine = this.firstTextLine; textLine != null; textLine = textLine.nextTextLine) {
            boolean bDone = false;
            for (int count = 20; !bDone && count > 0; count--) {
                bDone = true;
                WordObj word = textLine.firstWord;
                while (word.nextWord != null) {
                    WordObj nextWord = word.nextWord;
                    int maxDiff = word.fontSize / 7;
                    if (nextWord.xBegin - word.xEnd <= maxDiff) {
                        int baselineDiff = Math.abs(word.baseline - nextWord.baseline);
                        int fontSizeDiff = Math.abs(word.fontSize - nextWord.fontSize);
                        if (baselineDiff <= maxDiff && fontSizeDiff <= maxDiff) {
                            if (nextWord.xBegin >= word.xBegin) {
                                word.xEnd = nextWord.xEnd;
                                word.yBegin = Math.min(word.yBegin, nextWord.yBegin);
                                word.yEnd = Math.max(word.yEnd, nextWord.yEnd);
                                word.lastChar.nextChar = nextWord.firstChar;
                                nextWord.firstChar.prevChar = word.lastChar;
                                word.lastChar = nextWord.lastChar;
                                word.nextWord = nextWord.nextWord;
                                if (word.nextWord != null) {
                                    word.nextWord.prevWord = word;
                                } else {
                                    textLine.lastWord = word;
                                }
                            } else {
                                if (word.prevWord != null) {
                                    word.prevWord.nextWord = nextWord;
                                } else {
                                    textLine.firstWord = nextWord;
                                }
                                word.nextWord = nextWord.nextWord;
                                if (word.nextWord != null) {
                                    word.nextWord.prevWord = word;
                                } else {
                                    textLine.lastWord = word;
                                }
                                nextWord.nextWord = word;
                                word.prevWord = nextWord;
                                bDone = false;
                            }
                        } else {
                            word = nextWord;
                        }
                    } else {
                        word = nextWord;
                    }
                }
            }
        }
    }

    private void combineTextLines(TextLineObj leftTextLine, TextLineObj rightTextLine) {
        leftTextLine.xBegin = Math.min(leftTextLine.xBegin, rightTextLine.xBegin);
        leftTextLine.yBegin = Math.min(leftTextLine.yBegin, rightTextLine.yBegin);
        leftTextLine.xEnd = Math.max(leftTextLine.xEnd, rightTextLine.xEnd);
        leftTextLine.yEnd = Math.max(leftTextLine.yEnd, rightTextLine.yEnd);
        leftTextLine.lastWord.nextWord = rightTextLine.firstWord;
        rightTextLine.firstWord.prevWord = leftTextLine.lastWord;
        leftTextLine.lastWord = rightTextLine.lastWord;
        if (rightTextLine.prevTextLine != null) {
            rightTextLine.prevTextLine.nextTextLine = rightTextLine.nextTextLine;
            if (rightTextLine.nextTextLine != null) {
                rightTextLine.nextTextLine.prevTextLine = rightTextLine.prevTextLine;
            }
        } else {
            this.firstTextLine = rightTextLine.nextTextLine;
            rightTextLine.nextTextLine.prevTextLine = null;
        }
        rightTextLine.xBegin = 0;
        rightTextLine.yBegin = 0;
        rightTextLine.xEnd = 0;
        rightTextLine.yEnd = 0;
    }

    private void findParagraphs() {
        int distanceAbove;
        int distanceBelow;
        for (TextLineObj textLine1 = this.firstTextLine; textLine1 != null; textLine1 = textLine1.nextTextLine) {
            TextLineObj closestTextLineAbove = null;
            TextLineObj closestTextLineBelow = null;
            int closestDistanceAbove = 100 + 1;
            int closestDistanceBelow = 100 + 1;
            TextLineObj textLine2 = this.firstTextLine;
            if (textLine1.wMode == 0) {
                while (textLine2 != null) {
                    if (textLine1 != textLine2 && textLine2.xBegin < textLine1.xEnd && textLine2.xEnd > textLine1.xBegin) {
                        if (textLine2.yBegin < textLine1.yBegin) {
                            int distance = textLine1.yBegin - textLine2.yBegin;
                            if (distance < closestDistanceAbove && textLine2.wMode == 0) {
                                closestDistanceAbove = distance;
                                closestTextLineAbove = textLine2;
                            }
                        } else {
                            int distance2 = textLine2.yBegin - textLine1.yBegin;
                            if (distance2 < closestDistanceBelow && textLine2.wMode == 0) {
                                closestDistanceBelow = distance2;
                                closestTextLineBelow = textLine2;
                            }
                        }
                    }
                    textLine2 = textLine2.nextTextLine;
                }
            } else {
                while (textLine2 != null) {
                    if (textLine1 != textLine2 && textLine2.yBegin < textLine1.yEnd && textLine2.yEnd > textLine1.yBegin) {
                        if (textLine2.xBegin > textLine1.xBegin) {
                            int distance3 = textLine2.xBegin - textLine1.xBegin;
                            if (distance3 < closestDistanceAbove && textLine2.wMode == 1) {
                                closestDistanceAbove = distance3;
                                closestTextLineAbove = textLine2;
                            }
                        } else {
                            int distance4 = textLine1.xBegin - textLine2.xBegin;
                            if (distance4 < closestDistanceBelow && textLine2.wMode == 1) {
                                closestDistanceBelow = distance4;
                                closestTextLineBelow = textLine2;
                            }
                        }
                    }
                    textLine2 = textLine2.nextTextLine;
                }
            }
            textLine1.aboveTextLine = closestTextLineAbove;
            textLine1.belowTextLine = closestTextLineBelow;
        }
        for (TextLineObj textLine3 = this.firstTextLine; textLine3 != null; textLine3 = textLine3.nextTextLine) {
            TextLineObj textLineAbove = textLine3.aboveTextLine;
            if (textLineAbove != null && textLineAbove.belowTextLine != textLine3) {
                textLine3.aboveTextLine = null;
            }
            TextLineObj textLineBelow = textLine3.belowTextLine;
            if (textLineBelow != null && textLineBelow.aboveTextLine != textLine3) {
                textLine3.belowTextLine = null;
            }
        }
        for (TextLineObj textLine4 = this.firstTextLine; textLine4 != null; textLine4 = textLine4.nextTextLine) {
            TextLineObj textLineAbove2 = textLine4.aboveTextLine;
            TextLineObj textLineBelow2 = textLine4.belowTextLine;
            if (textLineAbove2 != null && textLineBelow2 != null) {
                if (textLine4.wMode == 0) {
                    distanceAbove = textLine4.yBegin - textLineAbove2.yBegin;
                    distanceBelow = textLineBelow2.yBegin - textLine4.yBegin;
                } else {
                    distanceAbove = textLineAbove2.xBegin - textLine4.xBegin;
                    distanceBelow = textLine4.xBegin - textLineBelow2.xBegin;
                }
                if (distanceAbove > (distanceBelow / 4) + distanceBelow) {
                    textLineAbove2.belowTextLine = null;
                    textLine4.aboveTextLine = null;
                }
                if (distanceBelow > (distanceAbove / 4) + distanceAbove) {
                    textLineBelow2.aboveTextLine = null;
                    textLine4.belowTextLine = null;
                }
            }
        }
        for (TextLineObj textLine5 = this.firstTextLine; textLine5 != null; textLine5 = textLine5.nextTextLine) {
            TextLineObj textLineAbove3 = textLine5.aboveTextLine;
            if (textLineAbove3 != null && IsBulleted(textLine5)) {
                textLineAbove3.belowTextLine = null;
                textLine5.aboveTextLine = null;
            }
        }
        for (TextLineObj textLine6 = this.firstTextLine; textLine6 != null; textLine6 = textLine6.nextTextLine) {
            TextLineObj textLineAbove4 = textLine6.aboveTextLine;
            TextLineObj textLineBelow3 = textLine6.belowTextLine;
            if ((textLineAbove4 != null || textLineBelow3 != null) && IsDotLeader(textLine6)) {
                if (textLineAbove4 != null) {
                    textLineAbove4.belowTextLine = null;
                    textLine6.aboveTextLine = null;
                }
                if (textLineBelow3 != null) {
                    textLineBelow3.aboveTextLine = null;
                    textLine6.belowTextLine = null;
                }
            }
        }
        for (TextLineObj textLine7 = this.firstTextLine; textLine7 != null; textLine7 = textLine7.nextTextLine) {
            boolean bFound = true;
            while (bFound) {
                bFound = false;
                if (textLine7.aboveTextLine == null && textLine7.belowTextLine != null) {
                    if (textLine7.wMode == 0) {
                        Vector<LineMergeInfo> lineMergeInfoArray = new Vector<>(MEDSPACEPAD, 20);
                        int xBegin = this.pageWidth;
                        int xEnd = 0;
                        int numberLines = 0;
                        for (TextLineObj textLine8 = textLine7; textLine8 != null; textLine8 = textLine8.belowTextLine) {
                            LineMergeInfo lineMergeInfo = new LineMergeInfo();
                            lineMergeInfo.textLine = textLine8;
                            if (textLine8.xBegin < xBegin) {
                                xBegin = textLine8.xBegin;
                            }
                            if (textLine8.xEnd > xEnd) {
                                xEnd = textLine8.xEnd;
                            }
                            lineMergeInfo.LeftWordWidth = textLine8.firstWord.xEnd - textLine8.firstWord.xBegin;
                            TextLineObj textLineAbove5 = textLine8.aboveTextLine;
                            if (textLineAbove5 != null) {
                                lineMergeInfo.SpaceAtLeftFromAboveLine = textLine8.xBegin - textLineAbove5.xBegin;
                                lineMergeInfo.SpaceAtRightFromAboveLine = textLineAbove5.xEnd - textLine8.xEnd;
                            }
                            TextLineObj textLineBelow4 = textLine8.belowTextLine;
                            if (textLineBelow4 != null) {
                                lineMergeInfo.SpaceAtLeftFromBelowLine = textLine8.xBegin - textLineBelow4.xBegin;
                                lineMergeInfo.SpaceAtRightFromBelowLine = textLineBelow4.xEnd - textLine8.xEnd;
                            }
                            lineMergeInfoArray.addElement(lineMergeInfo);
                            numberLines++;
                        }
                        for (int lineNumber = 0; lineNumber < numberLines; lineNumber++) {
                            LineMergeInfo lineMergeInfo2 = lineMergeInfoArray.elementAt(lineNumber);
                            lineMergeInfo2.SpaceAtLeftFromMaxLine = lineMergeInfo2.textLine.xBegin - xBegin;
                            lineMergeInfo2.SpaceAtRightFromMaxLine = xEnd - lineMergeInfo2.textLine.xEnd;
                        }
                        for (int lineNumber2 = 1; lineNumber2 < numberLines; lineNumber2++) {
                            boolean bUnlinkAbove = false;
                            LineMergeInfo lineMergeInfoAbove = lineMergeInfoArray.elementAt(lineNumber2 - 1);
                            LineMergeInfo lineMergeInfo3 = lineMergeInfoArray.elementAt(lineNumber2);
                            int minRightSpace = Math.min(lineMergeInfoAbove.SpaceAtRightFromAboveLine, lineMergeInfoAbove.SpaceAtRightFromBelowLine);
                            if (lineNumber2 == 1 && lineMergeInfoAbove.SpaceAtRightFromBelowLine > lineMergeInfo3.LeftWordWidth + 20) {
                                bUnlinkAbove = true;
                            } else if (lineNumber2 > 1 && minRightSpace > lineMergeInfo3.LeftWordWidth + 20) {
                                bUnlinkAbove = true;
                            } else if (lineMergeInfo3.SpaceAtLeftFromAboveLine > MEDSPACEPAD && lineMergeInfo3.SpaceAtLeftFromBelowLine > MEDSPACEPAD) {
                                bUnlinkAbove = true;
                            }
                            if (bUnlinkAbove) {
                                bFound = true;
                                lineMergeInfo3.textLine.aboveTextLine = null;
                                lineMergeInfoAbove.textLine.belowTextLine = null;
                            }
                        }
                    } else {
                        Vector<LineMergeInfo> lineMergeInfoArray2 = new Vector<>(MEDSPACEPAD, 20);
                        int yBegin = this.pageHeight;
                        int yEnd = 0;
                        int numberLines2 = 0;
                        for (TextLineObj textLine9 = textLine7; textLine9 != null; textLine9 = textLine9.belowTextLine) {
                            LineMergeInfo lineMergeInfo4 = new LineMergeInfo();
                            lineMergeInfo4.textLine = textLine9;
                            if (textLine9.yBegin < yBegin) {
                                yBegin = textLine9.yBegin;
                            }
                            if (textLine9.yEnd > yEnd) {
                                yEnd = textLine9.yEnd;
                            }
                            lineMergeInfo4.LeftWordWidth = textLine9.firstWord.firstChar.yEnd - textLine9.firstWord.firstChar.yBegin;
                            TextLineObj textLineAbove6 = textLine9.aboveTextLine;
                            if (textLineAbove6 != null) {
                                lineMergeInfo4.SpaceAtLeftFromAboveLine = textLine9.yBegin - textLineAbove6.yBegin;
                                lineMergeInfo4.SpaceAtRightFromAboveLine = textLineAbove6.yEnd - textLine9.yEnd;
                            }
                            TextLineObj textLineBelow5 = textLine9.belowTextLine;
                            if (textLineBelow5 != null) {
                                lineMergeInfo4.SpaceAtLeftFromBelowLine = textLine9.yBegin - textLineBelow5.yBegin;
                                lineMergeInfo4.SpaceAtRightFromBelowLine = textLineBelow5.yEnd - textLine9.yEnd;
                            }
                            lineMergeInfoArray2.addElement(lineMergeInfo4);
                            numberLines2++;
                        }
                        for (int lineNumber3 = 0; lineNumber3 < numberLines2; lineNumber3++) {
                            LineMergeInfo lineMergeInfo5 = lineMergeInfoArray2.elementAt(lineNumber3);
                            lineMergeInfo5.SpaceAtLeftFromMaxLine = lineMergeInfo5.textLine.yBegin - yBegin;
                            lineMergeInfo5.SpaceAtRightFromMaxLine = yEnd - lineMergeInfo5.textLine.yEnd;
                        }
                        for (int lineNumber4 = 1; lineNumber4 < numberLines2; lineNumber4++) {
                            boolean bUnlinkAbove2 = false;
                            LineMergeInfo lineMergeInfoAbove2 = lineMergeInfoArray2.elementAt(lineNumber4 - 1);
                            LineMergeInfo lineMergeInfo6 = lineMergeInfoArray2.elementAt(lineNumber4);
                            int minRightSpace2 = Math.min(lineMergeInfoAbove2.SpaceAtRightFromAboveLine, lineMergeInfoAbove2.SpaceAtRightFromBelowLine);
                            if (lineNumber4 == 1 && lineMergeInfoAbove2.SpaceAtRightFromBelowLine > lineMergeInfo6.LeftWordWidth + 20) {
                                bUnlinkAbove2 = true;
                            } else if (lineNumber4 > 1 && minRightSpace2 > lineMergeInfo6.LeftWordWidth + 20) {
                                bUnlinkAbove2 = true;
                            } else if (lineMergeInfo6.SpaceAtLeftFromAboveLine > MEDSPACEPAD && lineMergeInfo6.SpaceAtLeftFromBelowLine > MEDSPACEPAD) {
                                bUnlinkAbove2 = true;
                            }
                            if (bUnlinkAbove2) {
                                bFound = true;
                                lineMergeInfo6.textLine.aboveTextLine = null;
                                lineMergeInfoAbove2.textLine.belowTextLine = null;
                            }
                        }
                    }
                }
            }
        }
    }

    public void makeTextBlockObjs() {
        for (TextLineObj textLine1 = this.firstTextLine; textLine1 != null; textLine1 = textLine1.nextTextLine) {
            if (textLine1.aboveTextLine == null && !textLine1.bInBlock) {
                BlockObj block = new BlockObj(textLine1.xBegin, textLine1.yBegin, textLine1.xEnd, textLine1.yEnd, textLine1.layer, -1, 1, textLine1.direction, textLine1.wMode);
                addBlock(block);
                for (TextLineObj textLine2 = textLine1; textLine2 != null; textLine2 = textLine2.belowTextLine) {
                    block.AddTextLine(textLine2);
                }
            }
        }
    }

    private void addBlock(BlockObj block) {
        this.blocks.addElement(block);
    }

    public Vector<BlockObj> getBlocks() {
        return this.blocks;
    }

    public Vector<ReflowBlockObj> getReflowBlocks() {
        return this.reflowBlocks;
    }

    public Vector<ReflowBlockObj> getReflowAnnotationBlocks() {
        return this.reflowAnnotBlocks;
    }

    public BlockObj getBlockObjFromPoint(Point pt, boolean readMode) {
        Enumeration<BlockObj> en = this.blocks.elements();
        while (en.hasMoreElements()) {
            BlockObj blockObj = en.nextElement();
            if (blockObj.type == 1 || blockObj.type == 2 || blockObj.type == 3) {
                if (readMode) {
                    if (pt.x > blockObj.reflowXBegin && pt.y > blockObj.reflowYBegin && pt.x < blockObj.reflowXEnd && pt.y < blockObj.reflowYEnd) {
                        return blockObj;
                    }
                } else if (pt.x > blockObj.xBegin && pt.y > blockObj.yBegin && pt.x < blockObj.xEnd && pt.y < blockObj.yEnd) {
                    return blockObj;
                }
            }
        }
        return null;
    }

    public BlockObj getImageBlockObjFromPoint(Point pt, boolean readMode) {
        Enumeration<BlockObj> en = this.blocks.elements();
        while (en.hasMoreElements()) {
            BlockObj blockObj = en.nextElement();
            if (blockObj.type == 2) {
                if (readMode) {
                    if (pt.x > blockObj.reflowXBegin && pt.y > blockObj.reflowYBegin && pt.x < blockObj.reflowXEnd && pt.y < blockObj.reflowYEnd) {
                        return blockObj;
                    }
                } else if (pt.x > blockObj.xBegin && pt.y > blockObj.yBegin && pt.x < blockObj.xEnd && pt.y < blockObj.yEnd) {
                    return blockObj;
                }
            }
        }
        return null;
    }

    public ObjRange getObjRangeFromPoints(Point pt1, Point pt2, boolean allInsiders, boolean readMode, boolean singleLine, boolean singleWord) {
        boolean hyphen;
        int xBegin;
        int yBegin;
        int xEnd;
        int yEnd;
        int index = 0;
        CharObj char1 = null;
        CharObj char2 = null;
        double dist1 = Double.MAX_VALUE;
        double dist2 = Double.MAX_VALUE;
        int dx1 = 0;
        int dx2 = 0;
        int dy1 = 0;
        int dy2 = 0;
        int wMode1 = 0;
        int wMode2 = 0;
        int start = -1;
        int end = -1;
        TextLineObj textLine1 = null;
        TextLineObj textLine2 = null;
        boolean backwardSelection = false;
        int pt2y = singleLine ? pt1.y : pt2.y;
        Enumeration<BlockObj> en1 = this.blocks.elements();
        while (en1.hasMoreElements()) {
            BlockObj block = en1.nextElement();
            Enumeration<Object> en2 = block.objs.elements();
            while (en2.hasMoreElements()) {
                Object obj = en2.nextElement();
                if (obj instanceof TextLineObj) {
                    TextLineObj textLine = (TextLineObj) obj;
                    WordObj wordObj = textLine.firstWord;
                    while (wordObj != null) {
                        CharObj charObj = wordObj.firstChar;
                        while (charObj != null) {
                            charObj.index = index;
                            if (readMode) {
                                hyphen = (charObj.flags & 64) != 0;
                                xBegin = charObj.reflowXBegin;
                                yBegin = charObj.reflowYBegin;
                                xEnd = charObj.reflowXEnd;
                                yEnd = charObj.reflowYEnd;
                            } else {
                                hyphen = false;
                                xBegin = charObj.xBegin;
                                yBegin = charObj.yBegin;
                                xEnd = charObj.xEnd;
                                yEnd = charObj.yEnd;
                            }
                            if (!hyphen) {
                                int xCenter = (xBegin + xEnd) / 2;
                                int yCenter = (yBegin + yEnd) / 2;
                                if (allInsiders) {
                                    if (char1 == null) {
                                        char1 = charObj;
                                    } else {
                                        char2 = charObj;
                                    }
                                } else {
                                    double dist = Math.sqrt(((xCenter - pt1.x) * (xCenter - pt1.x)) + ((yCenter - pt1.y) * (yCenter - pt1.y)));
                                    if (dist < dist1) {
                                        char1 = charObj;
                                        dist1 = dist;
                                        dx1 = pt1.x - xCenter;
                                        dy1 = pt1.y - yCenter;
                                        wMode1 = readMode ? 0 : block.wMode;
                                        textLine1 = textLine;
                                    }
                                    double dist3 = Math.sqrt(((xCenter - pt2.x) * (xCenter - pt2.x)) + ((yCenter - pt2y) * (yCenter - pt2y)));
                                    if (dist3 < dist2) {
                                        char2 = charObj;
                                        dist2 = dist3;
                                        dx2 = pt2.x - xCenter;
                                        dy2 = pt2y - yCenter;
                                        wMode2 = readMode ? 0 : block.wMode;
                                        textLine2 = textLine;
                                    }
                                }
                            }
                            charObj = charObj.nextChar;
                            index++;
                        }
                        wordObj = wordObj.nextWord;
                        index++;
                    }
                }
            }
        }
        if (char1 != null && char2 != null) {
            if (singleWord) {
                while (char1.prevChar != null && Character.isLetterOrDigit(char1.prevChar.unicodeValue)) {
                    char1 = char1.prevChar;
                }
                while (char2.nextChar != null && Character.isLetterOrDigit(char2.nextChar.unicodeValue)) {
                    char2 = char2.nextChar;
                }
                start = char1.index;
                end = char2.index;
            } else if (char1 == char2) {
                if ((dx1 < 0 && dx2 > 0) || (dx1 > 0 && dx2 < 0)) {
                    start = char1.index;
                    end = char2.index;
                }
            } else if (char1.index < char2.index) {
                start = char1.index;
                end = char2.index;
                if (((wMode1 == 0 && dx1 > 0) || (wMode1 == 1 && dy1 > 0)) && start < end) {
                    start++;
                }
                if (((wMode2 == 0 && dx2 < 0) || (wMode2 == 1 && dy2 < 0)) && end > start) {
                    end--;
                }
            } else {
                backwardSelection = true;
                start = char2.index;
                end = char1.index;
                if (((wMode2 == 0 && dx2 > 0) || (wMode2 == 1 && dy2 > 0)) && start < end) {
                    start++;
                }
                if (((wMode1 == 0 && dx1 < 0) || (wMode1 == 1 && dy1 < 0)) && end > start) {
                    end--;
                }
            }
            if (singleLine && textLine1 != null && textLine2 != null && textLine1 != textLine2) {
                if (!backwardSelection) {
                    WordObj wordObj2 = textLine1.lastWord;
                    CharObj charObj2 = wordObj2.lastChar;
                    end = charObj2.index;
                } else {
                    WordObj wordObj3 = textLine1.firstWord;
                    CharObj charObj3 = wordObj3.firstChar;
                    start = charObj3.index;
                }
            }
            if (start != -1 && end != -1 && start <= end) {
                return new ObjRange(start, end);
            }
        }
        return null;
    }

    public PageRect getPageRectFromObjRange(ObjRange range, boolean includeText, boolean readMode) {
        boolean hyphen;
        int xBegin;
        int yBegin;
        int xEnd;
        int yEnd;
        int index = 0;
        int baseline = 0;
        int lastCharXBegin = ExploreByTouchHelper.INVALID_ID;
        int lastCharYBegin = ExploreByTouchHelper.INVALID_ID;
        StringBuffer chars = new StringBuffer(100);
        Vector<XYRect> rects = new Vector<>();
        Vector<Integer> baselines = new Vector<>();
        Vector<Integer> wModes = new Vector<>();
        Enumeration<BlockObj> en1 = this.blocks.elements();
        while (en1.hasMoreElements() && index <= range.end) {
            BlockObj block = en1.nextElement();
            XYRect rect = null;
            boolean wordBreak = false;
            if (index >= range.start && includeText && chars.length() > 0) {
                chars.append('\n');
            }
            Enumeration<Object> en2 = block.objs.elements();
            while (en2.hasMoreElements() && index <= range.end) {
                Object obj = en2.nextElement();
                if (obj instanceof TextLineObj) {
                    TextLineObj textLine = (TextLineObj) obj;
                    WordObj wordObj = textLine.firstWord;
                    if (!readMode) {
                        rect = null;
                        baseline = textLine.baseline;
                    }
                    while (wordObj != null && index <= range.end) {
                        CharObj charObj = wordObj.firstChar;
                        while (charObj != null && index <= range.end) {
                            if (index >= range.start) {
                                if (readMode) {
                                    hyphen = (charObj.flags & 64) != 0;
                                    int pad = (charObj.reflowYEnd - charObj.reflowYBegin) / 8;
                                    xBegin = charObj.reflowXBegin;
                                    yBegin = charObj.reflowYBegin - pad;
                                    xEnd = charObj.reflowXEnd;
                                    yEnd = charObj.reflowYEnd + pad;
                                } else {
                                    hyphen = false;
                                    xBegin = charObj.xBegin;
                                    yBegin = charObj.yBegin;
                                    xEnd = charObj.xEnd;
                                    yEnd = charObj.yEnd;
                                }
                                if (!hyphen) {
                                    boolean newBaseline = false;
                                    if (!readMode && baseline - charObj.baseline > 37) {
                                        baseline = charObj.baseline;
                                        newBaseline = true;
                                    }
                                    if (rect == null || newBaseline || (readMode && (xBegin < lastCharXBegin || yBegin < lastCharYBegin))) {
                                        rect = new XYRect(xBegin, yBegin, xEnd - xBegin, yEnd - yBegin);
                                        rects.add(rect);
                                        if (readMode) {
                                            baseline = yBegin + (((yEnd - yBegin) * 3) / 4);
                                        }
                                        baselines.add(new Integer(baseline));
                                        wModes.add(new Integer(block.wMode));
                                    } else {
                                        int minY = Math.min(rect.f167y, yBegin);
                                        int maxY = Math.max(rect.f167y + rect.height, yEnd);
                                        rect.f167y = minY;
                                        rect.height = maxY - minY;
                                        rect.width = xEnd - rect.f166x;
                                    }
                                    lastCharXBegin = xBegin;
                                    lastCharYBegin = yBegin;
                                    if (includeText) {
                                        if (wordBreak) {
                                            chars.append(RenderObj.RO_LINECAPSQUARE);
                                        }
                                        chars.append(charObj.unicodeValue);
                                        wordBreak = charObj == wordObj.lastChar;
                                    }
                                }
                            }
                            charObj = charObj.nextChar;
                            index++;
                        }
                        wordObj = wordObj.nextWord;
                        index++;
                    }
                }
            }
        }
        if (rects.size() > 0) {
            return new PageRect(rects, baselines, wModes, chars.toString(), 1);
        }
        return new PageRect();
    }

    public PageRect getPageRectFromImageRects(Vector<XYRect> xyRects, boolean readMode) {
        int bestArea = 0;
        BlockObj bestBlockObj = null;
        XYRect xyRect = xyRects.firstElement();
        Enumeration<BlockObj> en = this.blocks.elements();
        while (en.hasMoreElements()) {
            BlockObj blockObj = en.nextElement();
            if (blockObj.type == 2) {
                XYRect temp = new XYRect(blockObj.xBegin, blockObj.yBegin, blockObj.xEnd - blockObj.xBegin, blockObj.yEnd - blockObj.yBegin);
                temp.intersect(xyRect);
                int area = temp.width * temp.height;
                if (area > bestArea) {
                    bestArea = area;
                    bestBlockObj = blockObj;
                }
            }
        }
        if (bestBlockObj != null) {
            Vector<XYRect> rects = new Vector<>();
            if (readMode) {
                rects.add(new XYRect(bestBlockObj.reflowXBegin, bestBlockObj.reflowYBegin, bestBlockObj.reflowXEnd - bestBlockObj.reflowXBegin, bestBlockObj.reflowYEnd - bestBlockObj.reflowYBegin));
            } else {
                rects.add(new XYRect(bestBlockObj.xBegin, bestBlockObj.yBegin, bestBlockObj.xEnd - bestBlockObj.xBegin, bestBlockObj.yEnd - bestBlockObj.yBegin));
            }
            return new PageRect(rects, 1);
        }
        return new PageRect();
    }

    public PageRect getPageRectFromTextRects(Vector<XYRect> xyRects, boolean includeText, boolean readMode) {
        boolean hyphen;
        int xBegin;
        int yBegin;
        int xEnd;
        int yEnd;
        boolean done = false;
        int baseline = 0;
        int lastCharXBegin = ExploreByTouchHelper.INVALID_ID;
        int lastCharYBegin = ExploreByTouchHelper.INVALID_ID;
        int xyRectsSize = xyRects.size();
        StringBuffer chars = new StringBuffer(100);
        Vector<XYRect> rects = new Vector<>();
        Vector<Integer> baselines = new Vector<>();
        Vector<Integer> wModes = new Vector<>();
        boolean wordBreak = false;
        Enumeration<BlockObj> en1 = this.blocks.elements();
        while (en1.hasMoreElements() && !done) {
            BlockObj block = en1.nextElement();
            XYRect rect = null;
            if (includeText && chars.length() > 0) {
                chars.append('\n');
            }
            Enumeration<Object> en2 = block.objs.elements();
            while (en2.hasMoreElements() && !done) {
                Object obj = en2.nextElement();
                if (obj instanceof TextLineObj) {
                    TextLineObj textLine = (TextLineObj) obj;
                    if (!readMode) {
                        rect = null;
                        baseline = textLine.baseline;
                    }
                    for (WordObj wordObj = textLine.firstWord; wordObj != null && !done; wordObj = wordObj.nextWord) {
                        CharObj charObj = wordObj.firstChar;
                        while (charObj != null && !done) {
                            boolean inside = false;
                            int xCenter = (charObj.xBegin + charObj.xEnd) / 2;
                            int yCenter = (charObj.yBegin + charObj.yEnd) / 2;
                            for (int i = 0; i < xyRectsSize; i++) {
                                XYRect xyRect = xyRects.elementAt(i);
                                if (xyRect.contains(xCenter, yCenter)) {
                                    inside = true;
                                    break;
                                }
                            }
                            if (inside) {
                                if (readMode) {
                                    hyphen = (charObj.flags & 64) != 0;
                                    int pad = (charObj.reflowYEnd - charObj.reflowYBegin) / 8;
                                    xBegin = charObj.reflowXBegin;
                                    yBegin = charObj.reflowYBegin - pad;
                                    xEnd = charObj.reflowXEnd;
                                    yEnd = charObj.reflowYEnd + pad;
                                } else {
                                    hyphen = false;
                                    xBegin = charObj.xBegin;
                                    yBegin = charObj.yBegin;
                                    xEnd = charObj.xEnd;
                                    yEnd = charObj.yEnd;
                                }
                                if (!hyphen) {
                                    boolean newBaseline = false;
                                    if (!readMode && baseline - charObj.baseline > 37) {
                                        baseline = charObj.baseline;
                                        newBaseline = true;
                                    }
                                    if (rect == null || newBaseline || (readMode && (xBegin < lastCharXBegin || yBegin < lastCharYBegin))) {
                                        rect = new XYRect(xBegin, yBegin, xEnd - xBegin, yEnd - yBegin);
                                        rects.add(rect);
                                        if (readMode) {
                                            baseline = yBegin + (((yEnd - yBegin) * 3) / 4);
                                        }
                                        baselines.add(new Integer(baseline));
                                        wModes.add(new Integer(block.wMode));
                                    } else {
                                        int minY = Math.min(rect.f167y, yBegin);
                                        int maxY = Math.max(rect.f167y + rect.height, yEnd);
                                        rect.f167y = minY;
                                        rect.height = maxY - minY;
                                        rect.width = xEnd - rect.f166x;
                                    }
                                    lastCharXBegin = xBegin;
                                    lastCharYBegin = yBegin;
                                    if (includeText) {
                                        if (wordBreak) {
                                            chars.append(RenderObj.RO_LINECAPSQUARE);
                                        }
                                        chars.append(charObj.unicodeValue);
                                        wordBreak = charObj == wordObj.lastChar;
                                    }
                                }
                            } else if (rects.size() > 0) {
                                done = true;
                            }
                            charObj = charObj.nextChar;
                        }
                    }
                }
            }
        }
        if (rects.size() > 0) {
            return new PageRect(rects, baselines, wModes, chars.toString(), 1);
        }
        return new PageRect();
    }

    public XYRect getRectFromTextAnnotRect(XYRect xyRect) {
        int xDist;
        int yDist;
        if (this.blocks.size() == 0) {
            return null;
        }
        int xLeft = xyRect.f166x;
        int yBottom = xyRect.f167y + xyRect.height;
        int minDist = Integer.MAX_VALUE;
        TextLineObj minTextLine = null;
        Enumeration<BlockObj> en1 = this.blocks.elements();
        while (en1.hasMoreElements()) {
            BlockObj block = en1.nextElement();
            Enumeration<Object> en2 = block.objs.elements();
            while (en2.hasMoreElements()) {
                Object obj = en2.nextElement();
                if (obj instanceof TextLineObj) {
                    TextLineObj textLine = (TextLineObj) obj;
                    if (textLine.xBegin <= xLeft && xLeft <= textLine.xEnd) {
                        xDist = 0;
                    } else {
                        xDist = Math.min(Math.abs(textLine.xBegin - xLeft), Math.abs(textLine.xEnd - xLeft));
                    }
                    if (textLine.yBegin <= yBottom && yBottom <= textLine.yEnd) {
                        yDist = 0;
                    } else {
                        yDist = Math.min(Math.abs(textLine.yBegin - yBottom), Math.abs(textLine.yEnd - yBottom));
                    }
                    if (xDist + yDist < minDist) {
                        minDist = xDist + yDist;
                        minTextLine = textLine;
                    }
                    if (minDist == 0) {
                        break;
                    }
                }
            }
        }
        CharObj minCharObj = null;
        int minDist2 = Integer.MAX_VALUE;
        for (WordObj wordObj = minTextLine.firstWord; wordObj != null; wordObj = wordObj.nextWord) {
            for (CharObj charObj = wordObj.firstChar; charObj != null; charObj = charObj.nextChar) {
                int xDist2 = Math.abs(charObj.xEnd - xLeft);
                int yDist2 = Math.abs(charObj.yBegin - yBottom);
                if (xDist2 + yDist2 < minDist2) {
                    minDist2 = xDist2 + yDist2;
                    minCharObj = charObj;
                }
            }
        }
        int yBegin = minCharObj.reflowYBegin - xyRect.height;
        return new XYRect(minCharObj.reflowXEnd, yBegin, xyRect.width, xyRect.height);
    }

    public void getPageLinks(int pageNum, PDFObserver pdfObserver) {
        makePageLinks(pageNum, pdfObserver);
    }

    public Vector<PageRect> getLinkRects(int pageNum, boolean readMode) {
        return makeLinkRects(pageNum, readMode);
    }

    public XYPoint getReflowPoint(int x, int y) {
        return findReflowPoint(x, y);
    }

    public XYPoint getScrollOffset(ObjRange range, boolean readMode) {
        return findScrollOffset(range, readMode);
    }

    private String getCharValArray() {
        if (this.charValArray == null) {
            this.charValArray = makeCharValArray();
        }
        return this.charValArray;
    }

    private Vector<CharObj> getCharObjArray() {
        if (this.charObjArray == null) {
            this.charObjArray = makeCharObjArray();
        }
        return this.charObjArray;
    }

    public boolean isTextAtPoint(Point pt, boolean readMode) {
        boolean hyphen;
        int xBegin;
        int yBegin;
        int xEnd;
        int yEnd;
        Enumeration<BlockObj> en1 = this.blocks.elements();
        while (en1.hasMoreElements()) {
            BlockObj block = en1.nextElement();
            Enumeration<Object> en2 = block.objs.elements();
            while (en2.hasMoreElements()) {
                Object obj = en2.nextElement();
                if (obj instanceof TextLineObj) {
                    TextLineObj textLine = (TextLineObj) obj;
                    for (WordObj wordObj = textLine.firstWord; wordObj != null; wordObj = wordObj.nextWord) {
                        for (CharObj charObj = wordObj.firstChar; charObj != null; charObj = charObj.nextChar) {
                            if (readMode) {
                                hyphen = (charObj.flags & 64) != 0;
                                xBegin = charObj.reflowXBegin;
                                yBegin = charObj.reflowYBegin;
                                xEnd = charObj.reflowXEnd;
                                yEnd = charObj.reflowYEnd;
                            } else {
                                hyphen = false;
                                xBegin = charObj.xBegin;
                                yBegin = charObj.yBegin;
                                xEnd = charObj.xEnd;
                                yEnd = charObj.yEnd;
                            }
                            if (!hyphen && pt.x >= xBegin && pt.y >= yBegin && pt.x <= xEnd && pt.y <= yEnd) {
                                return true;
                            }
                        }
                    }
                }
            }
        }
        return false;
    }

    public int makeReflowBlocks(int widthA, int heightA, int marginA, int devRes, int userRes, int density, int layout) {
        ReflowWordInfo reflowWordInfo;
        int charWidthTotal;
        int spaceSize;
        int[] transform = new int[6];
        int baseline = 0;
        int marginedWidth = widthA - (marginA * 2);
        int marginedHeight = heightA - (marginA * 2);
        int outCurX = marginA + marginedWidth + 1;
        int outCurY = marginA;
        int outMarginX = marginA;
        int outMarginY = marginA;
        int blockSpacing = devRes / 10;
        this.reflowBlocks = new Vector<>(50, 25);
        BlockObj prevBlock = null;
        boolean bUseGlyphs = true;
        boolean horzLayout = (65536 & layout) == 65536;
        boolean singlePage = (layout & 2) == 2;
        transform[3] = 1;
        transform[0] = 1;
        Enumeration<BlockObj> en1 = this.blocks.elements();
        while (en1.hasMoreElements()) {
            boolean bNewBlock = true;
            BlockObj block = en1.nextElement();
            boolean bHorText = (block.direction <= 45 || block.direction >= 315) && block.wMode == 0;
            boolean bVertText = block.direction == 90 && block.wMode == 1;
            if (block.type == 1 && (bHorText || bVertText)) {
                TextObj oldTextObj = null;
                int fontSize = 0;
                int origFontSize = 0;
                int spaceSize2 = 0;
                FontObj fontObj = null;
                Vector<ReflowWordInfo> reflowInfoTable = new Vector<>(20);
                ReflowWordInfo reflowWordInfo2 = null;
                Enumeration<Object> en2 = block.objs.elements();
                while (en2.hasMoreElements()) {
                    boolean bLineEndsWithHyphen = false;
                    TextLineObj textLine = (TextLineObj) en2.nextElement();
                    WordObj word = textLine.firstWord;
                    while (word != null) {
                        int numCJKChars = 0;
                        boolean bLastWordInLine = word.nextWord == null;
                        if (reflowWordInfo2 == null) {
                            reflowWordInfo2 = new ReflowWordInfo();
                            reflowInfoTable.addElement(reflowWordInfo2);
                            reflowWordInfo2.maxFontSize = fontSize;
                            reflowWordInfo2.spaceSize = 0;
                        }
                        for (CharObj charObj = word.firstChar; charObj != null; charObj = charObj.nextChar) {
                            if (charObj.nextChar == null && charObj.unicodeValue == '-' && bLastWordInLine && ((charObj.prevChar != null || word.prevWord != null) && !this.bPageHasHindiChars)) {
                                charObj.flags |= 64;
                                bLineEndsWithHyphen = true;
                            } else {
                                ReflowCharInfo reflowCharInfo = new ReflowCharInfo();
                                reflowWordInfo2.characters.addElement(reflowCharInfo);
                                reflowCharInfo.character = charObj;
                                if (charObj.unicodeValue >= 12352 && charObj.unicodeValue <= 64106) {
                                    numCJKChars++;
                                }
                                if (oldTextObj == null || charObj.textObj.fontObj != oldTextObj.fontObj) {
                                    TextObj newTextObj = charObj.textObj;
                                    GfxFont newGfxFont = newTextObj.fontObj.gfxFont;
                                    boolean bIsType3 = newGfxFont.getType() == 5;
                                    bUseGlyphs = newGfxFont.charToGlyphTable != null || bIsType3;
                                    origFontSize = Math.max((newTextObj.fontObj.fontSize * devRes) / userRes, 1);
                                    fontSize = Math.min(origFontSize, density / 2);
                                    int reflowTextColor = charObj.textObj.getColor() & ViewCompat.MEASURED_SIZE_MASK;
                                    if (reflowTextColor == 16777215 && (this.bNoBackgrounds || (block.backgroundColor & ViewCompat.MEASURED_SIZE_MASK) == 16777215)) {
                                        reflowTextColor = -16777216;
                                    }
                                    int A = newTextObj.fontObj.baseTransform[0];
                                    int D = newTextObj.fontObj.baseTransform[3];
                                    int yInvert = 1;
                                    if (bIsType3 && D < 0) {
                                        yInvert = -1;
                                        D = -D;
                                    }
                                    if (A <= 0 || D <= 0) {
                                        D = 100;
                                        A = 100;
                                    } else if ((newTextObj.fontObj.baseTransform[1] != 0 || newTextObj.fontObj.baseTransform[2] != 0) && (Math.abs(newTextObj.fontObj.baseTransform[1]) > D || Math.abs(newTextObj.fontObj.baseTransform[2]) > A)) {
                                        D = 100;
                                        A = 100;
                                    }
                                    int hashCode = FontObj.makeHashCode(fontSize, reflowTextColor, true, false, 0, 0.0f, A, 0, 0, yInvert * D, 0, newGfxFont);
                                    fontObj = this.pdfRender.fontObjCacheGet(hashCode);
                                    if (fontObj == null) {
                                        fontObj = new FontObj(fontSize, reflowTextColor, true, false, 0, 0.0f, A, 0, 0, yInvert * D, 0, newGfxFont, hashCode);
                                        this.pdfRender.fontObjCachePut(hashCode, fontObj);
                                    }
                                    spaceSize2 = fontSize / 3;
                                    if (fontSize > reflowWordInfo2.maxFontSize) {
                                        reflowWordInfo2.maxFontSize = fontSize;
                                    }
                                    oldTextObj = newTextObj;
                                }
                                reflowCharInfo.fontObj = fontObj;
                                reflowCharInfo.fontSize = fontSize;
                                if (bHorText || bVertText) {
                                    reflowCharInfo.width = charObj.xEnd - charObj.xBegin;
                                } else if (block.direction >= 135 && block.direction <= 225) {
                                    reflowCharInfo.width = charObj.xEnd - charObj.xBegin;
                                } else {
                                    reflowCharInfo.width = charObj.yEnd - charObj.yBegin;
                                }
                                reflowCharInfo.width = ((reflowCharInfo.width * devRes) * fontSize) / (userRes * origFontSize);
                                reflowWordInfo2.width += reflowCharInfo.width;
                            }
                        }
                        if (bUseGlyphs) {
                            if (word.nextWord != null) {
                                if (bHorText) {
                                    spaceSize = word.nextWord.xBegin - word.xEnd;
                                } else if (bVertText) {
                                    spaceSize = word.nextWord.yBegin - word.yEnd;
                                } else if (block.direction >= 135 && block.direction <= 225) {
                                    spaceSize = word.xBegin - word.nextWord.xEnd;
                                } else if (word.nextWord.yBegin >= word.yEnd) {
                                    spaceSize = word.nextWord.yBegin - word.yEnd;
                                } else {
                                    spaceSize = word.yBegin - word.nextWord.yEnd;
                                }
                            } else if (word.prevWord != null) {
                                if (bHorText) {
                                    spaceSize = word.xBegin - word.prevWord.xEnd;
                                } else if (bVertText) {
                                    spaceSize = word.yBegin - word.prevWord.yEnd;
                                } else if (block.direction >= 135 && block.direction <= 225) {
                                    spaceSize = word.prevWord.xBegin - word.xEnd;
                                } else if (word.yBegin >= word.prevWord.yEnd) {
                                    spaceSize = word.yBegin - word.prevWord.yEnd;
                                } else {
                                    spaceSize = word.prevWord.yBegin - word.yEnd;
                                }
                            } else {
                                spaceSize = fontSize / 2;
                            }
                            spaceSize2 = ((spaceSize * devRes) * fontSize) / (userRes * origFontSize);
                            if (spaceSize2 > fontSize) {
                                spaceSize2 = fontSize;
                            } else if (spaceSize2 < 0) {
                                spaceSize2 = fontSize / 3;
                            }
                        }
                        reflowWordInfo2.spaceSize = spaceSize2;
                        reflowWordInfo2.numCJKChars = numCJKChars;
                        word = word.nextWord;
                        if (word != null || !bLineEndsWithHyphen) {
                            reflowWordInfo2 = null;
                        }
                    }
                }
                TextObj newTextObj2 = null;
                FontObj fontObj2 = null;
                int reflowBackgroundColor = this.bNoBackgrounds ? -1 : block.backgroundColor;
                ReflowBlockObj reflowBlock = new ReflowBlockObj(reflowBackgroundColor, block.type);
                ReflowTextLineObj reflowTextLine = null;
                boolean bUnderlined = false;
                int underlineStart = 0;
                int numWords = reflowInfoTable.size();
                int wordCount = 0;
                ReflowWordInfo savedReflowWordInfo = null;
                while (true) {
                    int wordCount2 = wordCount;
                    if (wordCount2 >= numWords && savedReflowWordInfo == null) {
                        break;
                    }
                    if (savedReflowWordInfo != null) {
                        reflowWordInfo = savedReflowWordInfo;
                        savedReflowWordInfo = null;
                        wordCount = wordCount2;
                    } else {
                        wordCount = wordCount2 + 1;
                        ReflowWordInfo reflowWordInfo3 = reflowInfoTable.elementAt(wordCount2);
                        reflowWordInfo = reflowWordInfo3;
                    }
                    int fontSize2 = reflowWordInfo.maxFontSize;
                    int spaceSize3 = reflowWordInfo.spaceSize;
                    boolean bNewReflowTextLine = false;
                    if (bNewBlock) {
                        bNewReflowTextLine = true;
                    }
                    if ((bNewBlock && reflowWordInfo.width > marginedWidth) || reflowWordInfo.width > marginedWidth - (outCurX - outMarginX)) {
                        bNewReflowTextLine = true;
                        boolean bSplitWord = false;
                        if (reflowWordInfo.width > marginedWidth) {
                            bSplitWord = true;
                        }
                        if (!bNewBlock && reflowWordInfo.numCJKChars > 0 && reflowWordInfo.characters.elementAt(0).width < marginedWidth - (outCurX - outMarginX)) {
                            bSplitWord = true;
                            bNewReflowTextLine = false;
                        }
                        if (bSplitWord) {
                            int totalChars = reflowWordInfo.characters.size();
                            int charCount = 0;
                            int CJKCharCount = 0;
                            int lastCJKCharIndex = -1;
                            if (bNewReflowTextLine) {
                                charWidthTotal = 0;
                            } else {
                                charWidthTotal = outCurX - outMarginX;
                            }
                            while (charCount < totalChars) {
                                ReflowCharInfo reflowCharInfo2 = reflowWordInfo.characters.elementAt(charCount);
                                if (reflowCharInfo2.width + charWidthTotal > marginedWidth && charCount > 0) {
                                    break;
                                }
                                if (reflowCharInfo2.character.unicodeValue >= 12352) {
                                    CJKCharCount++;
                                    lastCJKCharIndex = charCount;
                                }
                                charWidthTotal += reflowCharInfo2.width;
                                charCount++;
                            }
                            if (lastCJKCharIndex < charCount - 1 && charCount < totalChars && lastCJKCharIndex > 0) {
                                charCount = lastCJKCharIndex + 1;
                                if (reflowWordInfo.characters.elementAt(lastCJKCharIndex + 1).character.unicodeValue == '.') {
                                    charCount++;
                                }
                            }
                            savedReflowWordInfo = new ReflowWordInfo();
                            savedReflowWordInfo.characters = new Vector<>(totalChars - charCount);
                            savedReflowWordInfo.maxFontSize = reflowWordInfo.maxFontSize;
                            savedReflowWordInfo.spaceSize = reflowWordInfo.spaceSize;
                            savedReflowWordInfo.width = 0;
                            savedReflowWordInfo.numCJKChars = reflowWordInfo.numCJKChars - CJKCharCount;
                            for (int temp = charCount; temp < totalChars; temp++) {
                                ReflowCharInfo reflowCharInfo3 = reflowWordInfo.characters.elementAt(temp);
                                savedReflowWordInfo.characters.addElement(reflowCharInfo3);
                                savedReflowWordInfo.width += reflowCharInfo3.width;
                            }
                            reflowWordInfo.characters.setSize(charCount);
                        }
                    }
                    if (bNewReflowTextLine) {
                        if (newTextObj2 != null) {
                            newTextObj2.finish(outCurX, outCurY);
                            if (reflowTextLine == null) {
                                reflowTextLine = new ReflowTextLineObj();
                            }
                            reflowTextLine.AddTextObj(newTextObj2);
                            if (bUnderlined) {
                                reflowTextLine.AddUnderline(underlineStart, outCurX, baseline);
                                underlineStart = outMarginX;
                            }
                            reflowBlock.AddReflowTextLine(reflowTextLine);
                            reflowTextLine = null;
                            newTextObj2 = null;
                        }
                        if (bNewBlock) {
                            if (outCurY != outMarginY) {
                                outCurY += blockSpacing;
                            }
                            bNewBlock = false;
                        }
                        int lineSpacing = (fontSize2 * 135) / 100;
                        outCurY += lineSpacing;
                        if (outCurY > marginedHeight + outMarginY) {
                            if (horzLayout) {
                                outMarginX += widthA;
                                outCurY = outMarginY + lineSpacing;
                            } else if (singlePage) {
                                outMarginY += heightA;
                                outCurY = outMarginY + lineSpacing;
                            }
                        }
                        baseline = outCurY - (fontSize2 / 4);
                        outCurX = outMarginX;
                    }
                    int numChars = reflowWordInfo.characters.size();
                    for (int j = 0; j < numChars; j++) {
                        ReflowCharInfo reflowCharInfo4 = reflowWordInfo.characters.elementAt(j);
                        CharObj charObj2 = reflowCharInfo4.character;
                        if (newTextObj2 == null || reflowCharInfo4.fontObj != fontObj2) {
                            if (newTextObj2 != null) {
                                newTextObj2.finish(outCurX, outCurY);
                                if (reflowTextLine == null) {
                                    reflowTextLine = new ReflowTextLineObj();
                                }
                                reflowTextLine.AddTextObj(newTextObj2);
                            }
                            fontObj2 = reflowCharInfo4.fontObj;
                            XYRect bbox = new XYRect(outCurX, outCurY - (fontSize2 + 2), fontSize2, fontSize2 + 4);
                            newTextObj2 = new TextObj(bbox, fontObj2);
                        }
                        if (!bUnderlined && (charObj2.flags & 1) != 0) {
                            underlineStart = outCurX;
                            bUnderlined = true;
                        }
                        charObj2.reflowYBegin = baseline - ((fontSize2 * 3) / 4);
                        charObj2.reflowYEnd = (fontSize2 / 4) + baseline;
                        boolean bOutput = false;
                        if (charObj2.unicodeValue >= 180) {
                            boolean bDiacritic = false;
                            if (charObj2.unicodeValue == 180) {
                                bDiacritic = true;
                            } else if (charObj2.unicodeValue >= 688 && charObj2.unicodeValue <= 866) {
                                bDiacritic = true;
                            } else if (charObj2.unicodeValue >= 2305 && charObj2.unicodeValue <= 2403) {
                                if ((charObj2.unicodeValue >= 2305 && charObj2.unicodeValue <= 2307) || charObj2.unicodeValue == 2364) {
                                    bDiacritic = true;
                                } else if ((charObj2.unicodeValue >= 2369 && charObj2.unicodeValue <= 2376) || charObj2.unicodeValue == 2381) {
                                    bDiacritic = true;
                                } else if (charObj2.unicodeValue >= 2385 && charObj2.unicodeValue <= 2388) {
                                    bDiacritic = true;
                                } else if (charObj2.unicodeValue >= 2402 && charObj2.unicodeValue <= 2403) {
                                    bDiacritic = true;
                                }
                            }
                            if (bDiacritic) {
                                if (j < numChars - 1) {
                                    ReflowCharInfo reflowCharInfo5 = reflowWordInfo.characters.elementAt(j + 1);
                                    CharObj charObj3 = reflowCharInfo5.character;
                                    if (charObj3.xBegin < charObj2.xBegin) {
                                        int outX = (charObj2.xBegin + outCurX) - charObj3.xBegin;
                                        charObj2.reflowXBegin = outX;
                                        charObj2.reflowXEnd = reflowCharInfo4.width + outX;
                                        newTextObj2.addChar(charObj2.unicodeValue, charObj2.glyphValue, outX, baseline);
                                        bOutput = true;
                                    }
                                }
                                if (((!bOutput) & this.bPageHasHindiChars) && j > 0) {
                                    ReflowCharInfo reflowCharInfo6 = reflowWordInfo.characters.elementAt(j - 1);
                                    CharObj charObj4 = reflowCharInfo6.character;
                                    if (charObj4.xEnd > charObj2.xBegin) {
                                        int outX2 = (charObj2.xBegin + outCurX) - charObj4.xEnd;
                                        charObj2.reflowXBegin = outX2;
                                        charObj2.reflowXEnd = reflowCharInfo4.width + outX2;
                                        newTextObj2.addChar(charObj2.unicodeValue, charObj2.glyphValue, outX2, baseline);
                                        bOutput = true;
                                    }
                                }
                            }
                        }
                        if (!bOutput) {
                            charObj2.reflowXBegin = outCurX;
                            charObj2.reflowXEnd = reflowCharInfo4.width + outCurX;
                            newTextObj2.addChar(charObj2.unicodeValue, charObj2.glyphValue, outCurX, baseline);
                            outCurX += reflowCharInfo4.width;
                        }
                        if ((charObj2.flags & 32) != 0) {
                            if (reflowTextLine == null) {
                                reflowTextLine = new ReflowTextLineObj();
                            }
                            reflowTextLine.AddUnderline(underlineStart, outCurX, baseline);
                            bUnderlined = false;
                        }
                    }
                    outCurX += spaceSize3;
                }
                if (newTextObj2 != null) {
                    newTextObj2.finish(outCurX, outCurY);
                    if (reflowTextLine == null) {
                        reflowTextLine = new ReflowTextLineObj();
                    }
                    reflowTextLine.AddTextObj(newTextObj2);
                    reflowBlock.AddReflowTextLine(reflowTextLine);
                }
                block.reflowXBegin = reflowBlock.xBegin;
                block.reflowYBegin = reflowBlock.yBegin;
                block.reflowXEnd = reflowBlock.xEnd;
                block.reflowYEnd = reflowBlock.yEnd;
                this.reflowBlocks.addElement(reflowBlock);
                outCurX = outMarginX;
            } else if ((block.type == 2 && !this.bNoGraphics) || block.type == 3) {
                if (prevBlock != null && prevBlock.type == 2 && prevBlock.xBegin == block.xBegin && prevBlock.xEnd == block.xEnd && block.yBegin <= prevBlock.yEnd && block.yBegin >= prevBlock.yEnd - 1) {
                    bNewBlock = false;
                }
                int oldBlockWidth = block.xEnd - block.xBegin;
                int oldBlockHeight = block.yEnd - block.yBegin;
                int newBlockWidth = oldBlockWidth;
                int newBlockHeight = oldBlockHeight;
                if (oldBlockWidth > marginedWidth || oldBlockHeight > marginedHeight) {
                    if (oldBlockWidth / marginedWidth > oldBlockHeight / marginedHeight) {
                        newBlockWidth = marginedWidth;
                        newBlockHeight = (oldBlockHeight * marginedWidth) / oldBlockWidth;
                    } else {
                        newBlockWidth = (oldBlockWidth * marginedHeight) / oldBlockHeight;
                        newBlockHeight = marginedHeight;
                    }
                }
                if (bNewBlock && outCurY != outMarginY) {
                    outCurY += blockSpacing;
                }
                if (outCurY + newBlockHeight > marginedHeight + outMarginY) {
                    if (horzLayout) {
                        outMarginX += widthA;
                        outCurY = outMarginY;
                    } else if (singlePage) {
                        outMarginY += heightA;
                        outCurY = outMarginY;
                    }
                }
                ReflowBlockObj reflowBlock2 = new ReflowBlockObj(block.backgroundColor, block.type);
                int xOffset = (marginedWidth - newBlockWidth) / 2;
                reflowBlock2.xBegin = outMarginX;
                reflowBlock2.yBegin = outCurY;
                reflowBlock2.xEnd = outMarginX + marginedWidth;
                reflowBlock2.yEnd = reflowBlock2.yBegin + newBlockHeight;
                reflowBlock2.scaleNumerator = newBlockWidth;
                reflowBlock2.scaleDenominator = oldBlockWidth;
                reflowBlock2.translateX = (-((block.xBegin * newBlockWidth) / oldBlockWidth)) + reflowBlock2.xBegin + xOffset;
                reflowBlock2.translateY = (-((block.yBegin * newBlockWidth) / oldBlockWidth)) + reflowBlock2.yBegin;
                block.reflowXBegin = reflowBlock2.xBegin;
                block.reflowYBegin = reflowBlock2.yBegin;
                block.reflowXEnd = reflowBlock2.xEnd;
                block.reflowYEnd = reflowBlock2.yEnd;
                this.reflowBlocks.addElement(reflowBlock2);
                Enumeration<Object> en3 = block.objs.elements();
                while (en3.hasMoreElements()) {
                    Object obj = en3.nextElement();
                    if (obj instanceof TextLineObj) {
                        reflowBlock2.AddTextLine((TextLineObj) obj);
                    } else if (obj instanceof PathColl) {
                        reflowBlock2.AddPathColl((PathColl) obj);
                    } else if (obj instanceof ImageColl) {
                        reflowBlock2.AddImageColl((ImageColl) obj);
                    }
                }
                outCurY += newBlockHeight;
            }
            prevBlock = block;
        }
        if (horzLayout) {
            return outMarginX + marginedWidth + marginA;
        }
        return outCurY + marginA;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r17v3 */
    /* JADX WARN: Type inference failed for: r17v7 */
    public void makeReflowAnnotationBlocks(int i, int i2, int i3) {
        XYRect rectFromTextAnnotRect;
        this.reflowAnnotBlocks = new Vector<>();
        Vector<PdfAnnot> annotObjs = this.pdfRender.getAnnotList().getAnnotObjs(i, true);
        if (annotObjs.size() > 0) {
            try {
                this.pdfRender.getPageRotation(i);
            } catch (Exception e) {
            }
            Enumeration<PdfAnnot> enumerationElements = annotObjs.elements();
            while (enumerationElements.hasMoreElements()) {
                PdfAnnot pdfAnnotNextElement = enumerationElements.nextElement();
                if (pdfAnnotNextElement.getType() == 2) {
                    PathColl pathColl = 0;
                    int iMin = Integer.MAX_VALUE;
                    int iMax = ExploreByTouchHelper.INVALID_ID;
                    int iMin2 = Integer.MAX_VALUE;
                    int iMax2 = ExploreByTouchHelper.INVALID_ID;
                    Vector<XYRect> vector = getPageRectFromTextRects(pdfAnnotNextElement.getDevRects(), false, true).rects;
                    int size = vector.size();
                    int i4 = 0;
                    while (i4 < size) {
                        XYRect xYRectElementAt = vector.elementAt(i4);
                        Vector<RenderObj> vectorCreateRenderObjs = pdfAnnotNextElement.createRenderObjs(xYRectElementAt, i4, true);
                        if (pathColl == 0) {
                            pathColl = new PathColl((Vector<PathObj>) vectorCreateRenderObjs, false, false, 0);
                        } else {
                            pathColl.append(vectorCreateRenderObjs);
                        }
                        iMin = Math.min(iMin, xYRectElementAt.f166x);
                        iMax = Math.max(iMax, xYRectElementAt.f166x + xYRectElementAt.width);
                        iMin2 = Math.min(iMin2, xYRectElementAt.f167y);
                        iMax2 = Math.max(iMax2, xYRectElementAt.f167y + xYRectElementAt.height);
                        i4++;
                        pathColl = pathColl;
                    }
                    pdfAnnotNextElement.setReflowRects(vector);
                    ReflowBlockObj reflowBlockObj = new ReflowBlockObj(-1, 4);
                    reflowBlockObj.AddPathColl(pathColl);
                    reflowBlockObj.xBegin = iMin;
                    reflowBlockObj.yBegin = iMin2;
                    reflowBlockObj.xEnd = iMax;
                    reflowBlockObj.yEnd = iMax2;
                    reflowBlockObj.scaleNumerator = 1;
                    reflowBlockObj.scaleDenominator = 1;
                    reflowBlockObj.translateX = 0;
                    reflowBlockObj.translateY = 0;
                    this.reflowAnnotBlocks.addElement(reflowBlockObj);
                } else if (pdfAnnotNextElement.getType() == 4 || pdfAnnotNextElement.getType() == 3) {
                    PathColl pathColl2 = 0;
                    int iMin3 = Integer.MAX_VALUE;
                    int iMax3 = ExploreByTouchHelper.INVALID_ID;
                    int iMin4 = Integer.MAX_VALUE;
                    int iMax4 = ExploreByTouchHelper.INVALID_ID;
                    Vector<XYRect> vector2 = getPageRectFromTextRects(pdfAnnotNextElement.getDevRects(), false, true).rects;
                    int size2 = vector2.size();
                    int i5 = 0;
                    while (i5 < size2) {
                        XYRect xYRectElementAt2 = vector2.elementAt(i5);
                        Vector<RenderObj> vectorCreateRenderObjs2 = pdfAnnotNextElement.createRenderObjs(xYRectElementAt2, i5, true);
                        if (pathColl2 == 0) {
                            pathColl2 = new PathColl((Vector<PathObj>) vectorCreateRenderObjs2, false, false, 0);
                        } else {
                            pathColl2.append(vectorCreateRenderObjs2);
                        }
                        iMin3 = Math.min(iMin3, xYRectElementAt2.f166x);
                        iMax3 = Math.max(iMax3, xYRectElementAt2.f166x + xYRectElementAt2.width);
                        iMin4 = Math.min(iMin4, xYRectElementAt2.f167y);
                        iMax4 = Math.max(iMax4, xYRectElementAt2.f167y + xYRectElementAt2.height);
                        i5++;
                        pathColl2 = pathColl2;
                    }
                    pdfAnnotNextElement.setReflowRects(vector2);
                    ReflowBlockObj reflowBlockObj2 = new ReflowBlockObj(-1, 4);
                    reflowBlockObj2.AddPathColl(pathColl2);
                    reflowBlockObj2.xBegin = iMin3;
                    reflowBlockObj2.yBegin = iMin4;
                    reflowBlockObj2.xEnd = iMax3;
                    reflowBlockObj2.yEnd = iMax4;
                    reflowBlockObj2.scaleNumerator = 1;
                    reflowBlockObj2.scaleDenominator = 1;
                    reflowBlockObj2.translateX = 0;
                    reflowBlockObj2.translateY = 0;
                    this.reflowAnnotBlocks.addElement(reflowBlockObj2);
                }
            }
            Enumeration<PdfAnnot> enumerationElements2 = annotObjs.elements();
            while (enumerationElements2.hasMoreElements()) {
                PdfAnnot pdfAnnotNextElement2 = enumerationElements2.nextElement();
                if (pdfAnnotNextElement2.getType() == 1 && (rectFromTextAnnotRect = getRectFromTextAnnotRect(pdfAnnotNextElement2.getDevRects().elementAt(0))) != null) {
                    PathColl pathColl3 = new PathColl((Vector<PathObj>) pdfAnnotNextElement2.createRenderObjs(rectFromTextAnnotRect, 0, true), false, false, 0);
                    Vector<XYRect> vector3 = new Vector<>();
                    vector3.addElement(rectFromTextAnnotRect);
                    pdfAnnotNextElement2.setReflowRects(vector3);
                    ReflowBlockObj reflowBlockObj3 = new ReflowBlockObj(-1, 4);
                    reflowBlockObj3.AddPathColl(pathColl3);
                    reflowBlockObj3.xBegin = rectFromTextAnnotRect.f166x;
                    reflowBlockObj3.yBegin = rectFromTextAnnotRect.f167y;
                    reflowBlockObj3.xEnd = rectFromTextAnnotRect.f166x + rectFromTextAnnotRect.width;
                    reflowBlockObj3.yEnd = rectFromTextAnnotRect.f167y + rectFromTextAnnotRect.height;
                    reflowBlockObj3.scaleNumerator = i2;
                    reflowBlockObj3.scaleDenominator = i3;
                    int i6 = (reflowBlockObj3.xBegin * i2) / i3;
                    int i7 = (reflowBlockObj3.yEnd * i2) / i3;
                    int i8 = (((reflowBlockObj3.yEnd - reflowBlockObj3.yBegin) * i2) / i3) + 2;
                    reflowBlockObj3.translateX = reflowBlockObj3.xBegin - i6;
                    reflowBlockObj3.translateY = Math.max(reflowBlockObj3.yEnd, i8) - i7;
                    this.reflowAnnotBlocks.addElement(reflowBlockObj3);
                }
            }
        }
    }

    private void findBlockBackgrounds() {
        Enumeration<BlockObj> en1 = this.blocks.elements();
        while (en1.hasMoreElements()) {
            BlockObj block = en1.nextElement();
            int blockMiddleX = (block.xBegin + block.xEnd) / 2;
            int blockMiddleY = (block.yBegin + block.yEnd) / 2;
            int minBackgroundSize = (block.xEnd - block.xBegin) * MEDSPACEPAD;
            PathColl backgroundPathColl = null;
            Enumeration<PathColl> en2 = this.pathColls.elements();
            while (en2.hasMoreElements()) {
                PathColl pathColl = en2.nextElement();
                if (pathColl.bFilled && pathColl.xBegin <= blockMiddleX && pathColl.xEnd >= blockMiddleX && pathColl.yBegin <= blockMiddleY && pathColl.yEnd >= blockMiddleY && pathColl.area > minBackgroundSize && (backgroundPathColl == null || pathColl.layer > backgroundPathColl.layer)) {
                    backgroundPathColl = pathColl;
                }
            }
            ImageColl backgroundImageColl = null;
            Enumeration<ImageColl> en3 = this.imageColls.elements();
            while (en3.hasMoreElements()) {
                ImageColl imageColl = en3.nextElement();
                if (imageColl.xBegin <= blockMiddleX && imageColl.xEnd >= blockMiddleX && imageColl.yBegin <= blockMiddleY && imageColl.yEnd >= blockMiddleY && imageColl.area > minBackgroundSize && (backgroundImageColl == null || imageColl.layer > backgroundImageColl.layer)) {
                    backgroundImageColl = imageColl;
                }
            }
            if (backgroundPathColl != null) {
                block.backgroundColor = backgroundPathColl.pathObjs.elementAt(0).color;
            }
            if (backgroundImageColl != null || backgroundPathColl != null) {
                if (block.type == 1) {
                    TextLineObj textLine = (TextLineObj) block.objs.elementAt(0);
                    int textColor = textLine.firstWord.firstChar.textObj.color;
                    if (textColor == block.backgroundColor) {
                        if (textColor == -1) {
                            block.backgroundColor = -16777216;
                        } else {
                            block.backgroundColor = -1;
                        }
                    }
                }
            }
        }
    }

    private void findUnderlines() {
        Enumeration<PathColl> en1 = this.pathColls.elements();
        while (en1.hasMoreElements()) {
            PathColl pathColl = en1.nextElement();
            if (pathColl.bHorLine) {
                int xPathBegin = pathColl.xBegin + 6;
                int xPathEnd = pathColl.xEnd - 6;
                Enumeration<BlockObj> en2 = this.blocks.elements();
                while (en2.hasMoreElements()) {
                    BlockObj block = en2.nextElement();
                    if (block.type == 1 && xPathBegin >= block.xBegin && xPathEnd <= block.xEnd && pathColl.yBegin >= block.yBegin && pathColl.yEnd <= block.yEnd) {
                        Enumeration<Object> en3 = block.objs.elements();
                        while (en3.hasMoreElements()) {
                            TextLineObj textLine = (TextLineObj) en3.nextElement();
                            if (xPathBegin >= textLine.xBegin && xPathEnd <= textLine.xEnd && pathColl.yBegin >= textLine.baseline - 6 && pathColl.yEnd <= textLine.yEnd + 6) {
                                textLine.AddUnderline(pathColl);
                            }
                        }
                        break;
                    }
                }
            }
        }
    }

    private void findGraphics() {
        Enumeration<ImageColl> en1 = this.imageColls.elements();
        while (en1.hasMoreElements()) {
            ImageColl imageColl = en1.nextElement();
            if (imageColl.width > 150 && imageColl.height > 150) {
                boolean bAdd = true;
                if (this.bHasHiddenText) {
                    Enumeration<BlockObj> en2 = this.blocks.elements();
                    while (en2.hasMoreElements() && bAdd) {
                        BlockObj block = en2.nextElement();
                        if (block.type == 1 && imageColl.xEnd > block.xBegin && imageColl.xBegin < block.xEnd && imageColl.yEnd > block.yBegin && imageColl.yBegin < block.yEnd) {
                            Enumeration<Object> en3 = block.objs.elements();
                            while (en3.hasMoreElements()) {
                                TextLineObj textLine = (TextLineObj) en3.nextElement();
                                if ((textLine.firstWord.firstChar.textObj.fontObj.style & 48) == 0) {
                                    bAdd = false;
                                    break;
                                }
                            }
                        }
                    }
                }
                if (bAdd) {
                    BlockObj block2 = new BlockObj(imageColl.xBegin, imageColl.yBegin, imageColl.xEnd, imageColl.yEnd, imageColl.layer, -1, 2, 0, 0);
                    addBlock(block2);
                    block2.AddObj(imageColl);
                }
            }
        }
    }

    private void sortBlocks(PDFObserver pdfObserver) {
        int numberBlocks = this.blocks.size();
        if (numberBlocks <= 100) {
            int numberVertBlocks = 0;
            for (int i = 1; i < numberBlocks; i++) {
                if (this.blocks.elementAt(i).wMode == 1) {
                    numberVertBlocks++;
                }
            }
            boolean vertTextPage = numberVertBlocks > numberBlocks / 2;
            boolean bDone = vertTextPage;
            for (int loopCount = 0; !bDone && loopCount < 50; loopCount++) {
                bDone = true;
                for (int i2 = 0; i2 < numberBlocks - 1; i2++) {
                    BlockObj block1 = this.blocks.elementAt(i2);
                    BlockObj block2 = this.blocks.elementAt(i2 + 1);
                    if (block2.layer < block1.layer) {
                        this.blocks.setElementAt(block2, i2);
                        this.blocks.setElementAt(block1, i2 + 1);
                        bDone = false;
                    }
                }
                if (pdfObserver != null && pdfObserver.pdfCancelled()) {
                    return;
                }
            }
            int numCols = ((this.pageWidth + MEDSPACEPAD) - 1) / MEDSPACEPAD;
            int[] histogram = new int[numCols];
            for (int i3 = 0; i3 < numberBlocks; i3++) {
                BlockObj block3 = this.blocks.elementAt(i3);
                int numTextLines = 0;
                if (block3.type == 1) {
                    Enumeration<Object> en3 = block3.objs.elements();
                    while (en3.hasMoreElements()) {
                        if (en3.nextElement() instanceof TextLineObj) {
                            numTextLines++;
                        }
                    }
                }
                if (numTextLines > 0) {
                    int start = Math.max(block3.xBegin - 150, 0) / MEDSPACEPAD;
                    int end = block3.xBegin / MEDSPACEPAD;
                    for (int j = start; j < end; j++) {
                        histogram[j] = histogram[j] + numTextLines;
                    }
                    int start2 = Math.max(block3.xEnd / MEDSPACEPAD, 0);
                    int end2 = Math.min(block3.xEnd + 150, this.pageWidth) / MEDSPACEPAD;
                    for (int j2 = start2; j2 < end2; j2++) {
                        histogram[j2] = histogram[j2] + numTextLines;
                    }
                }
            }
            int max = 10;
            int maxLoc1 = 0;
            for (int j3 = 0; j3 < numCols; j3++) {
                if (histogram[j3] > max) {
                    max = histogram[j3];
                    maxLoc1 = j3;
                }
            }
            int start3 = Math.max(maxLoc1 - 15, 0);
            int end3 = Math.min(maxLoc1 + 15, numCols - 1);
            for (int j4 = start3; j4 <= end3; j4++) {
                histogram[j4] = 0;
            }
            int maxLoc2 = maxLoc1 * MEDSPACEPAD;
            int max2 = 10;
            int maxLoc3 = 0;
            for (int j5 = 0; j5 < numCols; j5++) {
                if (histogram[j5] > max2) {
                    max2 = histogram[j5];
                    maxLoc3 = j5;
                }
            }
            int maxLoc4 = maxLoc3 * MEDSPACEPAD;
            boolean bDone2 = vertTextPage;
            for (int loopCount2 = 0; !bDone2 && loopCount2 < 50; loopCount2++) {
                for (int i4 = 1; i4 < numberBlocks; i4++) {
                    BlockObj block4 = this.blocks.elementAt(i4);
                    for (int j6 = 0; j6 < i4; j6++) {
                        BlockObj block5 = this.blocks.elementAt(j6);
                        if ((block4.xEnd - MEDSPACEPAD <= maxLoc2 && block5.xBegin >= maxLoc2) || (block4.xEnd - MEDSPACEPAD <= maxLoc4 && block5.xBegin >= maxLoc4)) {
                            this.blocks.removeElementAt(i4);
                            this.blocks.insertElementAt(block4, j6);
                            bDone2 = false;
                            break;
                        }
                    }
                }
                if (pdfObserver != null && pdfObserver.pdfCancelled()) {
                    return;
                }
            }
            boolean bDone3 = vertTextPage;
            for (int loopCount3 = 0; !bDone3 && loopCount3 < 50; loopCount3++) {
                for (int i5 = 1; i5 < numberBlocks; i5++) {
                    BlockObj block6 = this.blocks.elementAt(i5);
                    for (int j7 = 0; j7 < i5; j7++) {
                        BlockObj block7 = this.blocks.elementAt(j7);
                        if (block6.yBegin < block7.yBegin && block6.xBegin < block7.xEnd && block6.xEnd > block7.xBegin) {
                            this.blocks.removeElementAt(i5);
                            this.blocks.insertElementAt(block6, j7);
                            bDone3 = false;
                            break;
                        }
                    }
                }
                if (pdfObserver != null && pdfObserver.pdfCancelled()) {
                    return;
                }
            }
        }
    }

    private void findTables() {
        Enumeration<PathColl> en1 = this.pathColls.elements();
        while (en1.hasMoreElements()) {
            PathColl pathColl = en1.nextElement();
            if (pathColl.bVertLine && !pathColl.bInBlock) {
                int xMin = pathColl.xBegin;
                int yMin = pathColl.yBegin;
                int xMax = pathColl.xEnd;
                int yMax = pathColl.yEnd;
                int numVertLines = 1;
                int numHorLines = 0;
                boolean bDone = false;
                while (!bDone) {
                    bDone = true;
                    numVertLines = 1;
                    numHorLines = 0;
                    Enumeration<PathColl> en2 = this.pathColls.elements();
                    while (en2.hasMoreElements()) {
                        PathColl pathColl2 = en2.nextElement();
                        if (!pathColl2.bInBlock && (pathColl2.bHorLine || pathColl2.bVertLine)) {
                            if (pathColl2 != pathColl && pathColl2.xBegin <= xMax + 10 && pathColl2.yBegin <= yMax + 10 && pathColl2.xEnd >= xMin - 10 && pathColl2.yEnd >= yMin - 10) {
                                if (pathColl2.xBegin < xMin) {
                                    xMin = pathColl2.xBegin;
                                    bDone = false;
                                }
                                if (pathColl2.yBegin < yMin) {
                                    yMin = pathColl2.yBegin;
                                    bDone = false;
                                }
                                if (pathColl2.xEnd > xMax) {
                                    xMax = pathColl2.xEnd;
                                    bDone = false;
                                }
                                if (pathColl2.yEnd > yMax) {
                                    yMax = pathColl2.yEnd;
                                    bDone = false;
                                }
                                if (pathColl2.bHorLine) {
                                    numHorLines++;
                                } else {
                                    numVertLines++;
                                }
                            }
                        }
                    }
                }
                if (numHorLines >= 2 && numVertLines >= 2 && numHorLines + numVertLines > 5 && xMax - xMin > 175 && yMax - yMin > 100) {
                    BlockObj block = new BlockObj(xMin, yMin, xMax, yMax, pathColl.layer, -1, 3, 0, 0);
                    addBlock(block);
                    Enumeration<PathColl> en3 = this.pathColls.elements();
                    while (en3.hasMoreElements()) {
                        PathColl pathColl3 = en3.nextElement();
                        if (pathColl3.xBegin >= xMin && pathColl3.yBegin >= yMin && pathColl3.xEnd <= xMax && pathColl3.yEnd <= yMax && !pathColl3.bInBlock) {
                            block.AddObj(pathColl3);
                            pathColl3.bInBlock = true;
                        }
                    }
                    for (TextLineObj textLine1 = this.firstTextLine; textLine1 != null; textLine1 = textLine1.nextTextLine) {
                        if (textLine1.xBegin >= xMin - 10 && textLine1.baseline >= yMin && textLine1.xEnd <= xMax + 10 && textLine1.baseline <= yMax + 10 && !textLine1.bInBlock) {
                            if (textLine1.aboveTextLine != null) {
                                textLine1.aboveTextLine.belowTextLine = null;
                                textLine1.aboveTextLine = null;
                            }
                            if (textLine1.belowTextLine != null) {
                                textLine1.belowTextLine.aboveTextLine = null;
                                textLine1.belowTextLine = null;
                            }
                            block.AddObj(textLine1);
                            textLine1.bInBlock = true;
                        }
                    }
                }
            }
        }
        // OCR-only fallback for scanned tables whose borders are pixels, not
        // PDF PathObj operators. This branch infers rows/columns from TextLineObj
        // coordinates and deliberately does not inspect ImageObj or PathColl.
        findOcrTables();
    }

    private void findOcrTables() {
        TableScanGrid grid=OcrTableDetector.detect(this.firstTextLine,this.pageWidth,this.pageHeight);
        if(grid==null || grid.xs.length<3 || grid.ys.length<4)return;
        int x0=grid.xs[0],x1=grid.xs[grid.xs.length-1];
        int y0=grid.ys[0],y1=grid.ys[grid.ys.length-1];
        if(x1<=x0 || y1<=y0)return;
        for(int i=0;i<this.blocks.size();i++){
            BlockObj existing=this.blocks.elementAt(i);
            if(existing.type==3 && existing.xBegin<=x0+10 && existing.xEnd>=x1-10 &&
                    existing.yBegin<=y0+10 && existing.yEnd>=y1-10)return;
        }
        BlockObj table=new BlockObj(x0,y0,x1,y1,grid.layer,-1,3,0,0);
        int assigned=0,populated=0;
        for(int row=0;row<grid.ys.length-1;row++){
            for(int col=0;col<grid.xs.length-1;col++){
                Vector<TextLineObj> cell=new Vector<TextLineObj>();
                for(TextLineObj line=this.firstTextLine;line!=null;line=line.nextTextLine){
                    if(line.bInBlock)continue;
                    int cx=(line.xBegin+line.xEnd)/2;
                    if(line.baseline>=grid.ys[row]-6 && line.baseline<=grid.ys[row+1]+6 &&
                            cx>=grid.xs[col]-6 && cx<=grid.xs[col+1]+6)cell.addElement(line);
                }
                for(int i=1;i<cell.size();i++){
                    TextLineObj value=cell.elementAt(i);int j=i-1;
                    while(j>=0 && cell.elementAt(j).baseline>value.baseline){cell.setElementAt(cell.elementAt(j),j+1);j--;}
                    cell.setElementAt(value,j+1);
                }
                if(cell.size()>0)populated++;
                for(int i=0;i<cell.size();i++){
                    TextLineObj line=cell.elementAt(i);
                    if(line.bInBlock)continue;
                    if(line.aboveTextLine!=null){line.aboveTextLine.belowTextLine=null;line.aboveTextLine=null;}
                    if(line.belowTextLine!=null){line.belowTextLine.aboveTextLine=null;line.belowTextLine=null;}
                    table.AddObj(line);line.bInBlock=true;assigned++;
                }
            }
        }
        // Conservative acceptance: require multiple cells and enough OCR lines;
        // otherwise restore paragraph handling for every candidate line.
        if(assigned>=6 && populated>=6)addBlock(table);
        else for(int i=0;i<table.objs.size();i++)((TextLineObj)table.objs.elementAt(i)).bInBlock=false;
    }

    public Vector<PageRect> makeSearchRects(String searchStr, boolean caseSensitive, boolean wordOnly, boolean readMode) {
        Vector<PageRect> searchResults = new Vector<>();
        Pattern p = Pattern.compile(searchStr, 18);
        Matcher m = p.matcher(getCharValArray());
        while (m.find()) {
            Vector<XYRect> spanRects = calcSpanRects(getCharObjArray(), m.start(), m.end(), readMode);
            PageRect pageRect = new PageRect(spanRects, 2);
            searchResults.add(pageRect);
        }
        return searchResults;
    }

    public static void setLinksEnabled(boolean linksEnabledA) {
        bLinksEnabled = linksEnabledA;
    }

    public void makePageLinks(int pageNum, PDFObserver pdfObserver) {
        URLSpan[] primarys;
        int count;
        if (bLinksEnabled && !pdfObserver.pdfCancelled()) {
            this.pageLinks = new Vector<>();
            addPageLinksFromPDF(pageNum, pdfObserver);
            if (!pdfObserver.pdfCancelled()) {
                String charValueArray = getCharValArray();
                Spannable linkifySpans = Spannable.Factory.getInstance().newSpannable(charValueArray);
                Linkify.addLinks(linkifySpans, 7);
                if (!pdfObserver.pdfCancelled() && (count = (primarys = (URLSpan[]) linkifySpans.getSpans(0, linkifySpans.length(), URLSpan.class)).length) > 0) {
                    Vector<PageRect> linkifyLinks = new Vector<>();
                    for (int i = 0; i < count; i++) {
                        int start = linkifySpans.getSpanStart(primarys[i]);
                        int end = linkifySpans.getSpanEnd(primarys[i]);
                        Vector<XYRect> rects = calcSpanRects(getCharObjArray(), start, end, false);
                        if (rects != null && (!primarys[i].getURL().startsWith("tel") || validPhoneNumber(rects, start, end))) {
                            PageRect newPageRect = new PageRect(rects, primarys[i].getURL(), 4, start, end);
                            linkifyLinks.add(newPageRect);
                        }
                    }
                    filterLinks(this.pageLinks, linkifyLinks);
                    this.pageLinks.addAll(linkifyLinks);
                }
            }
        }
    }

    /* JADX WARN: Not initialized variable reg: 16, insn: 0x0050: MOVE (r15 I:??[OBJECT, ARRAY]) = (r16 I:??[OBJECT, ARRAY] A[D('linkResults' java.util.Vector<com.cerience.reader.blocker.PageRect>)]), block:B:18:0x0050 */
    public Vector<PageRect> makeLinkRects(int pageNum, boolean readMode) {
        Vector<PageRect> linkResults;
        Vector<PageRect> linkResults2 = null;
        if (this.pageLinks != null) {
            try {
                try {
                    if (!readMode) {
                        Vector<PageRect> linkResults3 = new Vector<>();
                        Enumeration<PageRect> en = this.pageLinks.elements();
                        while (en.hasMoreElements()) {
                            PageRect pageRect = en.nextElement();
                            if (pageRect.type == 4) {
                                PageRect newPageRect = new PageRect(pageRect.rects, pageRect.str, 4, 0, -1);
                                linkResults3.add(newPageRect);
                            } else if (pageRect.type == 3) {
                                PageRect newPageRect2 = new PageRect(pageRect.rects, pageRect.link, 3, 0, -1);
                                linkResults3.add(newPageRect2);
                            }
                        }
                        linkResults2 = linkResults3;
                    } else {
                        Vector<PageRect> linkResults4 = new Vector<>();
                        Enumeration<PageRect> en2 = this.pageLinks.elements();
                        while (en2.hasMoreElements()) {
                            PageRect pageRect2 = en2.nextElement();
                            if (pageRect2.charEnd > pageRect2.charStart) {
                                Vector<XYRect> rects = calcSpanRects(getCharObjArray(), pageRect2.charStart, pageRect2.charEnd, true);
                                if (rects != null) {
                                    if (pageRect2.type == 4) {
                                        PageRect newPageRect3 = new PageRect(rects, pageRect2.str, 4, 0, -1);
                                        linkResults4.add(newPageRect3);
                                    } else if (pageRect2.type == 3) {
                                        PageRect newPageRect4 = new PageRect(rects, pageRect2.link, 3, 0, -1);
                                        linkResults4.add(newPageRect4);
                                    }
                                }
                            } else {
                                XYRect xyRect = pageRect2.rects.firstElement();
                                int blockNumber = 0;
                                Enumeration<BlockObj> en1 = this.blocks.elements();
                                while (en1.hasMoreElements()) {
                                    BlockObj block = en1.nextElement();
                                    if (block.type == 2 && block.xBegin - 50 < xyRect.f166x && block.xEnd + 50 > xyRect.f166x + xyRect.width && block.yBegin - 50 < xyRect.f167y && block.yEnd + 50 > xyRect.f167y + xyRect.height) {
                                        ReflowBlockObj reflowBlock = this.reflowBlocks.elementAt(blockNumber);
                                        int reflowXBegin = ((xyRect.f166x * reflowBlock.scaleNumerator) / reflowBlock.scaleDenominator) + reflowBlock.translateX;
                                        int reflowYBegin = ((xyRect.f167y * reflowBlock.scaleNumerator) / reflowBlock.scaleDenominator) + reflowBlock.translateY;
                                        int reflowWidth = (xyRect.width * reflowBlock.scaleNumerator) / reflowBlock.scaleDenominator;
                                        int reflowHeight = (xyRect.height * reflowBlock.scaleNumerator) / reflowBlock.scaleDenominator;
                                        XYRect newRect = new XYRect(reflowXBegin, reflowYBegin, reflowWidth, reflowHeight);
                                        Vector<XYRect> rects2 = new Vector<>();
                                        rects2.add(newRect);
                                        if (pageRect2.type == 4) {
                                            PageRect newPageRect5 = new PageRect(rects2, pageRect2.str, 4, 0, -1);
                                            linkResults4.add(newPageRect5);
                                        } else if (pageRect2.type == 3) {
                                            PageRect newPageRect6 = new PageRect(rects2, pageRect2.link, 3, 0, -1);
                                            linkResults4.add(newPageRect6);
                                        }
                                    }
                                    blockNumber++;
                                }
                            }
                        }
                        linkResults2 = linkResults4;
                    }
                } catch (Exception e) {
                    linkResults2 = linkResults;
                }
            } catch (Exception e2) {
            }
        }
        if (!this.pdfRender.isFocusPage(pageNum)) {
            return null;
        }
        return linkResults2;
    }

    public XYPoint findReflowPoint(int x, int y) {
        Vector<CharObj> chrObjArray = getCharObjArray();
        ObjRange range = findTextPos(x, y);
        if (range == null) {
            return new XYPoint(0, 0);
        }
        Vector<XYRect> rects = calcSpanRects(chrObjArray, range.start, range.end, true);
        XYRect rect = rects.elementAt(0);
        return new XYPoint(rect.f166x, rect.f167y);
    }

    public XYPoint findScrollOffset(ObjRange range, boolean readMode) {
        Vector<XYRect> rects = calcSpanRects(getCharObjArray(), range.start, range.end, readMode);
        XYRect rect = rects.elementAt(0);
        return new XYPoint(rect.f166x, rect.f167y);
    }

    public String makeCharValArray() {
        StringBuffer chars = new StringBuffer(100);
        Enumeration<BlockObj> en1 = this.blocks.elements();
        while (en1.hasMoreElements()) {
            BlockObj block = en1.nextElement();
            Enumeration<Object> en2 = block.objs.elements();
            while (en2.hasMoreElements()) {
                Object obj = en2.nextElement();
                if (obj instanceof TextLineObj) {
                    TextLineObj textLine = (TextLineObj) obj;
                    WordObj word = textLine.firstWord;
                    while (word != null) {
                        for (CharObj charObj = word.firstChar; charObj != null; charObj = charObj.nextChar) {
                            char ch = charObj.unicodeValue;
                            chars.append(ch);
                        }
                        word = word.nextWord;
                        chars.append(RenderObj.RO_LINECAPSQUARE);
                    }
                }
            }
            if (chars.length() > 0) {
                chars.setCharAt(chars.length() - 1, '\n');
            }
        }
        return chars.toString();
    }

    public Vector<CharObj> makeCharObjArray() {
        Vector<CharObj> charObjs = new Vector<>(100, 100);
        int index = 0;
        Enumeration<BlockObj> en1 = this.blocks.elements();
        while (en1.hasMoreElements()) {
            BlockObj block = en1.nextElement();
            Enumeration<Object> en2 = block.objs.elements();
            while (en2.hasMoreElements()) {
                Object obj = en2.nextElement();
                if (obj instanceof TextLineObj) {
                    TextLineObj textLine = (TextLineObj) obj;
                    for (WordObj word = textLine.firstWord; word != null; word = word.nextWord) {
                        for (CharObj charObj = word.firstChar; charObj != null; charObj = charObj.nextChar) {
                            charObj.index = index;
                            index++;
                            charObjs.addElement(charObj);
                        }
                        charObjs.addElement(null);
                        index++;
                    }
                }
            }
        }
        return charObjs;
    }

    public Vector<XYRect> calcSpanRects(Vector<CharObj> charObjs, int start, int end, boolean readMode) {
        XYRect rect;
        Vector<XYRect> rects = new Vector<>();
        int pos = start;
        while (pos < end) {
            CharObj firstCharMatch = charObjs.elementAt(pos);
            while (firstCharMatch == null && pos < end) {
                pos++;
                CharObj firstCharMatch2 = charObjs.elementAt(pos);
                firstCharMatch = firstCharMatch2;
            }
            CharObj lastCharMatch = firstCharMatch;
            boolean done = false;
            while (!done) {
                pos++;
                if (pos < end) {
                    CharObj nextCharObj = charObjs.elementAt(pos);
                    if (nextCharObj != null) {
                        if (readMode) {
                            if (nextCharObj.reflowXBegin < lastCharMatch.reflowXBegin) {
                                done = true;
                            } else if (nextCharObj.reflowYBegin < lastCharMatch.reflowYBegin) {
                                done = true;
                            } else {
                                lastCharMatch = nextCharObj;
                            }
                        } else {
                            if (nextCharObj.yEnd < lastCharMatch.yBegin || nextCharObj.yBegin > lastCharMatch.yEnd) {
                                done = true;
                            } else if (nextCharObj.xEnd < lastCharMatch.xBegin) {
                                int midPoint = (nextCharObj.yBegin + nextCharObj.yEnd) / 2;
                                if (midPoint > lastCharMatch.yEnd) {
                                    done = true;
                                }
                            }
                            if (!done) {
                                lastCharMatch = nextCharObj;
                            }
                        }
                    }
                } else {
                    done = true;
                }
            }
            if (firstCharMatch != null && lastCharMatch != null) {
                if (readMode) {
                    rect = new XYRect(firstCharMatch.reflowXBegin, firstCharMatch.reflowYBegin, lastCharMatch.reflowXEnd - firstCharMatch.reflowXBegin, lastCharMatch.reflowYEnd - firstCharMatch.reflowYBegin);
                } else {
                    rect = new XYRect(firstCharMatch.xBegin, firstCharMatch.yBegin, lastCharMatch.xEnd - firstCharMatch.xBegin, lastCharMatch.yEnd - firstCharMatch.yBegin);
                }
                rects.addElement(rect);
            }
        }
        return rects;
    }

    private boolean validPhoneNumber(Vector<XYRect> spanRects, int start, int end) {
        if (spanRects.size() > 1) {
            return false;
        }
        int numDigits = 0;
        int charWidths = 0;
        String chrValueArray = getCharValArray();
        Vector<CharObj> chrObjArray = getCharObjArray();
        for (int j = start; j < end; j++) {
            char ch = chrValueArray.charAt(j);
            if (ch >= '0' && ch <= '9') {
                numDigits++;
            }
            CharObj charObj = chrObjArray.elementAt(j);
            if (charObj != null) {
                charWidths += charObj.xEnd - charObj.xBegin;
            }
        }
        if (numDigits < 7 || numDigits > 15) {
            return false;
        }
        int largeSpaceThreshold = (charWidths / ((end - start) + 1)) * 2;
        CharObj prevCharObj = chrObjArray.elementAt(start);
        for (int j2 = start + 1; j2 < end; j2++) {
            CharObj charObj2 = chrObjArray.elementAt(j2);
            if (charObj2 != null) {
                if (charObj2.xBegin - prevCharObj.xEnd > largeSpaceThreshold) {
                    return false;
                }
                prevCharObj = charObj2;
            }
        }
        return true;
    }

    public boolean IsBulleted(TextLineObj textLine) {
        char unicodeValue;
        boolean bBracketed = false;
        int bPeriodAtEnd = 0;
        int bParenAtEnd = 0;
        int bParened = 0;
        boolean z = false;
        WordObj word = textLine.firstWord;
        CharObj charObj = word.firstChar;
        int numberChars = 0;
        char firstUnicodeValue = charObj.unicodeValue;
        while (charObj.nextChar != null) {
            numberChars++;
            charObj = charObj.nextChar;
        }
        int numberChars2 = numberChars + 1;
        int rightBracketOffset = -1;
        int rightParenOffset = -1;
        int offset = 0;
        CharObj charObj2 = word.firstChar;
        while (charObj2 != null) {
            char unicodeValue2 = charObj2.unicodeValue;
            if (unicodeValue2 == ']' && rightBracketOffset == -1) {
                rightBracketOffset = offset;
            } else if (unicodeValue2 == ')' && rightParenOffset == -1) {
                rightParenOffset = offset;
            }
            charObj2 = charObj2.nextChar;
            offset++;
        }
        if (firstUnicodeValue == 8226 || firstUnicodeValue == '-' || firstUnicodeValue == '>' || firstUnicodeValue == '*' || firstUnicodeValue == 150 || firstUnicodeValue == 151) {
            z = true;
        } else if (numberChars2 == 1 && firstUnicodeValue == 'o') {
            z = true;
        }
        if (!z) {
            int startOffset = 0;
            int endOffset = numberChars2 - 1;
            if (numberChars2 > 2) {
                if (firstUnicodeValue == '[' && rightBracketOffset >= 2) {
                    startOffset = 1;
                    endOffset = rightBracketOffset - 1;
                    bBracketed = true;
                } else if (firstUnicodeValue == '(' && rightParenOffset >= 2) {
                    startOffset = 1;
                    endOffset = rightParenOffset - 1;
                    bParened = 1;
                }
            }
            if (numberChars2 >= 2 && rightParenOffset != -1 && bParened == 0) {
                endOffset = rightParenOffset - 1;
                bParenAtEnd = 1;
            }
            boolean bNumeric = false;
            boolean bLowerAlpha = false;
            boolean bUpperAlpha = false;
            boolean bLowerRoman = false;
            boolean bUpperRoman = false;
            int offset2 = 0;
            CharObj charObj3 = word.firstChar;
            while (charObj3 != null) {
                if (offset2 >= startOffset && offset2 <= endOffset) {
                    char unicodeValue3 = charObj3.unicodeValue;
                    if (unicodeValue3 >= '0' && unicodeValue3 <= '9') {
                        bNumeric = true;
                    } else if (unicodeValue3 >= 'a' && unicodeValue3 <= 'z') {
                        bLowerAlpha = true;
                        if (unicodeValue3 == 'i' || unicodeValue3 == 'v' || unicodeValue3 == 'x') {
                            bLowerRoman = true;
                        }
                    } else if (unicodeValue3 >= 'A' && unicodeValue3 <= 'Z') {
                        bUpperAlpha = true;
                        if (unicodeValue3 == 'I' || unicodeValue3 == 'V' || unicodeValue3 == 'X') {
                            bUpperRoman = true;
                        }
                    } else if (unicodeValue3 == '.' && offset2 == endOffset) {
                        bPeriodAtEnd = 1;
                    }
                }
                charObj3 = charObj3.nextChar;
                offset2++;
            }
            int offset3 = 0;
            CharObj charObj4 = word.firstChar;
            while (charObj4 != null) {
                if (offset3 >= startOffset && offset3 <= endOffset && (unicodeValue = charObj4.unicodeValue) != '.') {
                    if (unicodeValue < '0' || unicodeValue > '9') {
                        bNumeric = false;
                    }
                    if (unicodeValue < 'a' || unicodeValue > 'z') {
                        bLowerAlpha = false;
                    }
                    if (unicodeValue < 'A' || unicodeValue > 'Z') {
                        bUpperAlpha = false;
                    }
                    if (unicodeValue != 'i' && unicodeValue != 'v' && unicodeValue != 'x') {
                        bLowerRoman = false;
                    }
                    if (unicodeValue != 'I' && unicodeValue != 'V' && unicodeValue != 'X') {
                        bUpperRoman = false;
                    }
                }
                charObj4 = charObj4.nextChar;
                offset3++;
            }
            if (bBracketed || bParened != 0 || bParenAtEnd != 0) {
                if (bNumeric || bLowerRoman || bUpperRoman) {
                    return true;
                }
                if (!bLowerAlpha && !bUpperAlpha) {
                    return z;
                }
                if (startOffset == endOffset || (endOffset == startOffset + 1 && bPeriodAtEnd != 0)) {
                    return true;
                }
                return z;
            }
            if (bNumeric && bPeriodAtEnd != 0 && endOffset <= startOffset + 2) {
                return true;
            }
            if ((bLowerAlpha || bUpperAlpha) && bPeriodAtEnd != 0 && endOffset == startOffset + 1) {
                return true;
            }
            if ((bLowerRoman || bUpperRoman) && bPeriodAtEnd != 0) {
                return true;
            }
            return z;
        }
        return z;
    }

    public boolean IsDotLeader(TextLineObj textLine) {
        for (WordObj word = textLine.firstWord; word != null; word = word.nextWord) {
            int numPeriods = 0;
            for (CharObj charObj = word.firstChar; charObj != null; charObj = charObj.nextChar) {
                if (charObj.unicodeValue == '.') {
                    numPeriods++;
                }
            }
            if (numPeriods >= 5) {
                return true;
            }
        }
        return false;
    }

    private void addPageLinksFromPDF(int pageNum, PDFObserver pdfObserver) {
        Links links;
        int count;
        String uri;
        try {
            if (bLinksEnabled && (count = (links = this.pdfRender.getLinks()).getNumLinks()) > 0) {
                getCharObjArray();
                for (int i = 0; i < count && !pdfObserver.pdfCancelled(); i++) {
                    Link link = links.getLink(i);
                    LinkAction action = link.getAction();
                    int kind = action.getKind();
                    if (kind == 1 || kind == 5 || kind == 4) {
                        XYPoint begin = this.pdfRender.cvtUserToDev(link.getX1(), link.getY1(), pageNum);
                        XYPoint end = this.pdfRender.cvtUserToDev(link.getX2(), link.getY2(), pageNum);
                        int yMin = Math.min(begin.f165y, end.f165y);
                        int yMax = Math.max(begin.f165y, end.f165y);
                        int rangeStart = 0;
                        int rangeEnd = -1;
                        XYRect xyRect = new XYRect(begin.f164x, yMin, end.f164x - begin.f164x, yMax - yMin);
                        Vector<XYRect> xyRects = new Vector<>();
                        xyRects.add(xyRect);
                        ObjRange range = findTextPos(begin.f164x, yMin, end.f164x, yMax);
                        if (range != null) {
                            rangeStart = range.start;
                            rangeEnd = range.end;
                        }
                        PageRect pageRect = null;
                        if (kind == 1 || kind == 5) {
                            pageRect = new PageRect(xyRects, action, 3, rangeStart, rangeEnd);
                        } else if (kind == 4 && (uri = Utils.verifyURIScheme(((LinkURI) action).getURI())) != null) {
                            pageRect = new PageRect(xyRects, uri, 4, rangeStart, rangeEnd);
                        }
                        if (pageRect != null) {
                            this.pageLinks.add(pageRect);
                        }
                    }
                }
            }
        } catch (Exception e) {
        }
    }

    private void filterLinks(Vector<PageRect> primaryLinks, Vector<PageRect> secondaryLinks) {
        int count1 = primaryLinks.size();
        int count2 = secondaryLinks.size();
        if (count1 != 0 && count2 != 0) {
            for (int i = 0; i < count1; i++) {
                int start1 = primaryLinks.elementAt(i).charStart;
                int end1 = primaryLinks.elementAt(i).charEnd;
                for (int j = count2 - 1; j >= 0; j--) {
                    int start2 = secondaryLinks.elementAt(j).charStart;
                    if (start2 < end1) {
                        int end2 = secondaryLinks.elementAt(j).charEnd;
                        if (start1 < end2) {
                            secondaryLinks.remove(j);
                            count2--;
                        }
                    }
                }
            }
        }
    }

    private ObjRange findTextPos(int x1, int y1, int x2, int y2) {
        CharObj startChar = null;
        CharObj endChar = null;
        int x = (x1 + x2) / 2;
        int y = (y1 + y2) / 2;
        int numBlocks = this.blocks.size();
        for (int i = 0; i < numBlocks; i++) {
            BlockObj block = this.blocks.elementAt(i);
            if ((block.type == 1 || block.type == 3) && x > block.xBegin && x < block.xEnd && y > block.yBegin && y < block.yEnd) {
                Vector<Object> blockObjs = block.objs;
                int numBlockObjs = blockObjs.size();
                for (int j = 0; j < numBlockObjs; j++) {
                    Object object = blockObjs.elementAt(j);
                    if (object instanceof TextLineObj) {
                        TextLineObj textLine = (TextLineObj) object;
                        int textLineY = (textLine.yBegin + textLine.yEnd) / 2;
                        if (textLineY > y1 && textLineY < y2 && x1 < textLine.xEnd && x2 > textLine.xBegin) {
                            WordObj startWord = textLine.firstWord;
                            while (startWord != null && x1 > startWord.xEnd) {
                                startWord = startWord.nextWord;
                            }
                            if (startWord != null) {
                                startChar = startWord.firstChar;
                                while (startChar != null) {
                                    int midptX = (startChar.xBegin + startChar.xEnd) / 2;
                                    if (x1 <= midptX) {
                                        break;
                                    }
                                    startChar = startChar.nextChar;
                                }
                                if (startChar == null) {
                                    if (startWord.nextWord != null) {
                                        startChar = startWord.nextWord.firstChar;
                                    } else {
                                        startChar = startWord.lastChar;
                                    }
                                }
                                WordObj endWord = textLine.lastWord;
                                while (x2 < endWord.xBegin) {
                                    endWord = endWord.prevWord;
                                }
                                endChar = endWord.lastChar;
                                while (endChar != null) {
                                    int midptX2 = (endChar.xBegin + endChar.xEnd) / 2;
                                    if (midptX2 <= x2) {
                                        break;
                                    }
                                    endChar = endChar.prevChar;
                                }
                                if (endChar != null) {
                                    break;
                                }
                                if (endWord.prevWord != null) {
                                    endChar = endWord.prevWord.lastChar;
                                    break;
                                }
                                endChar = endWord.firstChar;
                                break;
                            }
                        }
                    }
                }
                if (endChar != null) {
                    break;
                }
            }
        }
        if (endChar == null) {
            return null;
        }
        ObjRange range = new ObjRange(startChar.index, endChar.index + 1);
        return range;
    }

    private ObjRange findTextPos(int x, int y) {
        CharObj minChar = null;
        Vector<Integer> list = new Vector<>();
        int numBlocks = this.blocks.size();
        for (int i = 0; i < numBlocks; i++) {
            BlockObj block = this.blocks.elementAt(i);
            if ((block.type == 1 || block.type == 3) && y < block.yEnd) {
                list.add(new Integer(i));
            }
        }
        int minDist = Integer.MAX_VALUE;
        int count = list.size();
        for (int i2 = 0; i2 < count; i2++) {
            Integer index = list.elementAt(i2);
            Vector<Object> blockObjs = this.blocks.elementAt(index.intValue()).objs;
            int numBlockObjs = blockObjs.size();
            for (int j = 0; j < numBlockObjs; j++) {
                TextLineObj object = (TextLineObj) blockObjs.elementAt(j);
                if (object instanceof TextLineObj) {
                    TextLineObj textLine = object;
                    int textLineY = (textLine.yBegin + textLine.yEnd) / 2;
                    if (y < textLineY) {
                        WordObj startWord = textLine.firstWord;
                        while (startWord != null && x > startWord.xEnd) {
                            startWord = startWord.nextWord;
                        }
                        if (startWord != null) {
                            CharObj startChar = startWord.firstChar;
                            while (startChar != null) {
                                int midptX = (startChar.xBegin + startChar.xEnd) / 2;
                                if (x <= midptX) {
                                    break;
                                }
                                startChar = startChar.nextChar;
                            }
                            if (startChar == null) {
                                if (startWord.nextWord != null) {
                                    startChar = startWord.nextWord.firstChar;
                                } else {
                                    startChar = startWord.lastChar;
                                }
                            }
                            int dist = (startChar.xEnd - x) + (startChar.yEnd - y);
                            if (dist >= minDist) {
                                break;
                            }
                            minChar = startChar;
                            minDist = dist;
                            break;
                        }
                    } else {
                        continue;
                    }
                }
            }
        }
        if (minChar != null) {
            return new ObjRange(minChar.index, minChar.index + 1);
        }
        return null;
    }
}
