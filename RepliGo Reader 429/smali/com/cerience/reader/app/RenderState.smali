.class public Lcom/cerience/reader/app/RenderState;
.super Ljava/lang/Object;
.source "RenderState.java"


# instance fields
.field public alignment:I

.field public bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

.field public docCancelled:Z

.field public docError:Z

.field public docLoaded:Z

.field public docPending:Z

.field public docTitle:Ljava/lang/String;

.field public fileItem:Lcom/cerience/reader/app/FileItem;

.field public horzScroll:Z

.field public layout:I

.field public location:Lcom/cerience/reader/blocker/Location;

.field public pageBlocked:Z

.field public pageFinished:Z

.field public pageLinkRected:Z

.field public pageLinkified:Z

.field public pageNum:I

.field public pageOptimized:Z

.field public password:Ljava/lang/String;

.field public pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field public ph:Lcom/cerience/reader/app/PDFHandler;

.field public rc:Lcom/cerience/reader/render/RenderContext;

.field public readMode:Z

.field public readingLevel:I

.field public readingLevels:[I

.field public rotation:I

.field public scroll:Lcom/cerience/reader/render/XYPoint;

.field public supportsEditing:Z

.field public supportsLongPressSelections:Z

.field public supportsResizableSelections:Z

.field public tempFile:Ljava/io/File;

.field public uri:Landroid/net/Uri;

.field public vertScroll:Z

.field public zoomLevel:I

.field public zoomLevels:[I


# direct methods
.method public constructor <init>(IZ)V
    .locals 5
    .param p1, "layoutA"    # I
    .param p2, "supportsEditingA"    # Z

    .prologue
    const/16 v4, 0xd

    const/4 v3, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Lcom/cerience/reader/blocker/Location;

    invoke-direct {v0}, Lcom/cerience/reader/blocker/Location;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    .line 60
    iput p1, p0, Lcom/cerience/reader/app/RenderState;->layout:I

    .line 61
    iput-boolean p2, p0, Lcom/cerience/reader/app/RenderState;->supportsEditing:Z

    .line 63
    iget-boolean v0, p0, Lcom/cerience/reader/app/RenderState;->supportsEditing:Z

    if-eqz v0, :cond_0

    .line 64
    iput-boolean v2, p0, Lcom/cerience/reader/app/RenderState;->supportsLongPressSelections:Z

    .line 65
    iput-boolean v2, p0, Lcom/cerience/reader/app/RenderState;->supportsResizableSelections:Z

    .line 68
    :cond_0
    iput v1, p0, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    .line 69
    iput-boolean v1, p0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    .line 70
    new-instance v0, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v0}, Lcom/cerience/reader/render/XYPoint;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 71
    iput v1, p0, Lcom/cerience/reader/app/RenderState;->rotation:I

    .line 72
    iput v3, p0, Lcom/cerience/reader/app/RenderState;->alignment:I

    .line 75
    new-array v0, v4, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/cerience/reader/app/RenderState;->readingLevels:[I

    .line 92
    const/16 v0, 0xe

    new-array v0, v0, [I

    .line 94
    const/16 v1, 0x9c4

    aput v1, v0, v2

    .line 95
    const/16 v1, 0xce4

    aput v1, v0, v3

    const/4 v1, 0x3

    .line 96
    const/16 v2, 0xfa0

    aput v2, v0, v1

    const/4 v1, 0x4

    .line 97
    const/16 v2, 0x1388

    aput v2, v0, v1

    const/4 v1, 0x5

    .line 98
    const/16 v2, 0x19c8

    aput v2, v0, v1

    const/4 v1, 0x6

    .line 99
    const/16 v2, 0x1d4c

    aput v2, v0, v1

    const/4 v1, 0x7

    .line 100
    const/16 v2, 0x2328

    aput v2, v0, v1

    const/16 v1, 0x8

    .line 101
    const/16 v2, 0x2710

    aput v2, v0, v1

    const/16 v1, 0x9

    .line 102
    const/16 v2, 0x30d4

    aput v2, v0, v1

    const/16 v1, 0xa

    .line 103
    const/16 v2, 0x3a98

    aput v2, v0, v1

    const/16 v1, 0xb

    .line 104
    const/16 v2, 0x4e20

    aput v2, v0, v1

    const/16 v1, 0xc

    .line 105
    const/16 v2, 0x7530

    aput v2, v0, v1

    .line 106
    const v1, 0x9c40

    aput v1, v0, v4

    .line 92
    iput-object v0, p0, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    .line 109
    iget-object v0, p0, Lcom/cerience/reader/app/RenderState;->readingLevels:[I

    iget-object v1, p0, Lcom/cerience/reader/app/RenderState;->readingLevels:[I

    array-length v1, v1

    add-int/lit8 v1, v1, 0x1

    div-int/lit8 v1, v1, 0x2

    aget v0, v0, v1

    iput v0, p0, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    .line 110
    return-void

    .line 75
    nop

    :array_0
    .array-data 4
        0x9c4
        0xce4
        0xfa0
        0x1388
        0x19c8
        0x1d4c
        0x2328
        0x2710
        0x30d4
        0x3a98
        0x4e20
        0x7530
        0x9c40
    .end array-data
.end method


# virtual methods
.method public getNumPages()I
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v0, :cond_0

    .line 114
    iget-object v0, p0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->getCachedNumPages()I

    move-result v0

    .line 115
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
