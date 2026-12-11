.class public Lcom/cerience/reader/cpdf/PdfAnnot;
.super Ljava/lang/Object;
.source "PdfAnnot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;
    }
.end annotation


# static fields
.field public static final ARROW:I = 0xb

.field public static final BORDER_COLOR:I = 0x1

.field public static final BS_BEVELED:I = 0x3

.field public static final BS_DASHED:I = 0x2

.field public static final BS_INSET:I = 0x4

.field public static final BS_NONE:I = 0x0

.field public static final BS_SOLID:I = 0x1

.field public static final BS_UNDERLINE:I = 0x5

.field public static final CALLOUT:I = 0x9

.field public static final CLOUD:I = 0xe

.field public static final CROSSOUT:I = 0x4

.field protected static final DEFAULT_OPACITY:I = 0x64

.field public static final FILE_ATTACHMENT:I = 0x13

.field public static final FILL_COLOR:I = 0x2

.field protected static final FLAGS_HIDDEN:I = 0x2

.field protected static final FLAGS_LOCKED:I = 0x80

.field protected static final FLAGS_LOCKED_CONTENTS:I = 0x200

.field protected static final FLAGS_NO_ROTATE:I = 0x10

.field protected static final FLAGS_NO_VIEW:I = 0x20

.field protected static final FLAGS_NO_ZOOM:I = 0x8

.field protected static final FLAGS_PRINTABLE:I = 0x4

.field protected static final FLAGS_READ_ONLY:I = 0x40

.field public static final HIGHLIGHT:I = 0x2

.field public static final INSERTED_TEXT:I = 0x5

.field public static final IRT_GROUP:I = 0x1

.field public static final IRT_NONE:I = 0x0

.field public static final IRT_REPLY:I = 0x2

.field public static final LINE:I = 0xa

.field protected static final LINE_WIDTH_1_POINT:F = 4.1666665f

.field public static final OVAL:I = 0xd

.field public static final PENCIL:I = 0x12

.field public static final POLYGON:I = 0xf

.field public static final POLYGON_LINE:I = 0x10

.field public static final RECTANGLE:I = 0xc

.field public static final REPLACED_TEXT:I = 0x6

.field public static final SCALE_DEV_TO_USER:F = 0.24f

.field public static final SCALE_USER_TO_DEV:F = 4.1666665f

.field public static final SOUND:I = 0x14

.field public static final STAMP:I = 0x11

.field protected static final STATE_DELETED:I = 0x4

.field protected static final STATE_DIRTY:I = 0x2

.field protected static final STATE_NEW:I = 0x1

.field protected static final STATE_NONE:I = 0x0

.field public static final STICKY_NOTE:I = 0x1

.field protected static final SUBTYPE_ANNOT_3D:I = 0x19

.field protected static final SUBTYPE_CARET:I = 0xe

.field protected static final SUBTYPE_CIRCLE:I = 0x6

.field protected static final SUBTYPE_FILE_ATTACHMENT:I = 0x11

.field protected static final SUBTYPE_FREETEXT:I = 0x3

.field protected static final SUBTYPE_HIGHLIGHT:I = 0x9

.field protected static final SUBTYPE_INK:I = 0xf

.field protected static final SUBTYPE_LINE:I = 0x4

.field protected static final SUBTYPE_LINK:I = 0x2

.field protected static final SUBTYPE_MOVIE:I = 0x13

.field protected static final SUBTYPE_POLYGON:I = 0x7

.field protected static final SUBTYPE_POLYLINE:I = 0x8

.field protected static final SUBTYPE_POPUP:I = 0x10

.field protected static final SUBTYPE_PRINTER_MARK:I = 0x16

.field protected static final SUBTYPE_REDACT:I = 0x1a

.field protected static final SUBTYPE_SCREEN:I = 0x15

.field protected static final SUBTYPE_SOUND:I = 0x12

.field protected static final SUBTYPE_SQUARE:I = 0x5

.field protected static final SUBTYPE_SQUIGGLY:I = 0xb

.field protected static final SUBTYPE_STAMP:I = 0xd

.field protected static final SUBTYPE_STRIKEOUT:I = 0xc

.field protected static final SUBTYPE_TEXT:I = 0x1

.field protected static final SUBTYPE_TRAP_NET:I = 0x17

.field protected static final SUBTYPE_UNDERLINE:I = 0xa

.field protected static final SUBTYPE_UNKNOWN:I = 0x0

.field protected static final SUBTYPE_WATERMARK:I = 0x18

.field protected static final SUBTYPE_WIDGET:I = 0x14

.field public static final TEXT_BOX:I = 0x7

.field protected static final TEXT_MARKUP_WIDTH:F = 0.9f

.field public static final TYPEWRITTEN_TEXT:I = 0x8

.field public static final UNDERLINE:I = 0x3

.field public static final UNKNOWN:I = 0x0

.field public static final WIDGET:I = 0x15


# instance fields
.field public annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

.field protected annotName:Ljava/lang/String;

.field protected author:Ljava/lang/String;

.field protected borderStyle:I

.field protected borderWidth:F

.field protected color:Lcom/cerience/reader/cpdf/PdfColor;

.field private contents:Ljava/lang/String;

.field protected creationDate:J

.field private devRect:Lcom/cerience/reader/render/XYRect;

.field protected ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

.field protected flags:I

.field protected groupNum:I

.field protected modifiedDate:J

.field protected opacity:I

.field protected pageNum:I

.field protected parentRef:Lcom/cerience/reader/pdf/PDFRef;

.field protected popupRef:Lcom/cerience/reader/pdf/PDFRef;

.field protected ref:Lcom/cerience/reader/pdf/PDFRef;

.field protected renderObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field

.field protected rotate:I

.field protected state:I

.field private subject:Ljava/lang/String;

.field protected subtype:I

.field protected type:I

.field protected userRect:Lcom/cerience/reader/render/XYRect;

.field protected xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method protected constructor <init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 8
    .param p1, "subtypeA"    # I
    .param p2, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p3, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p4, "rotateA"    # I
    .param p5, "pageNumA"    # I
    .param p6, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    .line 293
    iput-object p6, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    .line 294
    iput-object p3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ref:Lcom/cerience/reader/pdf/PDFRef;

    .line 295
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 296
    new-instance v4, Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {p3}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v6

    invoke-virtual {p3}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v7

    invoke-direct {v4, v5, v6, v7}, Lcom/cerience/reader/cpdf/EncryptionContext;-><init>(Lcom/cerience/reader/pdf/XRef;II)V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    .line 297
    iput p1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    .line 298
    iput p4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->rotate:I

    .line 299
    iput p5, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    .line 300
    const/16 v4, 0x64

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->opacity:I

    .line 301
    const/4 v4, 0x0

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    .line 302
    const/4 v4, 0x0

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->type:I

    .line 303
    invoke-virtual {p3}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v4

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->groupNum:I

    .line 313
    const-string v4, "/Contents"

    invoke-virtual {p2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj1":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v4, :cond_9

    .line 314
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    .end local v3    # "obj1":Ljava/lang/Object;
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->contents:Ljava/lang/String;

    .line 315
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->contents:Ljava/lang/String;

    invoke-static {v4}, Lcom/cerience/reader/cpdf/PdfUtils;->decodeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->contents:Ljava/lang/String;

    .line 320
    :goto_0
    const-string v4, "/M"

    invoke-virtual {p2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj1":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v4, :cond_0

    .line 321
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    .end local v3    # "obj1":Ljava/lang/Object;
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->pdfDateToLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->modifiedDate:J

    .line 324
    :cond_0
    const-string v4, "/Subj"

    invoke-virtual {p2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj1":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v4, :cond_1

    .line 325
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    .end local v3    # "obj1":Ljava/lang/Object;
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subject:Ljava/lang/String;

    .line 326
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subject:Ljava/lang/String;

    invoke-static {v4}, Lcom/cerience/reader/cpdf/PdfUtils;->decodeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subject:Ljava/lang/String;

    .line 330
    :cond_1
    const-string v4, "/Rect"

    invoke-virtual {p0, p2, v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->parseRect(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    .line 331
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v4

    iget v5, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 332
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->userToDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 333
    .local v2, "devR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->assignDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 336
    .end local v2    # "devR":Lcom/cerience/reader/render/XYRect;
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->foreColorKeyword()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, p2, v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->parseColor(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    .line 339
    const-string v4, "/P"

    invoke-virtual {p2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj1":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_3

    .line 340
    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    .end local v3    # "obj1":Ljava/lang/Object;
    iput-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->parentRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 342
    :cond_3
    const-string v4, "/Popup"

    invoke-virtual {p2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj1":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_4

    .line 343
    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    .end local v3    # "obj1":Ljava/lang/Object;
    iput-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->popupRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 347
    :cond_4
    const-string v4, "/NM"

    invoke-virtual {p2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj1":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v4, :cond_5

    .line 348
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    .end local v3    # "obj1":Ljava/lang/Object;
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotName:Ljava/lang/String;

    .line 352
    :cond_5
    const-string v4, "/F"

    invoke-virtual {p2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj1":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/Integer;

    if-eqz v4, :cond_6

    .line 353
    check-cast v3, Ljava/lang/Integer;

    .end local v3    # "obj1":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->flags:I

    .line 357
    :cond_6
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderWidth:F

    .line 358
    const/4 v4, 0x1

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderStyle:I

    .line 359
    const-string v4, "/BS"

    invoke-virtual {p2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj1":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_a

    move-object v1, v3

    .line 360
    check-cast v1, Lcom/cerience/reader/pdf/PDFDict;

    .line 362
    .local v1, "d":Lcom/cerience/reader/pdf/PDFDict;
    const-string v4, "/W"

    invoke-virtual {v1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Ljava/lang/Number;

    if-eqz v4, :cond_7

    .line 363
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj1":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    double-to-float v4, v4

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderWidth:F

    .line 365
    :cond_7
    const-string v4, "/S"

    invoke-virtual {v1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj1":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_8

    move-object v4, v3

    .line 366
    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->parseBorderStyle(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderStyle:I

    .line 390
    .end local v1    # "d":Lcom/cerience/reader/pdf/PDFDict;
    :cond_8
    :goto_1
    return-void

    .line 317
    :cond_9
    const-string v4, ""

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->contents:Ljava/lang/String;

    goto/16 :goto_0

    .line 370
    :cond_a
    const-string v4, "/Border"

    invoke-virtual {p2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v4, :cond_8

    move-object v0, v3

    .line 371
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 372
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v4

    const/4 v5, 0x3

    if-lt v4, v5, :cond_8

    .line 373
    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Ljava/lang/Number;

    if-eqz v4, :cond_b

    move-object v4, v3

    .line 374
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    double-to-float v4, v4

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderWidth:F

    .line 376
    :cond_b
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v4

    const/4 v5, 0x4

    if-lt v4, v5, :cond_8

    .line 377
    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v4, :cond_8

    .line 382
    const/4 v4, 0x0

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderWidth:F

    goto :goto_1
.end method

.method protected constructor <init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 2
    .param p1, "typeA"    # I
    .param p2, "subjectA"    # Ljava/lang/String;
    .param p4, "rotateA"    # I
    .param p5, "pageNumA"    # I
    .param p6, "authorA"    # Ljava/lang/String;
    .param p7, "colorA"    # I
    .param p8, "widthA"    # F
    .param p9, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<*>;II",
            "Ljava/lang/String;",
            "IF",
            "Lcom/cerience/reader/cpdf/PdfAnnotList;",
            ")V"
        }
    .end annotation

    .prologue
    .line 265
    .local p3, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    .line 266
    iput-object p9, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    .line 267
    iput p1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->type:I

    .line 268
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getSubtype(I)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    .line 269
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subject:Ljava/lang/String;

    .line 270
    iput-object p6, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->author:Ljava/lang/String;

    .line 271
    const-string v0, ""

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->contents:Ljava/lang/String;

    .line 272
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v0, p7}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    .line 273
    const/16 v0, 0x64

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->opacity:I

    .line 274
    iput p8, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderWidth:F

    .line 275
    iput p4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->rotate:I

    .line 276
    iput p5, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    .line 277
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderWidth:F

    invoke-virtual {p0, p3, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->calcBoundingRect(Ljava/util/Vector;F)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->assignDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 278
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->creationDate:J

    .line 279
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->modifiedDate:J

    .line 280
    const/4 v0, 0x4

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->flags:I

    .line 281
    const/4 v0, 0x3

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    .line 282
    return-void
.end method

.method protected static createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;
    .locals 6
    .param p0, "x1"    # F
    .param p1, "y1"    # F
    .param p2, "x2"    # F
    .param p3, "y2"    # F
    .param p4, "pad"    # F

    .prologue
    const/high16 v5, 0x40000000    # 2.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f000000    # 0.5f

    .line 1193
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 1194
    .local v0, "bbox":Lcom/cerience/reader/render/XYRect;
    cmpg-float v1, p0, p2

    if-gez v1, :cond_0

    .line 1195
    sub-float v1, p0, p4

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1196
    sub-float v1, p2, p0

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    mul-float v2, v5, p4

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 1201
    :goto_0
    cmpg-float v1, p1, p3

    if-gez v1, :cond_1

    .line 1202
    sub-float v1, p1, p4

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1203
    sub-float v1, p3, p1

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    mul-float v2, v5, p4

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 1208
    :goto_1
    return-object v0

    .line 1198
    :cond_0
    sub-float v1, p2, p4

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1199
    sub-float v1, p0, p2

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    mul-float v2, v5, p4

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_0

    .line 1205
    :cond_1
    sub-float v1, p3, p4

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1206
    sub-float v1, p1, p3

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    mul-float v2, v5, p4

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->height:I

    goto :goto_1
.end method

.method public static createInstance(ILjava/lang/String;Ljava/lang/String;Ljava/util/Vector;Ljava/util/Vector;IIIFFLcom/cerience/reader/cpdf/PdfAnnotList;)Lcom/cerience/reader/cpdf/PdfAnnot;
    .locals 17
    .param p0, "typeA"    # I
    .param p1, "subjectA"    # Ljava/lang/String;
    .param p2, "author"    # Ljava/lang/String;
    .param p5, "pageNumA"    # I
    .param p6, "color"    # I
    .param p7, "fillColor"    # I
    .param p8, "fontSize"    # F
    .param p9, "width"    # F
    .param p10, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<*>;",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;IIIFF",
            "Lcom/cerience/reader/cpdf/PdfAnnotList;",
            ")",
            "Lcom/cerience/reader/cpdf/PdfAnnot;"
        }
    .end annotation

    .prologue
    .line 160
    .local p3, "coordsA":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    .local p4, "wModesA":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .line 161
    .local v1, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    const/4 v5, 0x0

    .line 163
    .local v5, "rotate":I
    :try_start_0
    invoke-virtual/range {p10 .. p10}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v2

    move/from16 v0, p5

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRotation(I)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v5

    .line 166
    :goto_0
    packed-switch p0, :pswitch_data_0

    .line 205
    :pswitch_0
    new-instance v1, Lcom/cerience/reader/cpdf/PdfAnnot;

    .end local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    const/4 v8, 0x0

    move/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    move/from16 v6, p5

    move-object/from16 v7, p2

    move/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/cpdf/PdfAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 208
    .restart local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :goto_1
    return-object v1

    .line 168
    :pswitch_1
    new-instance v1, Lcom/cerience/reader/cpdf/PdfTextAnnot;

    .end local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    const/4 v9, 0x0

    move/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    move/from16 v6, p5

    move-object/from16 v7, p2

    move/from16 v8, p6

    move-object/from16 v10, p10

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/cpdf/PdfTextAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 169
    .restart local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_1

    .line 171
    :pswitch_2
    new-instance v1, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;

    .end local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    const/4 v15, 0x0

    move-object v6, v1

    move/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move v11, v5

    move/from16 v12, p5

    move-object/from16 v13, p2

    move/from16 v14, p6

    move-object/from16 v16, p10

    invoke-direct/range {v6 .. v16}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 172
    .restart local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_1

    .line 174
    :pswitch_3
    new-instance v1, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;

    .end local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    const v15, 0x3f666666    # 0.9f

    move-object v6, v1

    move/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move v11, v5

    move/from16 v12, p5

    move-object/from16 v13, p2

    move/from16 v14, p6

    move-object/from16 v16, p10

    invoke-direct/range {v6 .. v16}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 175
    .restart local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_1

    .line 177
    :pswitch_4
    new-instance v1, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;

    .end local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    const v15, 0x3f666666    # 0.9f

    move-object v6, v1

    move/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move v11, v5

    move/from16 v12, p5

    move-object/from16 v13, p2

    move/from16 v14, p6

    move-object/from16 v16, p10

    invoke-direct/range {v6 .. v16}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 178
    .restart local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_1

    .line 180
    :pswitch_5
    new-instance v1, Lcom/cerience/reader/cpdf/PdfInkAnnot;

    .end local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    move/from16 v6, p5

    move-object/from16 v7, p2

    move/from16 v8, p6

    move/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 181
    .restart local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_1

    .line 184
    :pswitch_6
    new-instance v1, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;

    .end local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    move/from16 v6, p5

    move-object/from16 v7, p2

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v1 .. v11}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IIFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 185
    .restart local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto/16 :goto_1

    .line 188
    :pswitch_7
    new-instance v1, Lcom/cerience/reader/cpdf/PdfLineAnnot;

    .end local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    move/from16 v6, p5

    move-object/from16 v7, p2

    move/from16 v8, p6

    move/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/cpdf/PdfLineAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 189
    .restart local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto/16 :goto_1

    .line 191
    :pswitch_8
    new-instance v1, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    .end local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    move/from16 v6, p5

    move-object/from16 v7, p2

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move-object/from16 v12, p10

    invoke-direct/range {v1 .. v12}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IIFFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 192
    .restart local v1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto/16 :goto_1

    .line 164
    :catch_0
    move-exception v2

    goto/16 :goto_0

    .line 166
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method

.method public static createInstance(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)Lcom/cerience/reader/cpdf/PdfAnnot;
    .locals 8
    .param p0, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p1, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "rotateA"    # I
    .param p3, "pageNumA"    # I
    .param p4, "annotList"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 212
    const/4 v0, 0x0

    .line 213
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    const/4 v1, 0x0

    .line 215
    .local v1, "subtype":I
    const-string v2, "/Subtype"

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .local v7, "obj":Ljava/lang/Object;
    instance-of v2, v7, Ljava/lang/String;

    if-eqz v2, :cond_0

    move-object v2, v7

    check-cast v2, Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 216
    check-cast v7, Ljava/lang/String;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-static {v7}, Lcom/cerience/reader/cpdf/PdfAnnot;->parseSubtype(Ljava/lang/String;)I

    move-result v1

    .line 218
    :cond_0
    packed-switch v1, :pswitch_data_0

    .line 256
    :pswitch_0
    new-instance v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 259
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :goto_0
    return-object v0

    .line 220
    :pswitch_1
    new-instance v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfTextAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 221
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_0

    .line 223
    :pswitch_2
    new-instance v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 224
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_0

    .line 228
    :pswitch_3
    new-instance v0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 229
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_0

    .line 231
    :pswitch_4
    new-instance v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfLineAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 232
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_0

    .line 237
    :pswitch_5
    new-instance v0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 238
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_0

    .line 240
    :pswitch_6
    new-instance v0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 241
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_0

    .line 246
    :pswitch_7
    new-instance v0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 247
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_0

    .line 249
    :pswitch_8
    new-instance v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfInkAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 250
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_0

    .line 252
    :pswitch_9
    new-instance v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 253
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    goto :goto_0

    .line 218
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_6
        :pswitch_4
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_7
        :pswitch_7
        :pswitch_8
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_9
    .end packed-switch
.end method

.method protected static fltToFloatString(FI)Ljava/lang/String;
    .locals 11
    .param p0, "value"    # F
    .param p1, "maxDecimalDigits"    # I

    .prologue
    .line 1167
    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v7

    .line 1168
    .local v7, "s":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    .line 1169
    .local v6, "len":I
    const/16 v10, 0x2e

    invoke-virtual {v7, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 1170
    .local v1, "decimalIndex":I
    add-int/lit8 v3, v1, 0x1

    .line 1171
    .local v3, "firstDigit":I
    add-int v10, v3, p1

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 1172
    .local v8, "stopIndex":I
    const/4 v9, 0x0

    .line 1173
    .local v9, "zeroCount":I
    move v4, v3

    .local v4, "i":I
    move v5, v4

    .line 1174
    .end local v4    # "i":I
    .local v5, "i":I
    :goto_0
    if-lt v5, v8, :cond_2

    move v4, v5

    .line 1184
    .end local v5    # "i":I
    .restart local v4    # "i":I
    :cond_0
    sub-int v2, v4, v9

    .line 1187
    .local v2, "endIndex":I
    if-ne v2, v3, :cond_1

    .line 1188
    add-int/lit8 v2, v2, 0x1

    .line 1189
    :cond_1
    const/4 v10, 0x0

    invoke-virtual {v7, v10, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    return-object v10

    .line 1175
    .end local v2    # "endIndex":I
    .end local v4    # "i":I
    .restart local v5    # "i":I
    :cond_2
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    invoke-virtual {v7, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1176
    .local v0, "c":C
    const/16 v10, 0x30

    if-eq v0, v10, :cond_3

    .line 1177
    const/4 v9, 0x0

    move v5, v4

    .line 1178
    .end local v4    # "i":I
    .restart local v5    # "i":I
    goto :goto_0

    .line 1179
    .end local v5    # "i":I
    .restart local v4    # "i":I
    :cond_3
    add-int/lit8 v9, v9, 0x1

    .line 1180
    const/4 v10, 0x2

    if-eq v9, v10, :cond_0

    move v5, v4

    .end local v4    # "i":I
    .restart local v5    # "i":I
    goto :goto_0
.end method

.method protected static fltToNumberString(FI)Ljava/lang/String;
    .locals 3
    .param p0, "value"    # F
    .param p1, "maxDecimalDigits"    # I

    .prologue
    .line 1159
    invoke-static {p0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    .line 1160
    .local v0, "s":Ljava/lang/String;
    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1161
    const/4 v1, 0x0

    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1162
    .end local v0    # "s":Ljava/lang/String;
    :cond_0
    return-object v0
.end method

.method protected static intToFloatString(III)Ljava/lang/String;
    .locals 2
    .param p0, "value"    # I
    .param p1, "maxDecDigits"    # I
    .param p2, "scale"    # I

    .prologue
    .line 1153
    if-ne p0, p2, :cond_0

    .line 1154
    const-string v0, "1.0"

    .line 1155
    :goto_0
    return-object v0

    :cond_0
    int-to-float v0, p0

    int-to-float v1, p2

    div-float/2addr v0, v1

    invoke-static {v0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method protected static intToNumberString(III)Ljava/lang/String;
    .locals 3
    .param p0, "value"    # I
    .param p1, "maxDecDigits"    # I
    .param p2, "scale"    # I

    .prologue
    .line 1145
    invoke-static {p0, p1, p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    .line 1146
    .local v0, "s":Ljava/lang/String;
    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1147
    const/4 v1, 0x0

    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1148
    .end local v0    # "s":Ljava/lang/String;
    :cond_0
    return-object v0
.end method

.method public static parseSubtype(Ljava/lang/String;)I
    .locals 1
    .param p0, "s"    # Ljava/lang/String;

    .prologue
    .line 846
    const-string v0, "/Text"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 847
    const/4 v0, 0x1

    .line 898
    :goto_0
    return v0

    .line 848
    :cond_0
    const-string v0, "/Link"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 849
    const/4 v0, 0x2

    goto :goto_0

    .line 850
    :cond_1
    const-string v0, "/FreeText"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 851
    const/4 v0, 0x3

    goto :goto_0

    .line 852
    :cond_2
    const-string v0, "/Line"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 853
    const/4 v0, 0x4

    goto :goto_0

    .line 854
    :cond_3
    const-string v0, "/Square"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 855
    const/4 v0, 0x5

    goto :goto_0

    .line 856
    :cond_4
    const-string v0, "/Circle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 857
    const/4 v0, 0x6

    goto :goto_0

    .line 858
    :cond_5
    const-string v0, "/Polygon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 859
    const/4 v0, 0x7

    goto :goto_0

    .line 860
    :cond_6
    const-string v0, "/PolyLine"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 861
    const/16 v0, 0x8

    goto :goto_0

    .line 862
    :cond_7
    const-string v0, "/Highlight"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 863
    const/16 v0, 0x9

    goto :goto_0

    .line 864
    :cond_8
    const-string v0, "/Underline"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 865
    const/16 v0, 0xa

    goto :goto_0

    .line 866
    :cond_9
    const-string v0, "/Squiggly"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 867
    const/16 v0, 0xb

    goto :goto_0

    .line 868
    :cond_a
    const-string v0, "/StrikeOut"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 869
    const/16 v0, 0xc

    goto :goto_0

    .line 870
    :cond_b
    const-string v0, "/Popup"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 871
    const/16 v0, 0x10

    goto :goto_0

    .line 872
    :cond_c
    const-string v0, "/Stamp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 873
    const/16 v0, 0xd

    goto/16 :goto_0

    .line 874
    :cond_d
    const-string v0, "/Caret"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 875
    const/16 v0, 0xe

    goto/16 :goto_0

    .line 876
    :cond_e
    const-string v0, "/Ink"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 877
    const/16 v0, 0xf

    goto/16 :goto_0

    .line 878
    :cond_f
    const-string v0, "/FileAttachment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 879
    const/16 v0, 0x11

    goto/16 :goto_0

    .line 880
    :cond_10
    const-string v0, "/Sound"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 881
    const/16 v0, 0x12

    goto/16 :goto_0

    .line 882
    :cond_11
    const-string v0, "/Movie"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 883
    const/16 v0, 0x13

    goto/16 :goto_0

    .line 884
    :cond_12
    const-string v0, "/Widget"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 885
    const/16 v0, 0x14

    goto/16 :goto_0

    .line 886
    :cond_13
    const-string v0, "/Screen"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 887
    const/16 v0, 0x15

    goto/16 :goto_0

    .line 888
    :cond_14
    const-string v0, "/PrinterMark"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 889
    const/16 v0, 0x16

    goto/16 :goto_0

    .line 890
    :cond_15
    const-string v0, "/TrapNet"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 891
    const/16 v0, 0x17

    goto/16 :goto_0

    .line 892
    :cond_16
    const-string v0, "/Watermark"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 893
    const/16 v0, 0x18

    goto/16 :goto_0

    .line 894
    :cond_17
    const-string v0, "/Redact"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 895
    const/16 v0, 0x1a

    goto/16 :goto_0

    .line 896
    :cond_18
    const-string v0, "/3D"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 897
    const/16 v0, 0x19

    goto/16 :goto_0

    .line 898
    :cond_19
    const/4 v0, 0x0

    goto/16 :goto_0
.end method

.method public static pdfDateToLong(Ljava/lang/String;)J
    .locals 13
    .param p0, "pdfDate"    # Ljava/lang/String;

    .prologue
    const/16 v12, 0xe

    const/16 v11, 0xc

    const/16 v10, 0xa

    const/16 v9, 0x8

    const/4 v8, 0x6

    .line 1133
    const/4 v7, 0x2

    invoke-virtual {p0, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1134
    .local v1, "year":I
    invoke-virtual {p0, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    add-int/lit8 v2, v7, -0x1

    .line 1135
    .local v2, "month":I
    invoke-virtual {p0, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 1136
    .local v3, "day":I
    invoke-virtual {p0, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 1137
    .local v4, "hour":I
    invoke-virtual {p0, v11, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 1138
    .local v5, "minute":I
    const/16 v7, 0x10

    invoke-virtual {p0, v12, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 1140
    .local v6, "second":I
    new-instance v0, Ljava/util/GregorianCalendar;

    invoke-direct/range {v0 .. v6}, Ljava/util/GregorianCalendar;-><init>(IIIIII)V

    .line 1141
    .local v0, "cal":Ljava/util/GregorianCalendar;
    invoke-virtual {v0}, Ljava/util/GregorianCalendar;->getTimeInMillis()J

    move-result-wide v7

    return-wide v7
.end method


# virtual methods
.method public addRenderObj(Lcom/cerience/reader/render/RenderObj;)V
    .locals 1
    .param p1, "renderObj"    # Lcom/cerience/reader/render/RenderObj;

    .prologue
    .line 778
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 779
    return-void
.end method

.method public assignDevRect(Lcom/cerience/reader/render/XYRect;)V
    .locals 1
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 556
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, p1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->devRect:Lcom/cerience/reader/render/XYRect;

    .line 557
    return-void
.end method

.method protected calcBoundingRect(Ljava/util/Vector;F)Lcom/cerience/reader/render/XYRect;
    .locals 1
    .param p2, "borderWidthA"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<*>;F)",
            "Lcom/cerience/reader/render/XYRect;"
        }
    .end annotation

    .prologue
    .line 562
    .local p1, "rects":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    return-object v0
.end method

.method public clearRenderObjs()V
    .locals 1

    .prologue
    .line 788
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    .line 789
    return-void
.end method

.method public contains(IIZ)Z
    .locals 1
    .param p1, "devX"    # I
    .param p2, "devY"    # I
    .param p3, "readMode"    # Z

    .prologue
    .line 477
    if-eqz p3, :cond_0

    .line 478
    const/4 v0, 0x0

    .line 482
    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/render/XYRect;->contains(II)Z

    move-result v0

    goto :goto_0
.end method

.method public createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 1
    .param p1, "pathRect"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "rectIndex"    # I
    .param p3, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "IZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 819
    const/4 v0, 0x0

    return-object v0
.end method

.method public createRenderObjs()V
    .locals 11

    .prologue
    .line 793
    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v7

    .line 795
    .local v7, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget v10, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    invoke-virtual {v7, v10}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 796
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v0

    .line 797
    .local v0, "devRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    if-eqz v0, :cond_0

    .line 798
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    .line 799
    .local v3, "newRenderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v5

    .line 800
    .local v5, "numRects":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v5, :cond_1

    .line 812
    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->removeAllElements()V

    .line 813
    iput-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    .line 816
    .end local v0    # "devRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v1    # "i":I
    .end local v3    # "newRenderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v5    # "numRects":I
    :cond_0
    return-void

    .line 801
    .restart local v0    # "devRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v1    # "i":I
    .restart local v3    # "newRenderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v5    # "numRects":I
    :cond_1
    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/render/XYRect;

    .line 802
    .local v8, "rect":Lcom/cerience/reader/render/XYRect;
    const/4 v10, 0x0

    invoke-virtual {p0, v8, v1, v10}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v6

    .line 803
    .local v6, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    if-eqz v6, :cond_2

    .line 804
    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v4

    .line 805
    .local v4, "numObjs":I
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_1
    if-lt v2, v4, :cond_3

    .line 800
    .end local v2    # "j":I
    .end local v4    # "numObjs":I
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 806
    .restart local v2    # "j":I
    .restart local v4    # "numObjs":I
    :cond_3
    invoke-virtual {v6, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/render/RenderObj;

    .line 807
    .local v9, "ro":Lcom/cerience/reader/render/RenderObj;
    iget v10, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->groupNum:I

    invoke-virtual {v9, v10}, Lcom/cerience/reader/render/RenderObj;->setGroupNum(I)V

    .line 808
    invoke-virtual {v3, v9}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 805
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method protected devToUserRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 9
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 566
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v0

    .line 567
    .local v0, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    invoke-virtual {v0, v4, v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->cvtDevToScaledUser(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 568
    .local v1, "pt1":Lcom/cerience/reader/render/XYPoint;
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    iget v6, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    invoke-virtual {v0, v4, v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->cvtDevToScaledUser(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v2

    .line 570
    .local v2, "pt2":Lcom/cerience/reader/render/XYPoint;
    new-instance v3, Lcom/cerience/reader/render/XYRect;

    iget v4, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v5, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v6, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v7, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v6, v7

    iget v7, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v8, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 571
    .local v3, "r":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    return-object v4
.end method

.method protected foreColorKeyword()Ljava/lang/String;
    .locals 1

    .prologue
    .line 949
    const-string v0, "/C"

    return-object v0
.end method

.method public getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 754
    const/4 v0, 0x0

    return-object v0
.end method

.method public getAuthor()Ljava/lang/String;
    .locals 1

    .prologue
    .line 690
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->author:Ljava/lang/String;

    return-object v0
.end method

.method public getBorderStyle()I
    .locals 1

    .prologue
    .line 658
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderStyle:I

    return v0
.end method

.method public getContents()Ljava/lang/String;
    .locals 1

    .prologue
    .line 618
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->contents:Ljava/lang/String;

    return-object v0
.end method

.method public getCreationDate()J
    .locals 2

    .prologue
    .line 662
    iget-wide v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->creationDate:J

    return-wide v0
.end method

.method public getDevBorderWidth()I
    .locals 2

    .prologue
    .line 646
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderWidth:F

    const v1, 0x40855555

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public getDevBorderWidthF()F
    .locals 2

    .prologue
    .line 650
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderWidth:F

    const v1, 0x40855555

    mul-float/2addr v0, v1

    return v0
.end method

.method public getDevRect()Lcom/cerience/reader/render/XYRect;
    .locals 9

    .prologue
    .line 487
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->devRect:Lcom/cerience/reader/render/XYRect;

    if-nez v3, :cond_1

    .line 488
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v3

    iget v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 489
    new-instance v3, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v3}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 498
    :goto_0
    return-object v3

    .line 491
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v0

    .line 492
    .local v0, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    invoke-virtual {v0, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 493
    .local v1, "pt1":Lcom/cerience/reader/render/XYPoint;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    iget v5, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    invoke-virtual {v0, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v2

    .line 494
    .local v2, "pt2":Lcom/cerience/reader/render/XYPoint;
    new-instance v3, Lcom/cerience/reader/render/XYRect;

    iget v4, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v5, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v6, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v7, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x1

    iget v7, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v8, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v7, v8

    add-int/lit8 v7, v7, 0x1

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    iput-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->devRect:Lcom/cerience/reader/render/XYRect;

    .line 495
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->devRect:Lcom/cerience/reader/render/XYRect;

    .line 498
    .end local v0    # "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    .end local v1    # "pt1":Lcom/cerience/reader/render/XYPoint;
    .end local v2    # "pt2":Lcom/cerience/reader/render/XYPoint;
    :cond_1
    new-instance v3, Lcom/cerience/reader/render/XYRect;

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct {v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    goto :goto_0
.end method

.method public getDevRects()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 502
    const/4 v0, 0x0

    return-object v0
.end method

.method public getEctx()Lcom/cerience/reader/cpdf/EncryptionContext;
    .locals 1

    .prologue
    .line 506
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    return-object v0
.end method

.method public getFillColor()Lcom/cerience/reader/cpdf/PdfColor;
    .locals 2

    .prologue
    .line 634
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    return-object v0
.end method

.method public getFlags()I
    .locals 1

    .prologue
    .line 670
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->flags:I

    return v0
.end method

.method public getFontRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 768
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFonts()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/cerience/reader/cpdf/BaseFont;",
            ">;"
        }
    .end annotation

    .prologue
    .line 760
    const/4 v0, 0x0

    return-object v0
.end method

.method public getForeColor()Lcom/cerience/reader/cpdf/PdfColor;
    .locals 1

    .prologue
    .line 630
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    return-object v0
.end method

.method public getGroupNum()I
    .locals 1

    .prologue
    .line 674
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->groupNum:I

    return v0
.end method

.method public getIRTRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 678
    const/4 v0, 0x0

    return-object v0
.end method

.method public getModifiedDate()J
    .locals 2

    .prologue
    .line 666
    iget-wide v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->modifiedDate:J

    return-wide v0
.end method

.method public getModifiedRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 774
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNumAppearanceRefs()I
    .locals 1

    .prologue
    .line 750
    const/4 v0, 0x0

    return v0
.end method

.method public getNumFontRefs()I
    .locals 1

    .prologue
    .line 764
    const/4 v0, 0x0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .prologue
    .line 638
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->opacity:I

    return v0
.end method

.method public getPageNum()I
    .locals 1

    .prologue
    .line 626
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    return v0
.end method

.method public getPopupRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 614
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->popupRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 610
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ref:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getReflowRects()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 517
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRenderObjs()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 782
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 783
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs()V

    .line 784
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    return-object v0
.end method

.method public getRotate()I
    .locals 1

    .prologue
    .line 642
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->rotate:I

    return v0
.end method

.method public getSubject()Ljava/lang/String;
    .locals 1

    .prologue
    .line 622
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subject:Ljava/lang/String;

    return-object v0
.end method

.method protected getSubtype(I)I
    .locals 1
    .param p1, "typeA"    # I

    .prologue
    .line 469
    const/4 v0, 0x0

    return v0
.end method

.method protected getSubtypeName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 473
    const-string v0, "Unknown"

    return-object v0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 465
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->type:I

    return v0
.end method

.method public getUserBorderWidth()F
    .locals 1

    .prologue
    .line 654
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->borderWidth:F

    return v0
.end method

.method public getUserPoint()Lcom/cerience/reader/render/XYPoint;
    .locals 4

    .prologue
    .line 522
    new-instance v0, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v0}, Lcom/cerience/reader/render/XYPoint;-><init>()V

    .line 523
    .local v0, "userPt":Lcom/cerience/reader/render/XYPoint;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 524
    .local v1, "userR":Lcom/cerience/reader/render/XYRect;
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v1, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iput v2, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 525
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v1, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iput v2, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 542
    return-object v0
.end method

.method public getUserRect()Lcom/cerience/reader/render/XYRect;
    .locals 1

    .prologue
    .line 511
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->devRect:Lcom/cerience/reader/render/XYRect;

    if-nez v0, :cond_0

    .line 512
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    .line 513
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->devToUserRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    goto :goto_0
.end method

.method public hasDevRect()Z
    .locals 1

    .prologue
    .line 552
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->devRect:Lcom/cerience/reader/render/XYRect;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public inReplyTo()I
    .locals 1

    .prologue
    .line 746
    const/4 v0, 0x0

    return v0
.end method

.method public isDeleted()Z
    .locals 1

    .prologue
    .line 444
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDirty()Z
    .locals 1

    .prologue
    .line 452
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDisplayable()Z
    .locals 1

    .prologue
    .line 424
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->type:I

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isHidden()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDrawing()Z
    .locals 1

    .prologue
    .line 436
    const/4 v0, 0x0

    return v0
.end method

.method public isFormField()Z
    .locals 1

    .prologue
    .line 416
    const/4 v0, 0x0

    return v0
.end method

.method public isHidden()Z
    .locals 1

    .prologue
    .line 432
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->flags:I

    and-int/lit8 v0, v0, 0x20

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isMarkup()Z
    .locals 4

    .prologue
    const/4 v3, 0x7

    const/4 v0, 0x1

    .line 399
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    if-eq v1, v0, :cond_0

    .line 400
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    .line 401
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    .line 402
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    .line 403
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/4 v2, 0x6

    if-eq v1, v2, :cond_0

    .line 404
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    if-eq v1, v3, :cond_0

    .line 405
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    if-eq v1, v3, :cond_0

    .line 406
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/16 v2, 0x9

    if-eq v1, v2, :cond_0

    .line 407
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/16 v2, 0xb

    if-eq v1, v2, :cond_0

    .line 408
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/16 v2, 0xc

    if-eq v1, v2, :cond_0

    .line 409
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    .line 410
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/16 v2, 0xe

    if-eq v1, v2, :cond_0

    .line 411
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subtype:I

    const/16 v2, 0xf

    if-eq v1, v2, :cond_0

    .line 399
    const/4 v0, 0x0

    .line 412
    .local v0, "markup":Z
    :cond_0
    return v0
.end method

.method public isNew()Z
    .locals 1

    .prologue
    .line 440
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSelectable()Z
    .locals 1

    .prologue
    .line 428
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->type:I

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isHidden()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSupported()Z
    .locals 1

    .prologue
    .line 393
    const/4 v0, 0x0

    return v0
.end method

.method public isTextMarkup()Z
    .locals 1

    .prologue
    .line 420
    const/4 v0, 0x0

    return v0
.end method

.method public makeInvertedRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 5
    .param p1, "userRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 606
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->width:I

    iget v4, p1, Lcom/cerience/reader/render/XYRect;->height:I

    neg-int v4, v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v0
.end method

.method public makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 3
    .param p1, "r"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 584
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    if-ltz v1, :cond_0

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    if-ltz v1, :cond_0

    .line 585
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, p1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 602
    :goto_0
    return-object v0

    .line 587
    :cond_0
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 588
    .local v0, "scalarRect":Lcom/cerience/reader/render/XYRect;
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    if-ltz v1, :cond_1

    .line 589
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 590
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 595
    :goto_1
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    if-ltz v1, :cond_2

    .line 596
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 597
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->height:I

    goto :goto_0

    .line 592
    :cond_1
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 593
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    neg-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_1

    .line 599
    :cond_2
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 600
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    neg-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->height:I

    goto :goto_0
.end method

.method public markDeleted()V
    .locals 1

    .prologue
    .line 448
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    .line 449
    return-void
.end method

.method protected parseBorderStyle(Ljava/lang/String;)I
    .locals 2
    .param p1, "style"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x1

    .line 978
    const-string v1, "/S"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 988
    :cond_0
    :goto_0
    return v0

    .line 980
    :cond_1
    const-string v1, "/D"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 982
    const-string v1, "/B"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 983
    const/4 v0, 0x3

    goto :goto_0

    .line 984
    :cond_2
    const-string v1, "/I"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 985
    const/4 v0, 0x4

    goto :goto_0

    .line 986
    :cond_3
    const-string v1, "/U"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 987
    const/4 v0, 0x5

    goto :goto_0
.end method

.method protected parseColor(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/cpdf/PdfColor;
    .locals 16
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "keyword"    # Ljava/lang/String;

    .prologue
    .line 954
    if-eqz p2, :cond_4

    invoke-virtual/range {p1 .. p2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    .local v15, "obj":Ljava/lang/Object;
    instance-of v0, v15, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v0, :cond_4

    .line 955
    const-wide/16 v1, 0x0

    .local v1, "red":D
    const-wide/16 v3, 0x0

    .local v3, "green":D
    const-wide/16 v5, 0x0

    .local v5, "blue":D
    move-object v14, v15

    .line 956
    check-cast v14, Lcom/cerience/reader/pdf/PDFArray;

    .line 957
    .local v14, "a":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v0, 0x0

    invoke-virtual {v14, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v15

    instance-of v0, v15, Ljava/lang/Number;

    if-eqz v0, :cond_0

    .line 958
    check-cast v15, Ljava/lang/Number;

    .end local v15    # "obj":Ljava/lang/Object;
    invoke-virtual {v15}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    .line 960
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {v14, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v15

    .restart local v15    # "obj":Ljava/lang/Object;
    instance-of v0, v15, Ljava/lang/Number;

    if-eqz v0, :cond_1

    .line 961
    check-cast v15, Ljava/lang/Number;

    .end local v15    # "obj":Ljava/lang/Object;
    invoke-virtual {v15}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    .line 963
    :cond_1
    const/4 v0, 0x2

    invoke-virtual {v14, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v15

    .restart local v15    # "obj":Ljava/lang/Object;
    instance-of v0, v15, Ljava/lang/Number;

    if-eqz v0, :cond_2

    .line 964
    check-cast v15, Ljava/lang/Number;

    .end local v15    # "obj":Ljava/lang/Object;
    invoke-virtual {v15}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    .line 968
    :cond_2
    invoke-virtual {v14}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v0

    const/4 v7, 0x3

    if-ne v0, v7, :cond_3

    .line 969
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(DDD)V

    .line 974
    .end local v1    # "red":D
    .end local v3    # "green":D
    .end local v5    # "blue":D
    .end local v14    # "a":Lcom/cerience/reader/pdf/PDFArray;
    :goto_0
    return-object v0

    .line 970
    .restart local v1    # "red":D
    .restart local v3    # "green":D
    .restart local v5    # "blue":D
    .restart local v14    # "a":Lcom/cerience/reader/pdf/PDFArray;
    :cond_3
    invoke-virtual {v14}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v0

    const/4 v7, 0x1

    if-ne v0, v7, :cond_4

    .line 971
    new-instance v7, Lcom/cerience/reader/cpdf/PdfColor;

    move-wide v8, v1

    move-wide v10, v1

    move-wide v12, v1

    invoke-direct/range {v7 .. v13}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(DDD)V

    move-object v0, v7

    goto :goto_0

    .line 974
    .end local v1    # "red":D
    .end local v3    # "green":D
    .end local v5    # "blue":D
    .end local v14    # "a":Lcom/cerience/reader/pdf/PDFArray;
    :cond_4
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    const/4 v7, 0x0

    invoke-direct {v0, v7}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    goto :goto_0
.end method

.method protected parseNumericArray(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)[I
    .locals 12
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "keyword"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v11, 0x2

    const/4 v10, 0x1

    const/4 v5, 0x0

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    .line 928
    const/4 v3, 0x4

    new-array v0, v3, [I

    .line 930
    .local v0, "a":[I
    invoke-virtual {p1, p2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "obj1":Ljava/lang/Object;
    instance-of v3, v1, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_3

    move-object v3, v1

    .line 931
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_3

    move-object v3, v1

    .line 932
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj2":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_0

    .line 933
    check-cast v2, Ljava/lang/Number;

    .end local v2    # "obj2":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    mul-double/2addr v3, v8

    add-double/2addr v3, v6

    double-to-int v3, v3

    aput v3, v0, v5

    :cond_0
    move-object v3, v1

    .line 935
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3, v10}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj2":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_1

    .line 936
    check-cast v2, Ljava/lang/Number;

    .end local v2    # "obj2":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    mul-double/2addr v3, v8

    add-double/2addr v3, v6

    double-to-int v3, v3

    aput v3, v0, v10

    :cond_1
    move-object v3, v1

    .line 938
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3, v11}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj2":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_2

    .line 939
    check-cast v2, Ljava/lang/Number;

    .end local v2    # "obj2":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    mul-double/2addr v3, v8

    add-double/2addr v3, v6

    double-to-int v3, v3

    aput v3, v0, v11

    .line 941
    :cond_2
    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    .end local v1    # "obj1":Ljava/lang/Object;
    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj2":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_3

    .line 942
    const/4 v3, 0x3

    check-cast v2, Ljava/lang/Number;

    .end local v2    # "obj2":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    mul-double/2addr v4, v8

    add-double/2addr v4, v6

    double-to-int v4, v4

    aput v4, v0, v3

    .line 945
    :cond_3
    return-object v0
.end method

.method protected parseRect(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/render/XYRect;
    .locals 12
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "keyword"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    .line 904
    invoke-virtual {p1, p2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "obj1":Ljava/lang/Object;
    instance-of v6, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_4

    move-object v6, v0

    .line 905
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    const/4 v7, 0x4

    if-ne v6, v7, :cond_4

    .line 907
    const/4 v4, 0x0

    .local v4, "yMax":I
    move v2, v4

    .local v2, "xMax":I
    move v5, v4

    .local v5, "yMin":I
    move v3, v4

    .local v3, "xMin":I
    move-object v6, v0

    .line 908
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .local v1, "obj2":Ljava/lang/Object;
    instance-of v6, v1, Ljava/lang/Number;

    if-eqz v6, :cond_0

    .line 909
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    mul-double/2addr v6, v10

    add-double/2addr v6, v8

    double-to-int v3, v6

    :cond_0
    move-object v6, v0

    .line 911
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v6, v1, Ljava/lang/Number;

    if-eqz v6, :cond_1

    .line 912
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    mul-double/2addr v6, v10

    add-double/2addr v6, v8

    double-to-int v5, v6

    :cond_1
    move-object v6, v0

    .line 914
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v7, 0x2

    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v6, v1, Ljava/lang/Number;

    if-eqz v6, :cond_2

    .line 915
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    mul-double/2addr v6, v10

    add-double/2addr v6, v8

    double-to-int v2, v6

    .line 917
    :cond_2
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .end local v0    # "obj1":Ljava/lang/Object;
    const/4 v6, 0x3

    invoke-virtual {v0, v6}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj2":Ljava/lang/Object;
    instance-of v6, v1, Ljava/lang/Number;

    if-eqz v6, :cond_3

    .line 918
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj2":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    mul-double/2addr v6, v10

    add-double/2addr v6, v8

    double-to-int v4, v6

    .line 920
    :cond_3
    new-instance v6, Lcom/cerience/reader/render/XYRect;

    sub-int v7, v2, v3

    add-int/lit8 v7, v7, 0x1

    sub-int v8, v4, v5

    add-int/lit8 v8, v8, 0x1

    invoke-direct {v6, v3, v5, v7, v8}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v6

    .line 922
    .end local v2    # "xMax":I
    .end local v3    # "xMin":I
    .end local v4    # "yMax":I
    .end local v5    # "yMin":I
    .restart local v0    # "obj1":Ljava/lang/Object;
    :cond_4
    new-instance v6, Ljava/lang/Exception;

    const-string v7, "Bad bounding box for annotation"

    invoke-direct {v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method public setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0
    .param p1, "refs"    # [Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 757
    return-void
.end method

.method public setAuthor(Ljava/lang/String;)V
    .locals 0
    .param p1, "author"    # Ljava/lang/String;

    .prologue
    .line 694
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->author:Ljava/lang/String;

    .line 695
    return-void
.end method

.method public setBorderWidth(F)V
    .locals 0
    .param p1, "newWidth"    # F

    .prologue
    .line 734
    return-void
.end method

.method public setContents(Ljava/lang/String;)V
    .locals 1
    .param p1, "newContents"    # Ljava/lang/String;

    .prologue
    .line 699
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->flags:I

    and-int/lit16 v0, v0, 0x200

    if-nez v0, :cond_1

    .line 700
    invoke-static {p1}, Lcom/cerience/reader/cpdf/PdfUtils;->decodeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->contents:Ljava/lang/String;

    .line 701
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->contents:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 702
    const-string v0, ""

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->contents:Ljava/lang/String;

    .line 703
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs()V

    .line 704
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDirty(Z)V

    .line 706
    :cond_1
    return-void
.end method

.method public setDevRect(Lcom/cerience/reader/render/XYRect;)V
    .locals 1
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 546
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->assignDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 547
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs()V

    .line 548
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDirty(Z)V

    .line 549
    return-void
.end method

.method public setDirty(Z)V
    .locals 1
    .param p1, "dirty"    # Z

    .prologue
    .line 456
    if-eqz p1, :cond_0

    .line 457
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    .line 458
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->markAnnotsModified()V

    .line 462
    :goto_0
    return-void

    .line 460
    :cond_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    and-int/lit8 v0, v0, -0x4

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->state:I

    goto :goto_0
.end method

.method public setFillColor(I)V
    .locals 0
    .param p1, "newColor"    # I

    .prologue
    .line 724
    return-void
.end method

.method public setFontRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0
    .param p1, "refs"    # [Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 771
    return-void
.end method

.method public setForeColor(I)V
    .locals 1
    .param p1, "newColor"    # I

    .prologue
    .line 719
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    .line 720
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->updateRenderObjsColor()V

    .line 721
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDirty(Z)V

    .line 722
    return-void
.end method

.method public setGroupNum(I)V
    .locals 0
    .param p1, "num"    # I

    .prologue
    .line 742
    iput p1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->groupNum:I

    .line 743
    return-void
.end method

.method public setModifiedDate(J)V
    .locals 1
    .param p1, "dateA"    # J

    .prologue
    .line 737
    iput-wide p1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->modifiedDate:J

    .line 738
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDirty(Z)V

    .line 739
    return-void
.end method

.method public setOpacity(I)V
    .locals 1
    .param p1, "newOpacity"    # I

    .prologue
    .line 727
    mul-int/lit8 v0, p1, 0x64

    div-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->opacity:I

    .line 728
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->updateRenderObjsColor()V

    .line 729
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDirty(Z)V

    .line 730
    return-void
.end method

.method public setRef(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/XRef;)V
    .locals 4
    .param p1, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "xrefA"    # Lcom/cerience/reader/pdf/XRef;

    .prologue
    .line 682
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ref:Lcom/cerience/reader/pdf/PDFRef;

    .line 683
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 684
    if-eqz p1, :cond_0

    .line 685
    new-instance v0, Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v2

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/cpdf/EncryptionContext;-><init>(Lcom/cerience/reader/pdf/XRef;II)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    .line 687
    :goto_0
    return-void

    .line 686
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    goto :goto_0
.end method

.method public setReflowRects(Ljava/util/Vector;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 559
    .local p1, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    return-void
.end method

.method public setSubject(Ljava/lang/String;)V
    .locals 1
    .param p1, "newSubject"    # Ljava/lang/String;

    .prologue
    .line 710
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->flags:I

    and-int/lit16 v0, v0, 0x200

    if-nez v0, :cond_1

    .line 711
    invoke-static {p1}, Lcom/cerience/reader/cpdf/PdfUtils;->decodeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subject:Ljava/lang/String;

    .line 712
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subject:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 713
    const-string v0, ""

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->subject:Ljava/lang/String;

    .line 714
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDirty(Z)V

    .line 716
    :cond_1
    return-void
.end method

.method protected updateRenderObjsColor()V
    .locals 7

    .prologue
    .line 823
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v3

    if-nez v3, :cond_0

    .line 824
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->removeAllElements()V

    .line 831
    :goto_0
    return-void

    .line 826
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v0

    .line 827
    .local v0, "objColor":I
    iget v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->opacity:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    div-double v1, v3, v5

    .line 829
    .local v1, "objOpacity":D
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->renderObjs:Ljava/util/Vector;

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->updateRenderObjsColor(Ljava/util/Vector;ID)V

    goto :goto_0
.end method

.method protected updateRenderObjsColor(Ljava/util/Vector;ID)V
    .locals 3
    .param p2, "color"    # I
    .param p3, "opacity"    # D
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;ID)V"
        }
    .end annotation

    .prologue
    .line 835
    .local p1, "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 843
    return-void

    .line 835
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/RenderObj;

    .line 836
    .local v0, "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v2, v0, Lcom/cerience/reader/render/GroupObj;

    if-eqz v2, :cond_2

    .line 837
    check-cast v0, Lcom/cerience/reader/render/GroupObj;

    .end local v0    # "obj":Lcom/cerience/reader/render/RenderObj;
    iget-object v2, v0, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    invoke-virtual {p0, v2, p2, p3, p4}, Lcom/cerience/reader/cpdf/PdfAnnot;->updateRenderObjsColor(Ljava/util/Vector;ID)V

    goto :goto_0

    .line 838
    .restart local v0    # "obj":Lcom/cerience/reader/render/RenderObj;
    :cond_2
    instance-of v2, v0, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;

    if-nez v2, :cond_0

    .line 839
    iput p2, v0, Lcom/cerience/reader/render/RenderObj;->color:I

    .line 840
    invoke-virtual {v0, p3, p4}, Lcom/cerience/reader/render/RenderObj;->setFillOpacity(D)V

    goto :goto_0
.end method

.method protected userToDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 9
    .param p1, "userRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 575
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v0

    .line 576
    .local v0, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    invoke-virtual {v0, v4, v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 577
    .local v1, "pt1":Lcom/cerience/reader/render/XYPoint;
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    iget v6, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->pageNum:I

    invoke-virtual {v0, v4, v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v2

    .line 579
    .local v2, "pt2":Lcom/cerience/reader/render/XYPoint;
    new-instance v3, Lcom/cerience/reader/render/XYRect;

    iget v4, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v5, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v6, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v7, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v6, v7

    iget v7, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v8, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 580
    .local v3, "r":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    return-object v4
.end method

.method public write()[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 993
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 994
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 996
    .local v1, "dos":Ljava/io/DataOutputStream;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 997
    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->write(I)V

    .line 998
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 999
    const-string v2, " obj\n"

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1000
    const-string v2, "<<"

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1002
    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->writeDictEntries(Ljava/io/DataOutputStream;)V

    .line 1004
    const-string v2, ">>\n"

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1005
    const-string v2, "endobj\n"

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1030
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 1031
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V

    .line 1032
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 1033
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 1034
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2
.end method

.method protected writeDictEntries(Ljava/io/DataOutputStream;)V
    .locals 6
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1038
    const-string v2, "/Type/Annot"

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1041
    const-string v2, "/Subtype/"

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1042
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getSubtypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1045
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 1046
    .local v1, "userRect":Lcom/cerience/reader/render/XYRect;
    const-string v2, "/Rect"

    invoke-virtual {p0, p1, v2, v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->writeRect(Ljava/io/DataOutputStream;Ljava/lang/String;Lcom/cerience/reader/render/XYRect;)V

    .line 1048
    iget-wide v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->modifiedDate:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    .line 1049
    const-string v2, "/M"

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1050
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-wide v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->modifiedDate:J

    invoke-virtual {v2, v3, v4, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfLongDate(JLjava/io/DataOutput;)V

    .line 1052
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotName:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 1053
    const-string v2, "/NM"

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1054
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotName:Ljava/lang/String;

    invoke-virtual {v2, v3, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 1056
    :cond_1
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->writeForeColor(Ljava/io/DataOutputStream;)V

    .line 1057
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->writeFillColor(Ljava/io/DataOutputStream;)V

    .line 1058
    iget v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->flags:I

    if-eqz v2, :cond_2

    .line 1059
    const-string v2, "/F "

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1060
    iget v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->flags:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1062
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getContents()Ljava/lang/String;

    move-result-object v0

    .line 1063
    .local v0, "text":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    .line 1064
    const-string v2, "/Contents"

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1065
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    invoke-virtual {v2, v0, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 1067
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->parentRef:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_4

    .line 1068
    const-string v2, "/P "

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1069
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->parentRef:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1071
    :cond_4
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->popupRef:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_5

    .line 1072
    const-string v2, "/Popup "

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1073
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->popupRef:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1075
    :cond_5
    return-void
.end method

.method protected writeFillColor(Ljava/io/DataOutputStream;)V
    .locals 0
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1129
    return-void
.end method

.method protected writeForeColor(Ljava/io/DataOutputStream;)V
    .locals 1
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1123
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1124
    const-string v0, "/C"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1125
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->toPDFString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1127
    :cond_0
    return-void
.end method

.method public writeModifiedObject(I)[B
    .locals 1
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1093
    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0
.end method

.method protected writeObjectHeader(Ljava/lang/StringBuffer;Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 1
    .param p1, "sb"    # Ljava/lang/StringBuffer;
    .param p2, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 1078
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 1079
    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1080
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 1081
    const-string v0, " obj\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1082
    return-void
.end method

.method protected writeRect(Ljava/io/DataOutputStream;Ljava/lang/String;Lcom/cerience/reader/render/XYRect;)V
    .locals 5
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "r"    # Lcom/cerience/reader/render/XYRect;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v4, 0x20

    const/16 v3, 0x64

    const/4 v2, 0x4

    .line 1110
    invoke-virtual {p1, p2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1111
    const/16 v0, 0x5b

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 1112
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1113
    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->write(I)V

    .line 1114
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1115
    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->write(I)V

    .line 1116
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1117
    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->write(I)V

    .line 1118
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1119
    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 1120
    return-void
.end method

.method protected writeRect(Ljava/lang/StringBuffer;Ljava/lang/String;Lcom/cerience/reader/render/XYRect;)V
    .locals 5
    .param p1, "sb"    # Ljava/lang/StringBuffer;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "r"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    const/16 v4, 0x20

    const/16 v3, 0x64

    const/4 v2, 0x4

    .line 1097
    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1098
    const/16 v0, 0x5b

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1099
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1100
    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1101
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1102
    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1103
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1104
    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1105
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1106
    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1107
    return-void
.end method

.method public writeSubObject(I)[B
    .locals 1
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1085
    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0
.end method
