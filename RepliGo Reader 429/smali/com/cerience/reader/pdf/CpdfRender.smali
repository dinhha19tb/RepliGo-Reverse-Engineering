.class public Lcom/cerience/reader/pdf/CpdfRender;
.super Lcom/cerience/reader/pdf/CpdfInfo;
.source "CpdfRender.java"

# interfaces
.implements Lcom/cerience/reader/render/PDFObserver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;,
        Lcom/cerience/reader/pdf/CpdfRender$PageCache;,
        Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;,
        Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;,
        Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;
    }
.end annotation


# static fields
.field private static final BLOCKERCMD_BLOCKPAGE:I = 0x3

.field private static final BLOCKERCMD_SETPAGE:I = 0x2

.field private static final BLOCKERCMD_STOP:I = 0x1

.field private static final DEF_PAGEBITMAPSIZE:I = 0x1e8480

.field private static final DEF_PREVIEWBITMAPSIZE:I = 0x7a120

.field private static final DEF_THUMBNAILBITMAPSIZE:I = 0x9c4

.field private static final LOADERCMD_COLORMODE:I = 0x3

.field private static final LOADERCMD_LOADPAGE:I = 0x2

.field private static final LOADERCMD_STOP:I = 0x1

.field private static final LOADERCMD_THUMBNAILS:I = 0x4

.field private static final MAX_PAGES_TO_CACHE:I = 0xf

.field private static final PREVIEW_QUALITY:I = 0x50

.field private static final REFINERCMD_SETPAGE:I = 0x2

.field private static final REFINERCMD_SETZOOM:I = 0x3

.field private static final REFINERCMD_STOP:I = 0x1


# instance fields
.field private annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

.field public bBlockPageCancelled:Z

.field public bLoadPageCancelled:Z

.field public bRefinePageCancelled:Z

.field private bitmapCacheEnabled:Z

.field blockerThread:Ljava/lang/Thread;

.field private blockingPageNum:I

.field private colorMode:Lcom/cerience/reader/render/ColorMode;

.field private focusPageNum:I

.field private fontObjCache:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/cerience/reader/render/FontObj;",
            ">;>;"
        }
    .end annotation
.end field

.field private loadPageTextPdfObserver:Lcom/cerience/reader/render/PDFObserver;

.field private loadPageTextThread:Ljava/lang/Thread;

.field loaderThread:Ljava/lang/Thread;

.field private loadingPageNum:I

.field private loadingScreenHeight:I

.field private loadingScreenWidth:I

.field private maxPagesToCache:I

.field private numPages:I

.field private pageBitmapSize:I

.field private pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

.field private pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

.field private pageCacheSize:I

.field private pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

.field private pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

.field private parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

.field private pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

.field private previewBitmapSize:I

.field refinerThread:Ljava/lang/Thread;

.field private refiningPageNum:I

.field private renderLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

.field private reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

.field private reusedThumbnailBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

.field private savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

.field private savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

.field private savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

.field private savedPdfObserver:Lcom/cerience/reader/render/PDFObserver;

.field private thumbnailArray:[I

.field private thumbnailBitmapSize:I

.field private thumbnailCache:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private thumbnailIgnoreList:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private thumbnailsVisible:Z


# direct methods
.method public constructor <init>(IIIIZLcom/cerience/reader/render/ColorMode;)V
    .locals 3
    .param p1, "pageCacheSizeA"    # I
    .param p2, "maxPagesToCacheA"    # I
    .param p3, "previewBitmapSizeA"    # I
    .param p4, "pageBitmapSizeA"    # I
    .param p5, "bitmapCacheEnabledA"    # Z
    .param p6, "colorModeA"    # Lcom/cerience/reader/render/ColorMode;

    .prologue
    const/16 v2, 0xf

    const/4 v1, 0x0

    .line 174
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/CpdfInfo;-><init>(Ljava/lang/String;)V

    .line 85
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 106
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    .line 107
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    .line 108
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailIgnoreList:Ljava/util/Vector;

    .line 175
    iput p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCacheSize:I

    .line 176
    const/4 v0, 0x1

    if-lt p2, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->maxPagesToCache:I

    if-gt v0, v2, :cond_0

    .line 177
    iput p2, p0, Lcom/cerience/reader/pdf/CpdfRender;->maxPagesToCache:I

    .line 179
    :goto_0
    if-lez p3, :cond_1

    .line 180
    iput p3, p0, Lcom/cerience/reader/pdf/CpdfRender;->previewBitmapSize:I

    .line 182
    :goto_1
    if-lez p4, :cond_2

    .line 183
    iput p4, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBitmapSize:I

    .line 185
    :goto_2
    const/16 v0, 0x9c4

    iput v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailBitmapSize:I

    .line 186
    iput-boolean p5, p0, Lcom/cerience/reader/pdf/CpdfRender;->bitmapCacheEnabled:Z

    .line 187
    iput-object p6, p0, Lcom/cerience/reader/pdf/CpdfRender;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 188
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    .line 190
    new-instance v0, Lcom/cerience/reader/render/PageBitmapObj;

    invoke-direct {v0}, Lcom/cerience/reader/render/PageBitmapObj;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    .line 192
    new-instance v0, Lcom/cerience/reader/render/PageBitmapObj;

    invoke-direct {v0}, Lcom/cerience/reader/render/PageBitmapObj;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->reusedThumbnailBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    .line 194
    new-instance v0, Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/RenderOutputDev;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    .line 195
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    iput-object p0, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 196
    iput v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    .line 197
    return-void

    .line 178
    :cond_0
    iput v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->maxPagesToCache:I

    goto :goto_0

    .line 181
    :cond_1
    const v0, 0x7a120

    iput v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->previewBitmapSize:I

    goto :goto_1

    .line 184
    :cond_2
    const v0, 0x1e8480

    iput v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBitmapSize:I

    goto :goto_2
.end method

.method static synthetic access$0(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 86
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->numPages:I

    return v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/pdf/CpdfRender;I)Z
    .locals 1

    .prologue
    .line 346
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender;->isPausedPage(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$10(Lcom/cerience/reader/pdf/CpdfRender;I)V
    .locals 0

    .prologue
    .line 91
    iput p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingScreenWidth:I

    return-void
.end method

.method static synthetic access$11(Lcom/cerience/reader/pdf/CpdfRender;I)V
    .locals 0

    .prologue
    .line 92
    iput p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingScreenHeight:I

    return-void
.end method

.method static synthetic access$12(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 88
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    return v0
.end method

.method static synthetic access$13(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;
    .locals 1

    .prologue
    .line 101
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    return-object v0
.end method

.method static synthetic access$14(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 95
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCacheSize:I

    return v0
.end method

.method static synthetic access$15(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 96
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->maxPagesToCache:I

    return v0
.end method

.method static synthetic access$16(Lcom/cerience/reader/pdf/CpdfRender;I)V
    .locals 0

    .prologue
    .line 89
    iput p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    return-void
.end method

.method static synthetic access$17(Lcom/cerience/reader/pdf/CpdfRender;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 1

    .prologue
    .line 85
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object v0
.end method

.method static synthetic access$18(Lcom/cerience/reader/pdf/CpdfRender;III)V
    .locals 0

    .prologue
    .line 1709
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/pdf/CpdfRender;->loadPageObjs(III)V

    return-void
.end method

.method static synthetic access$19(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/PageBitmapObj;
    .locals 1

    .prologue
    .line 109
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->reusedThumbnailBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;
    .locals 1

    .prologue
    .line 120
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    return-object v0
.end method

.method static synthetic access$20(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 110
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailBitmapSize:I

    return v0
.end method

.method static synthetic access$21(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/render/ColorMode;
    .locals 1

    .prologue
    .line 116
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->colorMode:Lcom/cerience/reader/render/ColorMode;

    return-object v0
.end method

.method static synthetic access$22(Lcom/cerience/reader/pdf/CpdfRender;ILandroid/graphics/Bitmap;)V
    .locals 0

    .prologue
    .line 203
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/pdf/CpdfRender;->addThumbnailToCache(ILandroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$23(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 221
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->getNextThumbnail()I

    move-result v0

    return v0
.end method

.method static synthetic access$24(Lcom/cerience/reader/pdf/CpdfRender;IIIII)Z
    .locals 1

    .prologue
    .line 1792
    invoke-direct/range {p0 .. p5}, Lcom/cerience/reader/pdf/CpdfRender;->loadPageImages(IIIII)Z

    move-result v0

    return v0
.end method

.method static synthetic access$25(Lcom/cerience/reader/pdf/CpdfRender;I)V
    .locals 0

    .prologue
    .line 1819
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender;->loadPageLinks(I)V

    return-void
.end method

.method static synthetic access$26(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 97
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->previewBitmapSize:I

    return v0
.end method

.method static synthetic access$27(Lcom/cerience/reader/pdf/CpdfRender;I)V
    .locals 0

    .prologue
    .line 93
    iput p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->refiningPageNum:I

    return-void
.end method

.method static synthetic access$28(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 93
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refiningPageNum:I

    return v0
.end method

.method static synthetic access$29(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;
    .locals 1

    .prologue
    .line 128
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    return-object v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 91
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingScreenWidth:I

    return v0
.end method

.method static synthetic access$30(Lcom/cerience/reader/pdf/CpdfRender;I)V
    .locals 0

    .prologue
    .line 94
    iput p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockingPageNum:I

    return-void
.end method

.method static synthetic access$31(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 94
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockingPageNum:I

    return v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/pdf/CpdfRender;)I
    .locals 1

    .prologue
    .line 92
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingScreenHeight:I

    return v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/RenderOutputDev;
    .locals 1

    .prologue
    .line 84
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    return-object v0
.end method

.method static synthetic access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;
    .locals 1

    .prologue
    .line 124
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    return-object v0
.end method

.method static synthetic access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;
    .locals 1

    .prologue
    .line 87
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    return-object v0
.end method

.method static synthetic access$8(Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0

    .prologue
    .line 209
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->clearThumbnailCache()V

    return-void
.end method

.method static synthetic access$9(Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0

    .prologue
    .line 1047
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->clearGlyphCaches()V

    return-void
.end method

.method private addThumbnailToCache(ILandroid/graphics/Bitmap;)V
    .locals 3
    .param p1, "pageNum"    # I
    .param p2, "thumbnail"    # Landroid/graphics/Bitmap;

    .prologue
    .line 204
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    monitor-enter v1

    .line 205
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    monitor-exit v1

    .line 207
    return-void

    .line 204
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private clearGlyphCaches()V
    .locals 4

    .prologue
    .line 1048
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    if-eqz v3, :cond_1

    .line 1050
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    invoke-virtual {v3}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;>;"
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-nez v3, :cond_2

    .line 1058
    .end local v0    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;>;"
    :cond_1
    return-void

    .line 1051
    .restart local v0    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;>;"
    :cond_2
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    .line 1052
    .local v2, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;"
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/render/FontObj;

    .line 1053
    .local v1, "fontObj":Lcom/cerience/reader/render/FontObj;
    if-eqz v1, :cond_0

    .line 1054
    invoke-virtual {v1}, Lcom/cerience/reader/render/FontObj;->clearGlyphCache()V

    goto :goto_0
.end method

.method private clearThumbnailCache()V
    .locals 4

    .prologue
    .line 210
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    monitor-enter v3

    .line 211
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Landroid/graphics/Bitmap;>;"
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_1

    .line 217
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->clear()V

    .line 210
    monitor-exit v3

    .line 219
    return-void

    .line 212
    :cond_1
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 213
    .local v0, "bm":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 210
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    .end local v1    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Landroid/graphics/Bitmap;>;"
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method private getInverseCTM(I)[F
    .locals 12
    .param p1, "pageNum"    # I

    .prologue
    const/4 v11, 0x4

    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 1594
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v3, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getDefCTM(I)[F

    move-result-object v0

    .line 1595
    .local v0, "defCTM":[F
    const/high16 v3, 0x3f800000    # 1.0f

    aget v4, v0, v7

    aget v5, v0, v10

    mul-float/2addr v4, v5

    aget v5, v0, v8

    aget v6, v0, v9

    mul-float/2addr v5, v6

    sub-float/2addr v4, v5

    div-float v2, v3, v4

    .line 1596
    .local v2, "det":F
    const/4 v3, 0x6

    new-array v1, v3, [F

    .line 1597
    .local v1, "defICTM":[F
    aget v3, v0, v10

    mul-float/2addr v3, v2

    aput v3, v1, v7

    .line 1598
    aget v3, v0, v8

    neg-float v3, v3

    mul-float/2addr v3, v2

    aput v3, v1, v8

    .line 1599
    aget v3, v0, v9

    neg-float v3, v3

    mul-float/2addr v3, v2

    aput v3, v1, v9

    .line 1600
    aget v3, v0, v7

    mul-float/2addr v3, v2

    aput v3, v1, v10

    .line 1601
    aget v3, v0, v9

    const/4 v4, 0x5

    aget v4, v0, v4

    mul-float/2addr v3, v4

    aget v4, v0, v10

    aget v5, v0, v11

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    mul-float/2addr v3, v2

    aput v3, v1, v11

    .line 1602
    const/4 v3, 0x5

    aget v4, v0, v8

    aget v5, v0, v11

    mul-float/2addr v4, v5

    aget v5, v0, v7

    const/4 v6, 0x5

    aget v6, v0, v6

    mul-float/2addr v5, v6

    sub-float/2addr v4, v5

    mul-float/2addr v4, v2

    aput v4, v1, v3

    .line 1603
    return-object v1
.end method

.method private getNextThumbnail()I
    .locals 6

    .prologue
    .line 222
    const/4 v1, 0x0

    .line 223
    .local v1, "nextThumbnail":I
    iget-boolean v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailsVisible:Z

    if-eqz v3, :cond_0

    .line 224
    iget-object v4, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    monitor-enter v4

    .line 225
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    array-length v3, v3

    if-lt v0, v3, :cond_1

    .line 224
    :goto_1
    monitor-exit v4

    .line 236
    .end local v0    # "i":I
    :cond_0
    return v1

    .line 226
    .restart local v0    # "i":I
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    aget v2, v3, v0

    .line 227
    .local v2, "pageNum":I
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 228
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageError(I)Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailIgnoreList:Ljava/util/Vector;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 229
    move v1, v2

    .line 230
    goto :goto_1

    .line 225
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 224
    .end local v2    # "pageNum":I
    :catchall_0
    move-exception v3

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3
.end method

.method private isPausedPage(I)Z
    .locals 1
    .param p1, "pageNum"    # I

    .prologue
    .line 347
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v0, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->pageNum:I

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private loadPageImages(IIIII)Z
    .locals 16
    .param p1, "pageNumA"    # I
    .param p2, "userDPI"    # I
    .param p3, "devDPI"    # I
    .param p4, "screenWidth"    # I
    .param p5, "screenHeight"    # I

    .prologue
    .line 1793
    const/4 v14, 0x0

    .line 1794
    .local v14, "loadedAtLeastOneImage":Z
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getImageObjs(I)Ljava/util/Vector;

    move-result-object v13

    .line 1795
    .local v13, "imageObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/ImageObj;>;"
    invoke-virtual {v13}, Ljava/util/Vector;->size()I

    move-result v15

    .line 1798
    .local v15, "numImageObjs":I
    if-lez v15, :cond_0

    .line 1799
    const/4 v12, 0x0

    .line 1800
    .local v12, "imageCount":I
    const/4 v9, 0x0

    .line 1801
    .local v9, "startPercent":I
    invoke-virtual {v13}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v11

    .local v11, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/ImageObj;>;"
    :goto_0
    invoke-interface {v11}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1816
    .end local v9    # "startPercent":I
    .end local v11    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/ImageObj;>;"
    .end local v12    # "imageCount":I
    :cond_0
    return v14

    .line 1802
    .restart local v9    # "startPercent":I
    .restart local v11    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/ImageObj;>;"
    .restart local v12    # "imageCount":I
    :cond_1
    invoke-interface {v11}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/ImageObj;

    .line 1803
    .local v2, "imageObj":Lcom/cerience/reader/render/ImageObj;
    add-int/lit8 v1, v12, 0x1

    mul-int/lit8 v1, v1, 0x64

    div-int v10, v1, v15

    .line 1804
    .local v10, "stopPercent":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-object/from16 v3, p0

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    invoke-static/range {v1 .. v10}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->access$0(Lcom/cerience/reader/pdf/CpdfRender$PageCache;Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;IIIIIII)Z

    move-result v1

    .line 1805
    if-eqz v1, :cond_2

    .line 1806
    const/4 v14, 0x1

    .line 1808
    :cond_2
    const/16 v1, 0x8

    move-object/from16 v0, p0

    invoke-virtual {v0, v1, v10}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 1809
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/CpdfRender;->pdfCancelled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1812
    move v9, v10

    .line 1813
    add-int/lit8 v12, v12, 0x1

    goto :goto_0
.end method

.method private loadPageLinks(I)V
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 1822
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1823
    .local v0, "pageBlocker":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1824
    invoke-virtual {v0, p1, p0}, Lcom/cerience/reader/blocker/Blocker;->getPageLinks(ILcom/cerience/reader/render/PDFObserver;)V

    .line 1825
    const/16 v1, 0x11

    invoke-virtual {p0, v1, p1}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 1831
    .end local v0    # "pageBlocker":Lcom/cerience/reader/blocker/Blocker;
    :cond_0
    :goto_0
    return-void

    .line 1827
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private loadPageObjs(III)V
    .locals 21
    .param p1, "pageNumA"    # I
    .param p2, "hDPI"    # I
    .param p3, "vDPI"    # I

    .prologue
    .line 1710
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1712
    :try_start_0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-virtual/range {v1 .. v9}, Lcom/cerience/reader/pdf/PDFDoc;->displayPage(Lcom/cerience/reader/pdf/OutputDev;IIIIZZZ)V

    .line 1713
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    if-nez v3, :cond_2

    .line 1715
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move/from16 v0, p1

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getDrawWithBitmap(I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1716
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->getObjs()Ljava/util/Vector;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->getObjsSize()I

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageWidth()I

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageHeight()I

    move-result v5

    move/from16 v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setObjs(Ljava/util/Vector;IIII)V

    .line 1744
    :goto_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->getDefCTM()[F

    move-result-object v4

    move/from16 v0, p1

    invoke-virtual {v3, v4, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setDefCTM([FI)V

    .line 1747
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    move/from16 v0, p1

    invoke-virtual {v3, v0, v4}, Lcom/cerience/reader/cpdf/PdfAnnotList;->addPageAnnotObjs(ILcom/cerience/reader/cpdf/PdfForm;)V

    .line 1748
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->setObjs(Ljava/util/Vector;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1754
    :goto_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1756
    return-void

    .line 1719
    :cond_0
    :try_start_1
    new-instance v1, Lcom/cerience/reader/render/EncodedImage;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    invoke-virtual {v3}, Lcom/cerience/reader/render/PageBitmapObj;->getPageBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 1720
    const/16 v4, 0x50

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    invoke-virtual {v5}, Lcom/cerience/reader/render/PageBitmapObj;->getWidth()I

    move-result v5

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    invoke-virtual {v9}, Lcom/cerience/reader/render/PageBitmapObj;->getHeight()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x0

    .line 1719
    invoke-direct/range {v1 .. v9}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 1721
    .local v1, "pageEncImg":Lcom/cerience/reader/render/EncodedImage;
    new-instance v19, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1724
    .local v19, "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :try_start_2
    new-instance v6, Lcom/cerience/reader/pdf/GfxImageColorMap;

    const/16 v3, 0x8

    const/4 v4, 0x0

    move-object/from16 v0, v19

    invoke-direct {v6, v3, v4, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;-><init>(ILjava/lang/Object;Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1725
    .local v6, "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    new-instance v2, Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    invoke-virtual {v4}, Lcom/cerience/reader/render/PageBitmapObj;->getWidth()I

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    invoke-virtual {v5}, Lcom/cerience/reader/render/PageBitmapObj;->getHeight()I

    move-result v5

    .line 1726
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 1725
    invoke-direct/range {v2 .. v13}, Lcom/cerience/reader/pdf/EncImageObj;-><init>(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)V

    .line 1727
    .local v2, "pageEncImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    invoke-virtual {v2, v1}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 1728
    const/4 v3, 0x6

    new-array v12, v3, [I

    .line 1729
    .local v12, "ctm":[I
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageWidth()I

    move-result v4

    aput v4, v12, v3

    .line 1730
    const/4 v3, 0x3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageHeight()I

    move-result v4

    neg-int v4, v4

    aput v4, v12, v3

    .line 1731
    const/4 v3, 0x5

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageHeight()I

    move-result v4

    aput v4, v12, v3

    .line 1732
    new-instance v8, Lcom/cerience/reader/render/XYRect;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x64

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageHeight()I

    move-result v9

    div-int/lit8 v9, v9, 0x64

    invoke-direct {v8, v3, v4, v5, v9}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1733
    .local v8, "bbox":Lcom/cerience/reader/render/XYRect;
    new-instance v7, Lcom/cerience/reader/render/ImageObj;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v11, v2

    invoke-direct/range {v7 .. v15}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 1734
    .local v7, "imgObj":Lcom/cerience/reader/render/ImageObj;
    new-instance v14, Ljava/util/Vector;

    invoke-direct {v14}, Ljava/util/Vector;-><init>()V

    .line 1735
    .local v14, "newObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {v14, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1736
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    move/from16 v0, p1

    if-ne v0, v3, :cond_1

    const/4 v3, 0x1

    :goto_2
    const/4 v5, 0x0

    move/from16 v0, p1

    invoke-virtual {v4, v7, v0, v3, v5}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->addToCache(Lcom/cerience/reader/render/ImageObj;IZLcom/cerience/reader/render/PDFObserver;)V

    .line 1737
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    const/16 v15, 0x64

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageWidth()I

    move-result v16

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageHeight()I

    move-result v17

    move/from16 v18, p1

    invoke-virtual/range {v13 .. v18}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setObjs(Ljava/util/Vector;IIII)V
    :try_end_2
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    .line 1738
    .end local v2    # "pageEncImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v6    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .end local v7    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v8    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v12    # "ctm":[I
    .end local v14    # "newObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :catch_0
    move-exception v20

    .line 1740
    .local v20, "e":Lcom/cerience/reader/pdf/SyntaxException;
    :try_start_3
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/SyntaxException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_0

    .line 1753
    .end local v1    # "pageEncImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v19    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v20    # "e":Lcom/cerience/reader/pdf/SyntaxException;
    :catchall_0
    move-exception v3

    .line 1754
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1755
    throw v3

    .line 1736
    .restart local v1    # "pageEncImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "pageEncImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .restart local v6    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v7    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v8    # "bbox":Lcom/cerience/reader/render/XYRect;
    .restart local v12    # "ctm":[I
    .restart local v14    # "newObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v19    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_1
    const/4 v3, 0x0

    goto :goto_2

    .line 1750
    .end local v1    # "pageEncImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v2    # "pageEncImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v6    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .end local v7    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v8    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v12    # "ctm":[I
    .end local v14    # "newObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v19    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_2
    :try_start_4
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->setObjs(Ljava/util/Vector;)V

    .line 1751
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->setAnnotRenderObjs(Ljava/util/Vector;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_1
.end method

.method private makeBlocks(Ljava/util/Vector;IIZ)Lcom/cerience/reader/blocker/Blocker;
    .locals 22
    .param p2, "pageWidth"    # I
    .param p3, "pageHeight"    # I
    .param p4, "bTextOnly"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;IIZ)",
            "Lcom/cerience/reader/blocker/Blocker;"
        }
    .end annotation

    .prologue
    .line 1856
    .local p1, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    new-instance v11, Lcom/cerience/reader/blocker/Blocker;

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    invoke-direct {v11, v0, v1, v2}, Lcom/cerience/reader/blocker/Blocker;-><init>(Lcom/cerience/reader/pdf/CpdfRender;II)V

    .line 1859
    .local v11, "newBlocker":Lcom/cerience/reader/blocker/Blocker;
    const/4 v13, 0x0

    .line 1860
    .local v13, "numPaths":I
    const/4 v4, 0x0

    .line 1861
    .local v4, "depth":I
    const/16 v17, 0x0

    .line 1862
    .local v17, "specialBlockCount":I
    const/16 v18, 0x0

    .line 1863
    .local v18, "specialBlockNumber":I
    const/4 v3, 0x0

    .line 1864
    .local v3, "bSkip":Z
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/util/Vector;->size()I

    move-result v12

    .line 1865
    .local v12, "numObjs":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    if-lt v8, v12, :cond_0

    .line 1924
    move-object/from16 v0, p0

    invoke-virtual {v11, v0}, Lcom/cerience/reader/blocker/Blocker;->makeBlocks(Lcom/cerience/reader/render/PDFObserver;)V

    .line 1928
    .end local v8    # "i":I
    .end local v12    # "numObjs":I
    :goto_1
    return-object v11

    .line 1866
    .restart local v8    # "i":I
    .restart local v12    # "numObjs":I
    :cond_0
    move-object/from16 v0, p1

    invoke-virtual {v0, v8}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cerience/reader/render/RenderObj;

    .line 1867
    .local v14, "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v0, v14, Lcom/cerience/reader/render/TextObj;

    move/from16 v20, v0

    if-eqz v20, :cond_2

    .line 1868
    move-object v0, v14

    check-cast v0, Lcom/cerience/reader/render/TextObj;

    move-object/from16 v19, v0

    .line 1869
    .local v19, "textObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v19

    move/from16 v1, v18

    invoke-virtual {v11, v0, v1}, Lcom/cerience/reader/blocker/Blocker;->addTextObj(Lcom/cerience/reader/render/TextObj;I)V

    .line 1865
    .end local v19    # "textObj":Lcom/cerience/reader/render/TextObj;
    :cond_1
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 1870
    :cond_2
    instance-of v0, v14, Lcom/cerience/reader/render/PathObj;

    move/from16 v20, v0

    if-eqz v20, :cond_5

    .line 1871
    if-nez p4, :cond_4

    const/16 v20, 0x1f4

    move/from16 v0, v20

    if-lt v13, v0, :cond_3

    iget-object v0, v11, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v20

    const/16 v21, 0x1f4

    move/from16 v0, v20

    move/from16 v1, v21

    if-ge v0, v1, :cond_4

    .line 1872
    :cond_3
    move-object v0, v14

    check-cast v0, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v16, v0

    .line 1873
    .local v16, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v16

    move/from16 v1, v18

    invoke-virtual {v11, v0, v1}, Lcom/cerience/reader/blocker/Blocker;->addPath(Lcom/cerience/reader/render/PathObj;I)V

    .line 1875
    .end local v16    # "pathObj":Lcom/cerience/reader/render/PathObj;
    :cond_4
    add-int/lit8 v13, v13, 0x1

    .line 1876
    goto :goto_2

    :cond_5
    instance-of v0, v14, Lcom/cerience/reader/render/ImageObj;

    move/from16 v20, v0

    if-eqz v20, :cond_6

    .line 1877
    if-nez p4, :cond_1

    .line 1878
    move-object v0, v14

    check-cast v0, Lcom/cerience/reader/render/ImageObj;

    move-object v9, v0

    .line 1879
    .local v9, "imageObj":Lcom/cerience/reader/render/ImageObj;
    move/from16 v0, v18

    invoke-virtual {v11, v9, v0}, Lcom/cerience/reader/blocker/Blocker;->addImage(Lcom/cerience/reader/render/ImageObj;I)V

    goto :goto_2

    .line 1925
    .end local v8    # "i":I
    .end local v9    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v12    # "numObjs":I
    .end local v14    # "obj":Lcom/cerience/reader/render/RenderObj;
    :catch_0
    move-exception v5

    .line 1926
    .local v5, "e":Ljava/lang/Exception;
    const/4 v11, 0x0

    goto :goto_1

    .line 1881
    .end local v5    # "e":Ljava/lang/Exception;
    .restart local v8    # "i":I
    .restart local v12    # "numObjs":I
    .restart local v14    # "obj":Lcom/cerience/reader/render/RenderObj;
    :cond_6
    instance-of v0, v14, Lcom/cerience/reader/render/GroupObj;

    move/from16 v20, v0

    if-eqz v20, :cond_c

    .line 1883
    move-object v0, v14

    check-cast v0, Lcom/cerience/reader/render/GroupObj;

    move-object v7, v0

    .line 1884
    .local v7, "groupObj":Lcom/cerience/reader/render/GroupObj;
    iget-object v0, v7, Lcom/cerience/reader/render/GroupObj;->objs:Ljava/util/Vector;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v6

    .local v6, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_7
    :goto_3
    invoke-interface {v6}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v20

    if-eqz v20, :cond_1

    .line 1885
    invoke-interface {v6}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/render/RenderObj;

    .line 1886
    .local v15, "obj2":Lcom/cerience/reader/render/RenderObj;
    instance-of v0, v15, Lcom/cerience/reader/render/TextObj;

    move/from16 v20, v0

    if-eqz v20, :cond_8

    .line 1887
    check-cast v15, Lcom/cerience/reader/render/TextObj;

    .end local v15    # "obj2":Lcom/cerience/reader/render/RenderObj;
    move/from16 v0, v18

    invoke-virtual {v11, v15, v0}, Lcom/cerience/reader/blocker/Blocker;->addTextObj(Lcom/cerience/reader/render/TextObj;I)V

    goto :goto_3

    .line 1888
    .restart local v15    # "obj2":Lcom/cerience/reader/render/RenderObj;
    :cond_8
    instance-of v0, v15, Lcom/cerience/reader/render/PathObj;

    move/from16 v20, v0

    if-eqz v20, :cond_b

    .line 1889
    if-nez p4, :cond_a

    const/16 v20, 0x1f4

    move/from16 v0, v20

    if-lt v13, v0, :cond_9

    iget-object v0, v11, Lcom/cerience/reader/blocker/Blocker;->pathColls:Ljava/util/Vector;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v20

    const/16 v21, 0x1f4

    move/from16 v0, v20

    move/from16 v1, v21

    if-ge v0, v1, :cond_a

    .line 1890
    :cond_9
    move-object v0, v15

    check-cast v0, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v16, v0

    .line 1892
    .restart local v16    # "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/render/PathObj;->getBlendMode()I

    move-result v20

    if-nez v20, :cond_a

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/render/PathObj;->hasTransparency()Z

    move-result v20

    if-nez v20, :cond_a

    .line 1893
    move-object/from16 v0, v16

    move/from16 v1, v18

    invoke-virtual {v11, v0, v1}, Lcom/cerience/reader/blocker/Blocker;->addPath(Lcom/cerience/reader/render/PathObj;I)V

    .line 1896
    .end local v16    # "pathObj":Lcom/cerience/reader/render/PathObj;
    :cond_a
    add-int/lit8 v13, v13, 0x1

    .line 1897
    goto :goto_3

    :cond_b
    instance-of v0, v15, Lcom/cerience/reader/render/ImageObj;

    move/from16 v20, v0

    if-eqz v20, :cond_7

    .line 1898
    if-nez p4, :cond_7

    .line 1899
    move-object v0, v15

    check-cast v0, Lcom/cerience/reader/render/ImageObj;

    move-object v9, v0

    .line 1901
    .restart local v9    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual {v9}, Lcom/cerience/reader/render/ImageObj;->getBlendMode()I

    move-result v20

    if-nez v20, :cond_7

    invoke-virtual {v9}, Lcom/cerience/reader/render/ImageObj;->hasTransparency()Z

    move-result v20

    if-nez v20, :cond_7

    .line 1902
    move/from16 v0, v18

    invoke-virtual {v11, v9, v0}, Lcom/cerience/reader/blocker/Blocker;->addImage(Lcom/cerience/reader/render/ImageObj;I)V

    goto :goto_3

    .line 1907
    .end local v6    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v7    # "groupObj":Lcom/cerience/reader/render/GroupObj;
    .end local v9    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v15    # "obj2":Lcom/cerience/reader/render/RenderObj;
    :cond_c
    instance-of v0, v14, Lcom/cerience/reader/render/MarkObj;

    move/from16 v20, v0

    if-eqz v20, :cond_1

    .line 1908
    move-object v0, v14

    check-cast v0, Lcom/cerience/reader/render/MarkObj;

    move-object v10, v0

    .line 1909
    .local v10, "mo":Lcom/cerience/reader/render/MarkObj;
    iget-boolean v0, v10, Lcom/cerience/reader/render/MarkObj;->bFormStart:Z

    move/from16 v20, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v20, :cond_d

    .line 1910
    add-int/lit8 v4, v4, 0x1

    .line 1911
    const/16 v20, 0x1

    move/from16 v0, v20

    if-ne v4, v0, :cond_1

    .line 1912
    add-int/lit8 v17, v17, 0x1

    .line 1913
    move/from16 v18, v17

    .line 1915
    goto/16 :goto_2

    .line 1917
    :cond_d
    const/16 v20, 0x1

    move/from16 v0, v20

    if-ne v4, v0, :cond_e

    .line 1918
    const/16 v18, 0x0

    .line 1920
    :cond_e
    add-int/lit8 v4, v4, -0x1

    goto/16 :goto_2
.end method

.method private setNewBlockerCmd(IIZ)V
    .locals 3
    .param p1, "commandA"    # I
    .param p2, "pageNumA"    # I
    .param p3, "bReadModeA"    # Z

    .prologue
    const/4 v1, 0x1

    .line 952
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    if-eq p1, v1, :cond_0

    .line 953
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->startBlockerThread()V

    .line 957
    :cond_0
    if-ne p1, v1, :cond_2

    .line 958
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->bBlockPageCancelled:Z

    .line 968
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    monitor-enter v1

    .line 969
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->bNewCommand:Z

    .line 970
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iput p1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->command:I

    .line 971
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iput p2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->pageNum:I

    .line 972
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iput-boolean p3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->bReadMode:Z

    .line 973
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 968
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 975
    return-void

    .line 959
    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 960
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockingPageNum:I

    if-eq p2, v0, :cond_1

    .line 961
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->bBlockPageCancelled:Z

    goto :goto_0

    .line 963
    :cond_3
    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 964
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockingPageNum:I

    if-eq p2, v0, :cond_1

    .line 965
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->bBlockPageCancelled:Z

    goto :goto_0

    .line 968
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private setNewLoaderCmd(IIIIIIIIZZ)V
    .locals 3
    .param p1, "commandA"    # I
    .param p2, "pageNumA"    # I
    .param p3, "hUserDPIA"    # I
    .param p4, "vUserDPIA"    # I
    .param p5, "hDevDPIA"    # I
    .param p6, "vDevDPIA"    # I
    .param p7, "screenWidthA"    # I
    .param p8, "screenHeightA"    # I
    .param p9, "bReadModeA"    # Z
    .param p10, "bBlockPageA"    # Z

    .prologue
    const/4 v2, 0x1

    .line 719
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    if-eq p1, v2, :cond_0

    .line 720
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->startLoaderThread()V

    .line 725
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_4

    .line 726
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    if-eq p2, v0, :cond_1

    .line 727
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v0

    if-nez v0, :cond_2

    .line 728
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    .line 740
    :cond_1
    :goto_0
    iput p2, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    .line 741
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    monitor-enter v1

    .line 742
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bNewCommand:Z

    .line 743
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput p1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->command:I

    .line 744
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput p2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->pageNum:I

    .line 745
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput p3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hUserDPI:I

    .line 746
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput p4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vUserDPI:I

    .line 747
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput p5, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hDevDPI:I

    .line 748
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput p6, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vDevDPI:I

    .line 749
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput p7, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenWidth:I

    .line 750
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput p8, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenHeight:I

    .line 751
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput-boolean p9, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bReadMode:Z

    .line 752
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iput-boolean p10, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bBlockPage:Z

    .line 753
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 741
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 755
    return-void

    .line 729
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    if-nez v0, :cond_3

    if-eqz p10, :cond_3

    .line 730
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    goto :goto_0

    .line 731
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getDrawWithBitmap(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 732
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    goto :goto_0

    .line 735
    :cond_4
    if-ne p1, v2, :cond_5

    .line 736
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    goto :goto_0

    .line 737
    :cond_5
    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 738
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    goto :goto_0

    .line 741
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private setNewRefinerCmd(IIIIIIIIZ)V
    .locals 3
    .param p1, "commandA"    # I
    .param p2, "pageNumA"    # I
    .param p3, "hUserDPIA"    # I
    .param p4, "vUserDPIA"    # I
    .param p5, "hDevDPIA"    # I
    .param p6, "vDevDPIA"    # I
    .param p7, "screenWidthA"    # I
    .param p8, "screenHeightA"    # I
    .param p9, "bReadModeA"    # Z

    .prologue
    const/4 v1, 0x1

    .line 841
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    if-eq p1, v1, :cond_0

    .line 842
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->startRefinerThread()V

    .line 846
    :cond_0
    if-ne p1, v1, :cond_2

    .line 847
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->bRefinePageCancelled:Z

    .line 857
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    monitor-enter v1

    .line 858
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->bNewCommand:Z

    .line 859
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iput p1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->command:I

    .line 860
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iput p2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->pageNum:I

    .line 861
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iput p3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hUserDPI:I

    .line 862
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iput p4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->vUserDPI:I

    .line 863
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iput p5, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hDevDPI:I

    .line 864
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iput p6, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->vDevDPI:I

    .line 865
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iput p7, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenWidth:I

    .line 866
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iput p8, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenHeight:I

    .line 867
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iput-boolean p9, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->bReadMode:Z

    .line 868
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 857
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 871
    return-void

    .line 848
    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 849
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refiningPageNum:I

    if-eq p2, v0, :cond_1

    .line 850
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->bRefinePageCancelled:Z

    goto :goto_0

    .line 852
    :cond_3
    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 853
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refiningPageNum:I

    if-eq p2, v0, :cond_1

    .line 854
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->bRefinePageCancelled:Z

    goto :goto_0

    .line 857
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private startBlockerThread()V
    .locals 2

    .prologue
    .line 886
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;-><init>(Lcom/cerience/reader/pdf/CpdfRender;Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    .line 887
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$3;

    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/CpdfRender$3;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    .line 946
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 947
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 948
    return-void
.end method

.method private startLoaderThread()V
    .locals 2

    .prologue
    .line 423
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;-><init>(Lcom/cerience/reader/pdf/CpdfRender;Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    .line 424
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$1;

    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/CpdfRender$1;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    .line 710
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 711
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 712
    return-void
.end method

.method private startRefinerThread()V
    .locals 2

    .prologue
    .line 770
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;-><init>(Lcom/cerience/reader/pdf/CpdfRender;Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    .line 771
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$2;

    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/CpdfRender$2;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    .line 832
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 833
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 834
    return-void
.end method

.method private stopBlockerThread()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 998
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 999
    const/4 v0, 0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/cerience/reader/pdf/CpdfRender;->setNewBlockerCmd(IIZ)V

    .line 1001
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1003
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    .line 1005
    :cond_0
    return-void

    .line 1002
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private stopLoaderThread()V
    .locals 11

    .prologue
    const/4 v2, 0x0

    .line 759
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 760
    const/4 v1, 0x1

    move-object v0, p0

    move v3, v2

    move v4, v2

    move v5, v2

    move v6, v2

    move v7, v2

    move v8, v2

    move v9, v2

    move v10, v2

    invoke-direct/range {v0 .. v10}, Lcom/cerience/reader/pdf/CpdfRender;->setNewLoaderCmd(IIIIIIIIZZ)V

    .line 762
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 764
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    .line 766
    :cond_0
    return-void

    .line 763
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private stopRefinerThread()V
    .locals 10

    .prologue
    const/4 v2, 0x0

    .line 875
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 876
    const/4 v1, 0x1

    move-object v0, p0

    move v3, v2

    move v4, v2

    move v5, v2

    move v6, v2

    move v7, v2

    move v8, v2

    move v9, v2

    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/pdf/CpdfRender;->setNewRefinerCmd(IIIIIIIIZ)V

    .line 878
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 880
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    .line 882
    :cond_0
    return-void

    .line 879
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private thumbnailStateChanged()V
    .locals 11

    .prologue
    .line 329
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    if-eqz v0, :cond_0

    .line 331
    const/4 v1, 0x4

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->pageNum:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hUserDPI:I

    .line 332
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vUserDPI:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v5, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hDevDPI:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v6, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vDevDPI:I

    .line 333
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v7, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenWidth:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v8, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenHeight:I

    .line 334
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-boolean v9, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bReadMode:Z

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-boolean v10, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bBlockPage:Z

    move-object v0, p0

    .line 331
    invoke-direct/range {v0 .. v10}, Lcom/cerience/reader/pdf/CpdfRender;->setNewLoaderCmd(IIIIIIIIZZ)V

    .line 336
    :cond_0
    return-void
.end method


# virtual methods
.method public addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V
    .locals 4
    .param p1, "imageObj"    # Lcom/cerience/reader/render/ImageObj;
    .param p2, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 1227
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getDrawWithBitmap(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1228
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    iget v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    iget v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    if-ne v0, v3, :cond_1

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {v1, p1, v2, v0, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->addToCache(Lcom/cerience/reader/render/ImageObj;IZLcom/cerience/reader/render/PDFObserver;)V

    .line 1230
    :cond_0
    return-void

    .line 1228
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public allowAnnotationEdits()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 1333
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v1, :cond_0

    .line 1334
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 1336
    :cond_0
    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1338
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/PDFDoc;->okToAddNotes(Z)Z

    move-result v0

    goto :goto_0
.end method

.method public allowFormFieldEdits()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 1342
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v1, :cond_0

    .line 1343
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 1345
    :cond_0
    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1349
    :cond_1
    :goto_0
    return v0

    .line 1347
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CpdfRender;->isUnsupportedXfa()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1349
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/PDFDoc;->okToFillForms(Z)Z

    move-result v0

    goto :goto_0
.end method

.method public blockPdfPage(IZ)V
    .locals 1
    .param p1, "curPageNumA"    # I
    .param p2, "bReadModeA"    # Z

    .prologue
    .line 1703
    const/4 v0, 0x3

    invoke-direct {p0, v0, p1, p2}, Lcom/cerience/reader/pdf/CpdfRender;->setNewBlockerCmd(IIZ)V

    .line 1704
    return-void
.end method

.method public cleanImageCache(I)V
    .locals 2
    .param p1, "pageNumA"    # I

    .prologue
    .line 1788
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getImageObjs(I)Ljava/util/Vector;

    move-result-object v0

    .line 1789
    .local v0, "imageObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/ImageObj;>;"
    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    .line 1790
    return-void
.end method

.method public cleanObjCache()V
    .locals 7

    .prologue
    .line 1278
    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/XRef;->getObjCache()Ljava/util/Hashtable;

    move-result-object v3

    .line 1279
    .local v3, "objCache":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    invoke-virtual {v3}, Ljava/util/Hashtable;->entrySet()Ljava/util/Set;

    move-result-object v5

    .line 1280
    .local v5, "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1281
    .local v1, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 1291
    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/XRef;->colorMapCacheClear()V

    .line 1292
    return-void

    .line 1282
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1283
    .local v0, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    .line 1284
    .local v4, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;"
    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    .line 1285
    .local v2, "obj":Ljava/lang/Object;
    if-eqz v2, :cond_0

    .line 1286
    instance-of v6, v2, Lcom/cerience/reader/pdf/PDFStream;

    if-nez v6, :cond_2

    instance-of v6, v2, Lcom/cerience/reader/pdf/GfxColorSpace;

    if-eqz v6, :cond_0

    .line 1287
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0
.end method

.method public clearFontObjCache()V
    .locals 1

    .prologue
    .line 1040
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    if-eqz v0, :cond_0

    .line 1041
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->clearGlyphCaches()V

    .line 1042
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 1043
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    .line 1045
    :cond_0
    return-void
.end method

.method public close()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1008
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->stopLoaderThread()V

    .line 1009
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->stopRefinerThread()V

    .line 1010
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->stopBlockerThread()V

    .line 1012
    invoke-super {p0}, Lcom/cerience/reader/pdf/CpdfInfo;->close()V

    .line 1014
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CpdfRender;->clearFontObjCache()V

    .line 1017
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    if-eqz v0, :cond_0

    .line 1018
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearPages()V

    .line 1021
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    if-eqz v0, :cond_1

    .line 1022
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->clear()V

    .line 1025
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    if-eqz v0, :cond_2

    .line 1026
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->close()V

    .line 1027
    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    .line 1030
    :cond_2
    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    .line 1031
    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 1032
    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    .line 1033
    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    .line 1034
    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    .line 1035
    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    .line 1036
    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    .line 1037
    return-void
.end method

.method public cvtDevToScaledUser(III)Lcom/cerience/reader/render/XYPoint;
    .locals 8
    .param p1, "dx"    # I
    .param p2, "dy"    # I
    .param p3, "pageNum"    # I

    .prologue
    const/high16 v7, 0x42c80000    # 100.0f

    .line 1577
    invoke-direct {p0, p3}, Lcom/cerience/reader/pdf/CpdfRender;->getInverseCTM(I)[F

    move-result-object v0

    .line 1578
    .local v0, "defICTM":[F
    int-to-float v1, p1

    .line 1579
    .local v1, "fx":F
    int-to-float v2, p2

    .line 1580
    .local v2, "fy":F
    const/4 v5, 0x0

    aget v5, v0, v5

    mul-float/2addr v5, v1

    const/4 v6, 0x2

    aget v6, v0, v6

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    const/4 v6, 0x4

    aget v6, v0, v6

    add-float v3, v5, v6

    .line 1581
    .local v3, "x":F
    const/4 v5, 0x1

    aget v5, v0, v5

    mul-float/2addr v5, v1

    const/4 v6, 0x3

    aget v6, v0, v6

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    const/4 v6, 0x5

    aget v6, v0, v6

    add-float v4, v5, v6

    .line 1582
    .local v4, "y":F
    new-instance v5, Lcom/cerience/reader/render/XYPoint;

    mul-float v6, v3, v7

    float-to-int v6, v6

    mul-float/2addr v7, v4

    float-to-int v7, v7

    invoke-direct {v5, v6, v7}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    return-object v5
.end method

.method public cvtDevToUserF(FFI)Landroid/graphics/PointF;
    .locals 5
    .param p1, "ux"    # F
    .param p2, "uy"    # F
    .param p3, "pageNum"    # I

    .prologue
    .line 1571
    invoke-direct {p0, p3}, Lcom/cerience/reader/pdf/CpdfRender;->getInverseCTM(I)[F

    move-result-object v0

    .line 1572
    .local v0, "defICTM":[F
    new-instance v1, Landroid/graphics/PointF;

    const/4 v2, 0x0

    aget v2, v0, v2

    mul-float/2addr v2, p1

    const/4 v3, 0x2

    aget v3, v0, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v0, v3

    add-float/2addr v2, v3

    .line 1573
    const/4 v3, 0x1

    aget v3, v0, v3

    mul-float/2addr v3, p1

    const/4 v4, 0x3

    aget v4, v0, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v0, v4

    add-float/2addr v3, v4

    .line 1572
    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v1
.end method

.method public cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;
    .locals 8
    .param p1, "ux"    # I
    .param p2, "uy"    # I
    .param p3, "pageNum"    # I

    .prologue
    const/high16 v4, 0x42c80000    # 100.0f

    const/high16 v7, 0x3f000000    # 0.5f

    .line 1586
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v3, p3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getDefCTM(I)[F

    move-result-object v0

    .line 1587
    .local v0, "defCTM":[F
    int-to-float v3, p1

    div-float v1, v3, v4

    .line 1588
    .local v1, "fx":F
    int-to-float v3, p2

    div-float v2, v3, v4

    .line 1589
    .local v2, "fy":F
    new-instance v3, Lcom/cerience/reader/render/XYPoint;

    const/4 v4, 0x0

    aget v4, v0, v4

    mul-float/2addr v4, v1

    const/4 v5, 0x2

    aget v5, v0, v5

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    const/4 v5, 0x4

    aget v5, v0, v5

    add-float/2addr v4, v5

    add-float/2addr v4, v7

    float-to-int v4, v4

    .line 1590
    const/4 v5, 0x1

    aget v5, v0, v5

    mul-float/2addr v5, v1

    const/4 v6, 0x3

    aget v6, v0, v6

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    const/4 v6, 0x5

    aget v6, v0, v6

    add-float/2addr v5, v6

    add-float/2addr v5, v7

    float-to-int v5, v5

    .line 1589
    invoke-direct {v3, v4, v5}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    return-object v3
.end method

.method public cvtUserToDev(FFI)Lcom/cerience/reader/render/XYPoint;
    .locals 7
    .param p1, "ux"    # F
    .param p2, "uy"    # F
    .param p3, "pageNum"    # I

    .prologue
    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    .line 1559
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getDefCTM(I)[F

    move-result-object v0

    .line 1560
    .local v0, "defCTM":[F
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    const/4 v2, 0x0

    aget v2, v0, v2

    mul-float/2addr v2, p1

    const/4 v3, 0x2

    aget v3, v0, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v0, v3

    add-float/2addr v2, v3

    float-to-double v2, v2

    add-double/2addr v2, v5

    double-to-int v2, v2

    .line 1561
    const/4 v3, 0x1

    aget v3, v0, v3

    mul-float/2addr v3, p1

    const/4 v4, 0x3

    aget v4, v0, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v0, v4

    add-float/2addr v3, v4

    float-to-double v3, v3

    add-double/2addr v3, v5

    double-to-int v3, v3

    .line 1560
    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    return-object v1
.end method

.method public cvtUserToDevF(FFI)Landroid/graphics/PointF;
    .locals 5
    .param p1, "ux"    # F
    .param p2, "uy"    # F
    .param p3, "pageNum"    # I

    .prologue
    .line 1565
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getDefCTM(I)[F

    move-result-object v0

    .line 1566
    .local v0, "defCTM":[F
    new-instance v1, Landroid/graphics/PointF;

    const/4 v2, 0x0

    aget v2, v0, v2

    mul-float/2addr v2, p1

    const/4 v3, 0x2

    aget v3, v0, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v0, v3

    add-float/2addr v2, v3

    .line 1567
    const/4 v3, 0x1

    aget v3, v0, v3

    mul-float/2addr v3, p1

    const/4 v4, 0x3

    aget v4, v0, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v0, v4

    add-float/2addr v3, v4

    .line 1566
    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v1
.end method

.method public enableAnnotations(Z)V
    .locals 0
    .param p1, "enable"    # Z

    .prologue
    .line 1382
    invoke-static {p1}, Lcom/cerience/reader/cpdf/PdfAnnotList;->setEnabled(Z)V

    .line 1383
    return-void
.end method

.method public enableLinks(Z)V
    .locals 0
    .param p1, "enable"    # Z

    .prologue
    .line 1378
    invoke-static {p1}, Lcom/cerience/reader/blocker/Blocker;->setLinksEnabled(Z)V

    .line 1379
    return-void
.end method

.method public findDest(Ljava/lang/String;)Lcom/cerience/reader/pdf/LinkDest;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 1248
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PDFDoc;->findDest(Ljava/lang/String;)Lcom/cerience/reader/pdf/LinkDest;

    move-result-object v0

    return-object v0
.end method

.method public findPage(Lcom/cerience/reader/pdf/PDFRef;)I
    .locals 1
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 1252
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PDFDoc;->findPage(Lcom/cerience/reader/pdf/PDFRef;)I

    move-result v0

    return v0
.end method

.method public fontObjCacheGet(I)Lcom/cerience/reader/render/FontObj;
    .locals 4
    .param p1, "key"    # I

    .prologue
    .line 1061
    const/4 v0, 0x0

    .line 1062
    .local v0, "obj":Lcom/cerience/reader/render/FontObj;
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 1063
    .local v1, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;"
    if-eqz v1, :cond_0

    .line 1064
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "obj":Lcom/cerience/reader/render/FontObj;
    check-cast v0, Lcom/cerience/reader/render/FontObj;

    .line 1066
    .restart local v0    # "obj":Lcom/cerience/reader/render/FontObj;
    :cond_0
    return-object v0
.end method

.method public fontObjCacheGet(Ljava/lang/String;)Lcom/cerience/reader/render/FontObj;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 1070
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    invoke-virtual {v3}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 1076
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 1070
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 1071
    .local v1, "obj":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;"
    move-object v2, v1

    .line 1072
    .local v2, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;"
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/FontObj;

    .line 1073
    .local v0, "fontObj":Lcom/cerience/reader/render/FontObj;
    if-eqz v0, :cond_0

    iget-object v4, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    if-eqz v4, :cond_0

    iget-object v4, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxFont;->rsrcName:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0
.end method

.method public fontObjCacheGetAll()Ljava/util/Vector;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/FontObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1080
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    .line 1081
    .local v1, "fontObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/FontObj;>;"
    iget-object v4, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    invoke-virtual {v4}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    .line 1087
    return-object v1

    .line 1081
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    .line 1082
    .local v2, "obj":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;"
    move-object v3, v2

    .line 1083
    .local v3, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;"
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/FontObj;

    .line 1084
    .local v0, "fontObj":Lcom/cerience/reader/render/FontObj;
    if-eqz v0, :cond_0

    .line 1085
    invoke-virtual {v1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public fontObjCachePut(ILcom/cerience/reader/render/FontObj;)V
    .locals 3
    .param p1, "key"    # I
    .param p2, "obj"    # Lcom/cerience/reader/render/FontObj;

    .prologue
    .line 1091
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 1092
    .local v0, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/cerience/reader/render/FontObj;>;"
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCache:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1093
    return-void
.end method

.method public getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;
    .locals 1

    .prologue
    .line 1096
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    return-object v0
.end method

.method public getBlockObjFromPoint(Landroid/graphics/Point;ZI)Lcom/cerience/reader/blocker/BlockObj;
    .locals 2
    .param p1, "pt"    # Landroid/graphics/Point;
    .param p2, "readMode"    # Z
    .param p3, "pageNum"    # I

    .prologue
    .line 1495
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1496
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1497
    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->getBlockObjFromPoint(Landroid/graphics/Point;Z)Lcom/cerience/reader/blocker/BlockObj;

    move-result-object v1

    .line 1499
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getBlocker(I)Lcom/cerience/reader/blocker/Blocker;
    .locals 1
    .param p1, "pageNum"    # I

    .prologue
    .line 1434
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    return-object v0
.end method

.method public getCachedNumPages()I
    .locals 1

    .prologue
    .line 1104
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->numPages:I

    return v0
.end method

.method public getColorMode()Lcom/cerience/reader/render/ColorMode;
    .locals 1

    .prologue
    .line 1211
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->colorMode:Lcom/cerience/reader/render/ColorMode;

    return-object v0
.end method

.method public getDrawWithBitmap(I)Z
    .locals 1
    .param p1, "pageNumA"    # I

    .prologue
    .line 1145
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getDrawWithBitmap(I)Z

    move-result v0

    return v0
.end method

.method public getFileSize()J
    .locals 2

    .prologue
    .line 1303
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getForm()Lcom/cerience/reader/cpdf/PdfForm;
    .locals 1

    .prologue
    .line 1100
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    return-object v0
.end method

.method public getImageBlockObjFromPoint(Landroid/graphics/Point;ZI)Lcom/cerience/reader/blocker/BlockObj;
    .locals 2
    .param p1, "pt"    # Landroid/graphics/Point;
    .param p2, "readMode"    # Z
    .param p3, "pageNum"    # I

    .prologue
    .line 1503
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1504
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1505
    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->getImageBlockObjFromPoint(Landroid/graphics/Point;Z)Lcom/cerience/reader/blocker/BlockObj;

    move-result-object v1

    .line 1507
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getInfoStringNF(Ljava/lang/String;)Ljava/lang/Object;
    .locals 9
    .param p1, "field"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x0

    .line 1397
    iget-object v7, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v7, :cond_0

    .line 1398
    new-instance v6, Ljava/lang/NullPointerException;

    invoke-direct {v6}, Ljava/lang/NullPointerException;-><init>()V

    throw v6

    .line 1400
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFDoc;->getDocInfo()Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj":Ljava/lang/Object;
    instance-of v7, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v7, :cond_2

    move-object v5, v6

    .line 1422
    :cond_1
    :goto_0
    return-object v5

    :cond_2
    move-object v1, v2

    .line 1403
    check-cast v1, Lcom/cerience/reader/pdf/PDFDict;

    .line 1404
    .local v1, "info":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 1405
    .local v5, "val":Ljava/lang/Object;
    instance-of v7, v5, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v7, :cond_6

    .line 1406
    check-cast v5, Lcom/cerience/reader/pdf/PDFString;

    .end local v5    # "val":Ljava/lang/Object;
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    .line 1407
    .local v3, "s":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    .line 1408
    .local v4, "sBuf":Ljava/lang/StringBuffer;
    const-string v6, "\u00fe\u00ff"

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 1409
    const/4 v0, 0x2

    .local v0, "i":I
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-lt v0, v6, :cond_4

    .line 1418
    :cond_3
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 1410
    :cond_4
    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    .line 1411
    add-int/lit8 v7, v0, 0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    int-to-char v6, v6

    .line 1410
    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1409
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    .line 1414
    .end local v0    # "i":I
    :cond_5
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v0, v6, :cond_3

    .line 1415
    sget-object v6, Lcom/cerience/reader/pdf/PDFDocEncoding;->enc:[I

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v7

    and-int/lit16 v7, v7, 0xff

    aget v6, v6, v7

    int-to-char v6, v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1414
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1419
    .end local v0    # "i":I
    .end local v3    # "s":Ljava/lang/String;
    .end local v4    # "sBuf":Ljava/lang/StringBuffer;
    .restart local v5    # "val":Ljava/lang/Object;
    :cond_6
    instance-of v7, v5, Lcom/cerience/reader/pdf/PDFRef;

    if-nez v7, :cond_1

    move-object v5, v6

    .line 1422
    goto :goto_0
.end method

.method public getLinkRects(ZI)Ljava/util/Vector;
    .locals 2
    .param p1, "readMode"    # Z
    .param p2, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1462
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1463
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1464
    invoke-virtual {v0, p2, p1}, Lcom/cerience/reader/blocker/Blocker;->getLinkRects(IZ)Ljava/util/Vector;

    move-result-object v1

    .line 1466
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getLinks()Lcom/cerience/reader/pdf/Links;
    .locals 2

    .prologue
    .line 1299
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDoc;->getLinks(I)Lcom/cerience/reader/pdf/Links;

    move-result-object v0

    return-object v0
.end method

.method public getLoadingPageNum()I
    .locals 1

    .prologue
    .line 1116
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    return v0
.end method

.method public getObjRangeFromPoints(Landroid/graphics/Point;Landroid/graphics/Point;ZZZZI)Lcom/cerience/reader/blocker/ObjRange;
    .locals 7
    .param p1, "pt1"    # Landroid/graphics/Point;
    .param p2, "pt2"    # Landroid/graphics/Point;
    .param p3, "allInsiders"    # Z
    .param p4, "readMode"    # Z
    .param p5, "singleLine"    # Z
    .param p6, "singleWord"    # Z
    .param p7, "pageNum"    # I

    .prologue
    .line 1513
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p7}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1514
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    .line 1515
    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/blocker/Blocker;->getObjRangeFromPoints(Landroid/graphics/Point;Landroid/graphics/Point;ZZZZ)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v1

    .line 1517
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getObjs(I)Ljava/util/Vector;
    .locals 2
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1260
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v0

    .line 1261
    .local v0, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    if-nez v0, :cond_0

    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    if-ne p1, v1, :cond_0

    .line 1262
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->getObjs()Ljava/util/Vector;

    move-result-object v0

    .line 1264
    :cond_0
    return-object v0
.end method

.method public getOutline()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/OutlineItem;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1295
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getOutline()Lcom/cerience/reader/pdf/Outline;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Outline;->getItems()Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method public getPage(I)Lcom/cerience/reader/pdf/Page;
    .locals 1
    .param p1, "pageNum"    # I

    .prologue
    .line 1256
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    return-object v0
.end method

.method public getPageBitmap(I)Landroid/graphics/Bitmap;
    .locals 5
    .param p1, "pageNumA"    # I

    .prologue
    .line 1178
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    if-eqz v3, :cond_3

    .line 1179
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v3, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPreviewImage(I)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v2

    .line 1180
    .local v2, "preview":Lcom/cerience/reader/render/EncodedImage;
    if-eqz v2, :cond_0

    .line 1181
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->colorMode:Lcom/cerience/reader/render/ColorMode;

    invoke-virtual {v2}, Lcom/cerience/reader/render/EncodedImage;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/ColorMode;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1182
    const/4 v2, 0x0

    .line 1186
    :cond_0
    if-eqz v2, :cond_1

    .line 1187
    invoke-virtual {v2}, Lcom/cerience/reader/render/EncodedImage;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1188
    .local v0, "bm":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_1

    .line 1203
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    .end local v2    # "preview":Lcom/cerience/reader/render/EncodedImage;
    :goto_0
    return-object v0

    .line 1193
    .restart local v2    # "preview":Lcom/cerience/reader/render/EncodedImage;
    :cond_1
    const/4 v1, 0x0

    .line 1194
    .local v1, "pageBitmapObj":Lcom/cerience/reader/render/PageBitmapObj;
    iget v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    if-ne v3, p1, :cond_2

    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    invoke-virtual {v3}, Lcom/cerience/reader/render/PageBitmapObj;->getPageNum()I

    move-result v3

    if-ne v3, p1, :cond_2

    .line 1195
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->colorMode:Lcom/cerience/reader/render/ColorMode;

    iget-object v4, p0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    invoke-virtual {v4}, Lcom/cerience/reader/render/PageBitmapObj;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/ColorMode;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1196
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    .line 1199
    :cond_2
    if-eqz v1, :cond_3

    .line 1200
    invoke-virtual {v1}, Lcom/cerience/reader/render/PageBitmapObj;->getPageBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 1203
    .end local v1    # "pageBitmapObj":Lcom/cerience/reader/render/PageBitmapObj;
    .end local v2    # "preview":Lcom/cerience/reader/render/EncodedImage;
    :cond_3
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getPageBitmapObj()Lcom/cerience/reader/render/PageBitmapObj;
    .locals 1

    .prologue
    .line 1207
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->reusedPageBitmapObj:Lcom/cerience/reader/render/PageBitmapObj;

    return-object v0
.end method

.method public getPageBitmapSize()I
    .locals 1

    .prologue
    .line 1157
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBitmapSize:I

    return v0
.end method

.method public getPageCacheSize()I
    .locals 1

    .prologue
    .line 1108
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCacheSize:I

    return v0
.end method

.method public getPageDimensions(III)Lcom/cerience/reader/render/XYDimension;
    .locals 8
    .param p1, "pageNum"    # I
    .param p2, "hDPI"    # I
    .param p3, "vDPI"    # I

    .prologue
    .line 1120
    new-instance v1, Lcom/cerience/reader/render/XYDimension;

    const/16 v4, 0x9f6

    const/16 v5, 0xce4

    invoke-direct {v1, v4, v5}, Lcom/cerience/reader/render/XYDimension;-><init>(II)V

    .line 1122
    .local v1, "pageDims":Lcom/cerience/reader/render/XYDimension;
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender;->getPageWidth(I)I

    move-result v4

    int-to-long v4, v4

    int-to-long v6, p2

    mul-long/2addr v4, v6

    const-wide/16 v6, 0x48

    div-long/2addr v4, v6

    const-wide/16 v6, 0x64

    div-long/2addr v4, v6

    long-to-int v4, v4

    iput v4, v1, Lcom/cerience/reader/render/XYDimension;->width:I

    .line 1123
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender;->getPageHeight(I)I

    move-result v4

    int-to-long v4, v4

    int-to-long v6, p3

    mul-long/2addr v4, v6

    const-wide/16 v6, 0x48

    div-long/2addr v4, v6

    const-wide/16 v6, 0x64

    div-long/2addr v4, v6

    long-to-int v4, v4

    iput v4, v1, Lcom/cerience/reader/render/XYDimension;->height:I

    .line 1124
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRotation(I)I

    move-result v2

    .line 1125
    .local v2, "pageRotation":I
    const/16 v4, 0x5a

    if-eq v2, v4, :cond_0

    const/16 v4, 0x10e

    if-ne v2, v4, :cond_1

    .line 1127
    :cond_0
    iget v3, v1, Lcom/cerience/reader/render/XYDimension;->width:I

    .line 1128
    .local v3, "temp":I
    iget v4, v1, Lcom/cerience/reader/render/XYDimension;->height:I

    iput v4, v1, Lcom/cerience/reader/render/XYDimension;->width:I

    .line 1129
    iput v3, v1, Lcom/cerience/reader/render/XYDimension;->height:I
    :try_end_0
    .catch Lcom/cerience/reader/pdf/BadPageNumException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1136
    .end local v2    # "pageRotation":I
    .end local v3    # "temp":I
    :cond_1
    :goto_0
    return-object v1

    .line 1131
    :catch_0
    move-exception v0

    .line 1132
    .local v0, "e":Lcom/cerience/reader/pdf/BadPageNumException;
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "BadPageNumException"

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 1133
    .end local v0    # "e":Lcom/cerience/reader/pdf/BadPageNumException;
    :catch_1
    move-exception v0

    .line 1134
    .local v0, "e":Ljava/lang/NullPointerException;
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "NullPointerException"

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public getPageRectFromImageRects(Ljava/util/Vector;ZI)Lcom/cerience/reader/blocker/PageRect;
    .locals 2
    .param p2, "readMode"    # Z
    .param p3, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;ZI)",
            "Lcom/cerience/reader/blocker/PageRect;"
        }
    .end annotation

    .prologue
    .line 1529
    .local p1, "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1530
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1531
    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->getPageRectFromImageRects(Ljava/util/Vector;Z)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v1

    .line 1533
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;
    .locals 2
    .param p1, "range"    # Lcom/cerience/reader/blocker/ObjRange;
    .param p2, "includeText"    # Z
    .param p3, "readMode"    # Z
    .param p4, "pageNum"    # I

    .prologue
    .line 1521
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p4}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1522
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1523
    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/blocker/Blocker;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZ)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v1

    .line 1525
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getPageRectFromTextRects(Ljava/util/Vector;ZZI)Lcom/cerience/reader/blocker/PageRect;
    .locals 2
    .param p2, "includeText"    # Z
    .param p3, "readMode"    # Z
    .param p4, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;ZZI)",
            "Lcom/cerience/reader/blocker/PageRect;"
        }
    .end annotation

    .prologue
    .line 1537
    .local p1, "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p4}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1538
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1539
    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/blocker/Blocker;->getPageRectFromTextRects(Ljava/util/Vector;ZZ)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v1

    .line 1541
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getPageText(I)Ljava/lang/String;
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 1438
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1439
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1440
    invoke-virtual {v0}, Lcom/cerience/reader/blocker/Blocker;->makeCharValArray()Ljava/lang/String;

    move-result-object v1

    .line 1442
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getPreviewBitmapSize()I
    .locals 1

    .prologue
    .line 1153
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->previewBitmapSize:I

    return v0
.end method

.method public getReflowAnnotationBlocks(I)Ljava/util/Vector;
    .locals 2
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/ReflowBlockObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1454
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1455
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1456
    invoke-virtual {v0}, Lcom/cerience/reader/blocker/Blocker;->getReflowAnnotationBlocks()Ljava/util/Vector;

    move-result-object v1

    .line 1458
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getReflowBlocks(I)Ljava/util/Vector;
    .locals 2
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/ReflowBlockObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1446
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1447
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1448
    invoke-virtual {v0}, Lcom/cerience/reader/blocker/Blocker;->getReflowBlocks()Ljava/util/Vector;

    move-result-object v1

    .line 1450
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getReflowPoint(III)Lcom/cerience/reader/render/XYPoint;
    .locals 2
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "pageNum"    # I

    .prologue
    .line 1470
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1471
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1472
    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->getReflowPoint(II)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 1474
    :goto_0
    return-object v1

    :cond_0
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v1}, Lcom/cerience/reader/render/XYPoint;-><init>()V

    goto :goto_0
.end method

.method public getRenderOutputDev()Lcom/cerience/reader/pdf/RenderOutputDev;
    .locals 1

    .prologue
    .line 1223
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    return-object v0
.end method

.method public getScrollOffset(Lcom/cerience/reader/blocker/ObjRange;IZ)Lcom/cerience/reader/render/XYPoint;
    .locals 2
    .param p1, "range"    # Lcom/cerience/reader/blocker/ObjRange;
    .param p2, "pageNum"    # I
    .param p3, "readMode"    # Z

    .prologue
    .line 1487
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1488
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1489
    invoke-virtual {v0, p1, p3}, Lcom/cerience/reader/blocker/Blocker;->getScrollOffset(Lcom/cerience/reader/blocker/ObjRange;Z)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 1491
    :goto_0
    return-object v1

    :cond_0
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v1}, Lcom/cerience/reader/render/XYPoint;-><init>()V

    goto :goto_0
.end method

.method public getScrollOffset(Lcom/cerience/reader/render/XYPoint;IZ)Lcom/cerience/reader/render/XYPoint;
    .locals 3
    .param p1, "point"    # Lcom/cerience/reader/render/XYPoint;
    .param p2, "pageNum"    # I
    .param p3, "readMode"    # Z

    .prologue
    .line 1479
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1480
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1481
    iget v1, p1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/blocker/Blocker;->getReflowPoint(II)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 1483
    :goto_0
    return-object v1

    :cond_0
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v1}, Lcom/cerience/reader/render/XYPoint;-><init>()V

    goto :goto_0
.end method

.method public getThumbnailArrayCount()I
    .locals 1

    .prologue
    .line 265
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    array-length v0, v0

    return v0
.end method

.method public getThumbnailBitmap(I)Landroid/graphics/Bitmap;
    .locals 9
    .param p1, "pageNum"    # I

    .prologue
    .line 240
    const/4 v4, 0x0

    .line 241
    .local v4, "thumbnail":Landroid/graphics/Bitmap;
    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    monitor-enter v6

    .line 242
    :try_start_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v0, v5

    check-cast v0, Landroid/graphics/Bitmap;

    move-object v4, v0

    .line 243
    if-nez v4, :cond_1

    .line 244
    iget-object v5, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPreviewImage(I)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v2

    .line 245
    .local v2, "previewImage":Lcom/cerience/reader/render/EncodedImage;
    if-eqz v2, :cond_1

    .line 246
    invoke-virtual {v2}, Lcom/cerience/reader/render/EncodedImage;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 247
    .local v1, "previewBitmap":Landroid/graphics/Bitmap;
    if-eqz v1, :cond_1

    .line 248
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 249
    :try_start_1
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_0

    .line 251
    iget-object v5, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageWidth(I)I

    move-result v5

    .line 252
    iget-object v7, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v7, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageHeight(I)I

    move-result v7

    iget v8, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailBitmapSize:I

    .line 251
    invoke-static {v5, v7, v8}, Lcom/cerience/reader/render/PageBitmapObj;->calculateScaling(III)[I

    move-result-object v3

    .line 253
    .local v3, "scaling":[I
    const/4 v5, 0x1

    aget v5, v3, v5

    const/4 v7, 0x2

    aget v7, v3, v7

    const/4 v8, 0x1

    invoke-static {v1, v5, v7, v8}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 254
    invoke-direct {p0, p1, v4}, Lcom/cerience/reader/pdf/CpdfRender;->addThumbnailToCache(ILandroid/graphics/Bitmap;)V

    .line 248
    .end local v3    # "scaling":[I
    :cond_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 241
    .end local v1    # "previewBitmap":Landroid/graphics/Bitmap;
    .end local v2    # "previewImage":Lcom/cerience/reader/render/EncodedImage;
    :cond_1
    :try_start_2
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 261
    return-object v4

    .line 248
    .restart local v1    # "previewBitmap":Landroid/graphics/Bitmap;
    .restart local v2    # "previewImage":Lcom/cerience/reader/render/EncodedImage;
    :catchall_0
    move-exception v5

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v5

    .line 241
    .end local v1    # "previewBitmap":Landroid/graphics/Bitmap;
    .end local v2    # "previewImage":Lcom/cerience/reader/render/EncodedImage;
    :catchall_1
    move-exception v5

    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v5
.end method

.method public getUseBitmapForProgress()Z
    .locals 1

    .prologue
    .line 1141
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CpdfRender;->isBitmapCacheEnabled()Z

    move-result v0

    return v0
.end method

.method public hasCTM(I)Z
    .locals 5
    .param p1, "pageNum"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x0

    .line 1328
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v3, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getDefCTM(I)[F

    move-result-object v0

    .line 1329
    .local v0, "ctm":[F
    aget v3, v0, v1

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    aget v3, v0, v2

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    const/4 v3, 0x2

    aget v3, v0, v3

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    const/4 v3, 0x3

    aget v3, v0, v3

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    const/4 v3, 0x4

    aget v3, v0, v3

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    const/4 v3, 0x5

    aget v3, v0, v3

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    :goto_0
    return v1

    :cond_0
    move v1, v2

    goto :goto_0
.end method

.method public isBitmapCacheEnabled()Z
    .locals 1

    .prologue
    .line 1323
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->bitmapCacheEnabled:Z

    return v0
.end method

.method public isFocusPage(I)Z
    .locals 1
    .param p1, "pageNumA"    # I

    .prologue
    .line 1112
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isLoadingTextOnly()Z
    .locals 2

    .prologue
    .line 1319
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadPageTextThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadPageTextThread:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isPageBlank(I)Z
    .locals 1
    .param p1, "pageNum"    # I

    .prologue
    .line 1307
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageBlank(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasAnnotObjs(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isPageCached(I)Z
    .locals 1
    .param p1, "pageNum"    # I

    .prologue
    .line 1311
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->isPageCached(I)Z

    move-result v0

    return v0
.end method

.method public isPageError(I)Z
    .locals 1
    .param p1, "pageNum"    # I

    .prologue
    .line 1315
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageError(I)Z

    move-result v0

    return v0
.end method

.method public isTextAtPoint(Landroid/graphics/Point;ZI)Z
    .locals 2
    .param p1, "pt"    # Landroid/graphics/Point;
    .param p2, "readMode"    # Z
    .param p3, "pageNum"    # I

    .prologue
    .line 1545
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p3}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1546
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1547
    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/blocker/Blocker;->isTextAtPoint(Landroid/graphics/Point;Z)Z

    move-result v1

    .line 1549
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public isUnsupportedXfa()Z
    .locals 2

    .prologue
    .line 1355
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfForm;->hasXfa()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    .line 1356
    const/4 v0, 0x1

    .line 1357
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public loadFile(Ljava/io/RandomAccessFile;Ljava/lang/String;Lcom/cerience/reader/render/PDFObserver;)V
    .locals 2
    .param p1, "fileA"    # Ljava/io/RandomAccessFile;
    .param p2, "password"    # Ljava/lang/String;
    .param p3, "pdfObserverA"    # Lcom/cerience/reader/render/PDFObserver;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/OpenFileException;,
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    .line 1636
    iput-object p3, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 1637
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 1638
    new-instance v0, Lcom/cerience/reader/pdf/PDFDoc;

    invoke-direct {v0, p1, p2, p2, p0}, Lcom/cerience/reader/pdf/PDFDoc;-><init>(Ljava/io/RandomAccessFile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 1639
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CpdfRender;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1640
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->numPages:I

    .line 1641
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    .line 1642
    new-instance v0, Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/PdfAnnotList;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    .line 1643
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Catalog;->getAcroForm()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfForm;->createInstance(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/cpdf/PdfForm;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    .line 1644
    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 1646
    :cond_0
    return-void
.end method

.method public loadFile(Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/render/PDFObserver;)V
    .locals 2
    .param p1, "pdfFileName"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;
    .param p3, "pdfObserverA"    # Lcom/cerience/reader/render/PDFObserver;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/OpenFileException;,
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    .line 1615
    iput-object p3, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 1616
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 1617
    new-instance v0, Lcom/cerience/reader/pdf/PDFDoc;

    invoke-direct {v0, p1, p2, p2, p0}, Lcom/cerience/reader/pdf/PDFDoc;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 1618
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CpdfRender;->pdfCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1619
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->numPages:I

    .line 1620
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    .line 1621
    new-instance v0, Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/PdfAnnotList;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    .line 1622
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Catalog;->getAcroForm()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfForm;->createInstance(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/cpdf/PdfForm;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    .line 1623
    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 1625
    :cond_0
    return-void
.end method

.method public loadMem([BLjava/lang/String;Lcom/cerience/reader/render/PDFObserver;)V
    .locals 4
    .param p1, "buffer"    # [B
    .param p2, "password"    # Ljava/lang/String;
    .param p3, "pdfObserverA"    # Lcom/cerience/reader/render/PDFObserver;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/OpenFileException;,
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 1657
    iput-object p3, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 1658
    iput-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 1659
    new-instance v0, Lcom/cerience/reader/pdf/MemStream;

    array-length v1, p1

    invoke-direct {v0, p1, v2, v1, v3}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    .line 1660
    .local v0, "stream":Lcom/cerience/reader/pdf/MemStream;
    new-instance v1, Lcom/cerience/reader/pdf/PDFDoc;

    invoke-direct {v1, v0, p2, p2, p0}, Lcom/cerience/reader/pdf/PDFDoc;-><init>(Lcom/cerience/reader/pdf/BaseStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 1661
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->numPages:I

    .line 1662
    new-instance v1, Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-direct {v1, p0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    .line 1663
    new-instance v1, Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-direct {v1, p0}, Lcom/cerience/reader/cpdf/PdfAnnotList;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    .line 1664
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/Catalog;->getAcroForm()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/cpdf/PdfForm;->createInstance(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/cpdf/PdfForm;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    .line 1665
    const/4 v1, 0x3

    invoke-virtual {p0, v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 1666
    return-void
.end method

.method public loadPageBlocks(I)Z
    .locals 6
    .param p1, "pageNum"    # I

    .prologue
    const/4 v4, 0x0

    .line 1837
    iget-object v5, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v2

    .line 1838
    .local v2, "pageObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    if-eqz v2, :cond_0

    .line 1839
    iget-object v5, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageWidth(I)I

    move-result v5

    div-int/lit8 v3, v5, 0x64

    .line 1840
    .local v3, "w":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getPageHeight(I)I

    move-result v5

    div-int/lit8 v0, v5, 0x64

    .line 1841
    .local v0, "h":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v1

    .line 1842
    .local v1, "pageBlocker":Lcom/cerience/reader/blocker/Blocker;
    if-nez v1, :cond_0

    .line 1843
    invoke-direct {p0, v2, v3, v0, v4}, Lcom/cerience/reader/pdf/CpdfRender;->makeBlocks(Ljava/util/Vector;IIZ)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v1

    .line 1844
    iget-boolean v5, p0, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    if-nez v5, :cond_0

    .line 1845
    iget-object v4, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v4, v1, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setBlocker(Lcom/cerience/reader/blocker/Blocker;I)V

    .line 1846
    const/4 v4, 0x1

    .line 1850
    .end local v0    # "h":I
    .end local v1    # "pageBlocker":Lcom/cerience/reader/blocker/Blocker;
    .end local v3    # "w":I
    :cond_0
    return v4
.end method

.method public loadPageText(I)Ljava/lang/String;
    .locals 18
    .param p1, "pageNum"    # I

    .prologue
    .line 1761
    const/4 v14, 0x0

    .line 1762
    .local v14, "interrupted":Z
    const/16 v16, 0x0

    .line 1765
    .local v16, "text":Ljava/lang/String;
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lockInterruptibly()V

    .line 1766
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->loadPageTextThread:Ljava/lang/Thread;

    .line 1767
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    const/16 v5, 0x12c

    const/16 v6, 0x12c

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    move/from16 v4, p1

    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/pdf/PDFDoc;->displayPage(Lcom/cerience/reader/pdf/OutputDev;IIIIZZZ)V

    .line 1768
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->getObjs()Ljava/util/Vector;

    move-result-object v15

    .line 1769
    .local v15, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->loadPageTextThread:Ljava/lang/Thread;

    .line 1770
    if-eqz v15, :cond_0

    .line 1771
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageWidth()I

    move-result v2

    div-int/lit8 v17, v2, 0x64

    .line 1772
    .local v17, "w":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderOut:Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageHeight()I

    move-result v2

    div-int/lit8 v13, v2, 0x64

    .line 1773
    .local v13, "h":I
    const/4 v2, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-direct {v0, v15, v1, v13, v2}, Lcom/cerience/reader/pdf/CpdfRender;->makeBlocks(Ljava/util/Vector;IIZ)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v11

    .line 1774
    .local v11, "blocker":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v11, :cond_0

    .line 1775
    invoke-virtual {v11}, Lcom/cerience/reader/blocker/Blocker;->makeCharValArray()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v16

    .line 1781
    .end local v11    # "blocker":Lcom/cerience/reader/blocker/Blocker;
    .end local v13    # "h":I
    .end local v17    # "w":I
    :cond_0
    if-nez v14, :cond_1

    .line 1782
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1784
    .end local v15    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_1
    :goto_0
    return-object v16

    .line 1778
    :catch_0
    move-exception v12

    .line 1779
    .local v12, "e":Ljava/lang/InterruptedException;
    const/4 v14, 0x1

    .line 1781
    if-nez v14, :cond_1

    .line 1782
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_0

    .line 1780
    .end local v12    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v2

    .line 1781
    if-nez v14, :cond_2

    .line 1782
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/CpdfRender;->renderLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1783
    :cond_2
    throw v2
.end method

.method public loadPdfPage(IIIIIIIZZ)V
    .locals 12
    .param p1, "curPageNumA"    # I
    .param p2, "hUserDPI"    # I
    .param p3, "vUserDPI"    # I
    .param p4, "hDevDPI"    # I
    .param p5, "vDevDPI"    # I
    .param p6, "screenWidth"    # I
    .param p7, "screenHeight"    # I
    .param p8, "bReadModeA"    # Z
    .param p9, "bBlockPageA"    # Z

    .prologue
    .line 1677
    const/4 v2, 0x2

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    invoke-direct/range {v1 .. v11}, Lcom/cerience/reader/pdf/CpdfRender;->setNewLoaderCmd(IIIIIIIIZZ)V

    .line 1680
    const/4 v2, 0x2

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/pdf/CpdfRender;->setNewRefinerCmd(IIIIIIIIZ)V

    .line 1683
    const/4 v1, 0x2

    move/from16 v0, p8

    invoke-direct {p0, v1, p1, v0}, Lcom/cerience/reader/pdf/CpdfRender;->setNewBlockerCmd(IIZ)V

    .line 1684
    return-void
.end method

.method public makeCharObjArray(I)Ljava/util/Vector;
    .locals 2
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/CharObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1932
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1933
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1934
    invoke-virtual {v0}, Lcom/cerience/reader/blocker/Blocker;->makeCharObjArray()Ljava/util/Vector;

    move-result-object v1

    .line 1935
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public makeReflowAnnotationBlocks(III)V
    .locals 2
    .param p1, "pageNum"    # I
    .param p2, "devRes"    # I
    .param p3, "userRes"    # I

    .prologue
    .line 1949
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1950
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1951
    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/blocker/Blocker;->makeReflowAnnotationBlocks(III)V

    .line 1953
    :cond_0
    return-void
.end method

.method public makeReflowBlocks(IIIIIIII)I
    .locals 9
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "margin"    # I
    .param p4, "devRes"    # I
    .param p5, "userRes"    # I
    .param p6, "density"    # I
    .param p7, "layout"    # I
    .param p8, "pageNum"    # I

    .prologue
    .line 1940
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move/from16 v0, p8

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v1

    .line 1941
    .local v1, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v1, :cond_0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    .line 1942
    invoke-virtual/range {v1 .. v8}, Lcom/cerience/reader/blocker/Blocker;->makeReflowBlocks(IIIIIII)I

    move-result v2

    .line 1944
    :goto_0
    return v2

    :cond_0
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public makeSearchRects(Ljava/lang/String;ZZZI)Ljava/util/Vector;
    .locals 2
    .param p1, "searchStr"    # Ljava/lang/String;
    .param p2, "caseSensitive"    # Z
    .param p3, "wordOnly"    # Z
    .param p4, "readMode"    # Z
    .param p5, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZZZI)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1426
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v1, p5}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getBlocker(I)Lcom/cerience/reader/blocker/Blocker;

    move-result-object v0

    .line 1427
    .local v0, "pb":Lcom/cerience/reader/blocker/Blocker;
    if-eqz v0, :cond_0

    .line 1428
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/cerience/reader/blocker/Blocker;->makeSearchRects(Ljava/lang/String;ZZZ)Ljava/util/Vector;

    move-result-object v1

    .line 1430
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public okToAddNotes()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 1369
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v1, :cond_0

    .line 1370
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 1372
    :cond_0
    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1374
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/PDFDoc;->okToAddNotes(Z)Z

    move-result v0

    goto :goto_0
.end method

.method optimizeCache(I)Z
    .locals 6
    .param p1, "loadingObjsSize"    # I

    .prologue
    const v5, 0x7a120

    .line 1234
    const/4 v0, 0x1

    .line 1235
    .local v0, "bContinue":Z
    iget v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    iget v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    if-ne v2, v3, :cond_1

    .line 1236
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    iget v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->optimizeCache(II)Z

    .line 1244
    :cond_0
    :goto_0
    return v0

    .line 1238
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    iget v3, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    iget v4, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCacheSize:I

    sub-int/2addr v4, p1

    sub-int/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->optimizeCache(II)Z

    .line 1239
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getTotalSize()I

    move-result v1

    .line 1240
    .local v1, "size":I
    iget v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCacheSize:I

    sub-int/2addr v2, p1

    sub-int/2addr v2, v5

    if-le v1, v2, :cond_0

    .line 1241
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public pauseLoading()V
    .locals 1

    .prologue
    .line 391
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CpdfRender;->pauseLoading(Lcom/cerience/reader/render/PDFObserver;)V

    .line 392
    return-void
.end method

.method public pauseLoading(Lcom/cerience/reader/render/PDFObserver;)V
    .locals 3
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    const/4 v2, 0x0

    .line 355
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    if-eqz v0, :cond_0

    .line 356
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    invoke-direct {v0, p0, v2}, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;-><init>(Lcom/cerience/reader/pdf/CpdfRender;Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    .line 357
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->command:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->command:I

    .line 358
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->pageNum:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->pageNum:I

    .line 359
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iget-boolean v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->bReadMode:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->bReadMode:Z

    .line 361
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    if-eqz v0, :cond_1

    .line 362
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    invoke-direct {v0, p0, v2}, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;-><init>(Lcom/cerience/reader/pdf/CpdfRender;Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    .line 363
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->command:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->command:I

    .line 364
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->pageNum:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->pageNum:I

    .line 365
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hUserDPI:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hUserDPI:I

    .line 366
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->vUserDPI:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->vUserDPI:I

    .line 367
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hDevDPI:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hDevDPI:I

    .line 368
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->vDevDPI:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->vDevDPI:I

    .line 369
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenWidth:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenWidth:I

    .line 370
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenHeight:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenHeight:I

    .line 371
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-boolean v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->bReadMode:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->bReadMode:Z

    .line 373
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    if-eqz v0, :cond_2

    .line 374
    new-instance v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    invoke-direct {v0, p0, v2}, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;-><init>(Lcom/cerience/reader/pdf/CpdfRender;Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    .line 375
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->command:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->command:I

    .line 376
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->pageNum:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->pageNum:I

    .line 377
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hUserDPI:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hUserDPI:I

    .line 378
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vUserDPI:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vUserDPI:I

    .line 379
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hDevDPI:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hDevDPI:I

    .line 380
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vDevDPI:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vDevDPI:I

    .line 381
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenWidth:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenWidth:I

    .line 382
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenHeight:I

    iput v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenHeight:I

    .line 383
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-boolean v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bReadMode:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bReadMode:Z

    .line 384
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-boolean v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bBlockPage:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bBlockPage:Z

    .line 386
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 387
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 388
    return-void
.end method

.method public pdfCancelled()Z
    .locals 3

    .prologue
    .line 2436
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 2437
    .local v0, "currentThread":Ljava/lang/Thread;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadPageTextThread:Ljava/lang/Thread;

    if-eq v1, v2, :cond_3

    .line 2438
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_0

    .line 2439
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    .line 2448
    :goto_0
    return v1

    .line 2440
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_1

    .line 2441
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->bRefinePageCancelled:Z

    goto :goto_0

    .line 2442
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_2

    .line 2443
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->bBlockPageCancelled:Z

    goto :goto_0

    .line 2444
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    if-eqz v1, :cond_3

    .line 2445
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-interface {v1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v1

    goto :goto_0

    .line 2448
    :cond_3
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public pdfUpdate(II)V
    .locals 2
    .param p1, "status"    # I
    .param p2, "progressA"    # I

    .prologue
    .line 2452
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadPageTextThread:Ljava/lang/Thread;

    if-eq v0, v1, :cond_1

    .line 2455
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    if-eqz v0, :cond_1

    .line 2456
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->loadingPageNum:I

    iget v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->focusPageNum:I

    if-eq v0, v1, :cond_0

    const/16 v0, 0x10

    if-eq p1, v0, :cond_0

    .line 2457
    const/16 v0, 0x9

    if-eq p1, v0, :cond_0

    const/16 v0, 0xf

    if-eq p1, v0, :cond_0

    .line 2458
    const/16 v0, 0xa

    if-eq p1, v0, :cond_0

    const/16 v0, 0x11

    if-eq p1, v0, :cond_0

    .line 2459
    const/16 v0, 0x13

    if-ne p1, v0, :cond_1

    .line 2460
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-interface {v0, p1, p2}, Lcom/cerience/reader/render/PDFObserver;->pdfUpdate(II)V

    .line 2463
    :cond_1
    return-void
.end method

.method public recycleObjs()V
    .locals 1

    .prologue
    .line 1269
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    if-eqz v0, :cond_0

    .line 1271
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->clearPages()V

    .line 1273
    :cond_0
    return-void
.end method

.method public reopenAs(Ljava/lang/String;)V
    .locals 1
    .param p1, "pdfFileName"    # Ljava/lang/String;

    .prologue
    .line 1959
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PDFDoc;->reopenAs(Ljava/lang/String;)V

    .line 1960
    return-void
.end method

.method public resumeLoading()V
    .locals 12

    .prologue
    const/4 v11, 0x0

    .line 398
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 399
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    if-eqz v0, :cond_0

    .line 400
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->command:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->pageNum:I

    .line 401
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hUserDPI:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vUserDPI:I

    .line 402
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v5, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hDevDPI:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v6, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vDevDPI:I

    .line 403
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v7, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenWidth:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v8, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenHeight:I

    .line 404
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-boolean v9, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bReadMode:Z

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-boolean v10, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bBlockPage:Z

    move-object v0, p0

    .line 400
    invoke-direct/range {v0 .. v10}, Lcom/cerience/reader/pdf/CpdfRender;->setNewLoaderCmd(IIIIIIIIZZ)V

    .line 405
    iput-object v11, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    .line 407
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    if-eqz v0, :cond_1

    .line 408
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->command:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->pageNum:I

    .line 409
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hUserDPI:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->vUserDPI:I

    .line 410
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v5, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hDevDPI:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v6, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->vDevDPI:I

    .line 411
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v7, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenWidth:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget v8, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenHeight:I

    .line 412
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    iget-boolean v9, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->bReadMode:Z

    move-object v0, p0

    .line 408
    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/pdf/CpdfRender;->setNewRefinerCmd(IIIIIIIIZ)V

    .line 413
    iput-object v11, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageRefineInfo:Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    .line 415
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    if-eqz v0, :cond_2

    .line 416
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iget v0, v0, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->command:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iget v1, v1, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->pageNum:I

    .line 417
    iget-object v2, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->bReadMode:Z

    .line 416
    invoke-direct {p0, v0, v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->setNewBlockerCmd(IIZ)V

    .line 418
    iput-object v11, p0, Lcom/cerience/reader/pdf/CpdfRender;->savedPageBlockInfo:Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    .line 420
    :cond_2
    return-void
.end method

.method public setColorMode(Lcom/cerience/reader/render/ColorMode;)V
    .locals 11
    .param p1, "colorModeA"    # Lcom/cerience/reader/render/ColorMode;

    .prologue
    .line 1215
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 1216
    const/4 v1, 0x3

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->pageNum:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hUserDPI:I

    .line 1217
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vUserDPI:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v5, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->hDevDPI:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v6, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->vDevDPI:I

    .line 1218
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v7, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenWidth:I

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget v8, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->screenHeight:I

    .line 1219
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-boolean v9, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bReadMode:Z

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageLoadInfo:Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;

    iget-boolean v10, v0, Lcom/cerience/reader/pdf/CpdfRender$PageLoadInfo;->bBlockPage:Z

    move-object v0, p0

    .line 1216
    invoke-direct/range {v0 .. v10}, Lcom/cerience/reader/pdf/CpdfRender;->setNewLoaderCmd(IIIIIIIIZZ)V

    .line 1220
    return-void
.end method

.method public setDrawWithBitmap(I)V
    .locals 1
    .param p1, "pageNumA"    # I

    .prologue
    .line 1149
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->pageCache:Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setDrawWithBitmap(I)V

    .line 1150
    return-void
.end method

.method public setLoadPageCancelled(I)V
    .locals 2
    .param p1, "pageNumA"    # I

    .prologue
    .line 1166
    if-lez p1, :cond_0

    .line 1167
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    invoke-static {v0, p1}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v0

    if-ltz v0, :cond_0

    .line 1168
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailIgnoreList:Ljava/util/Vector;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1169
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailIgnoreList:Ljava/util/Vector;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1173
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    .line 1174
    return-void
.end method

.method public setPdfObserver(Lcom/cerience/reader/render/PDFObserver;)V
    .locals 0
    .param p1, "pdfObserverA"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 1669
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->parentPdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 1670
    return-void
.end method

.method public setPdfPageZoom(IIIIIIIZ)V
    .locals 10
    .param p1, "curPageNumA"    # I
    .param p2, "hUserDPI"    # I
    .param p3, "vUserDPI"    # I
    .param p4, "hDevDPI"    # I
    .param p5, "vDevDPI"    # I
    .param p6, "screenWidth"    # I
    .param p7, "screenHeight"    # I
    .param p8, "bReadModeA"    # Z

    .prologue
    .line 1693
    const/4 v1, 0x3

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/pdf/CpdfRender;->setNewRefinerCmd(IIIIIIIIZ)V

    .line 1695
    return-void
.end method

.method public setPriority(I)I
    .locals 2
    .param p1, "priority"    # I

    .prologue
    .line 982
    const/4 v0, 0x5

    .line 983
    .local v0, "oldPriority":I
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    .line 984
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->getPriority()I

    move-result v0

    .line 985
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->loaderThread:Ljava/lang/Thread;

    invoke-virtual {v1, p1}, Ljava/lang/Thread;->setPriority(I)V

    .line 987
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    if-eqz v1, :cond_1

    .line 988
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->blockerThread:Ljava/lang/Thread;

    invoke-virtual {v1, p1}, Ljava/lang/Thread;->setPriority(I)V

    .line 990
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    if-eqz v1, :cond_2

    .line 991
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->refinerThread:Ljava/lang/Thread;

    invoke-virtual {v1, p1}, Ljava/lang/Thread;->setPriority(I)V

    .line 993
    :cond_2
    return v0
.end method

.method public setThumbnailArray(II)V
    .locals 10
    .param p1, "firstThumbPageNum"    # I
    .param p2, "lastThumbPageNum"    # I

    .prologue
    .line 280
    const/4 v1, 0x0

    .line 281
    .local v1, "changed":Z
    iget-object v7, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    monitor-enter v7

    .line 283
    sub-int v6, p2, p1

    add-int/lit8 v4, v6, 0x1

    .line 284
    .local v4, "numThumbnails":I
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    array-length v6, v6

    if-eq v6, v4, :cond_4

    .line 285
    const/4 v1, 0x1

    .line 289
    :cond_0
    :goto_0
    if-eqz v1, :cond_2

    .line 290
    iget-object v8, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    monitor-enter v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 292
    :try_start_1
    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    invoke-virtual {v6}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v2

    .local v2, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-nez v6, :cond_5

    .line 290
    monitor-exit v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 303
    :try_start_2
    new-array v6, v4, [I

    iput-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    .line 304
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    if-lt v3, v4, :cond_8

    .line 281
    .end local v2    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    .end local v3    # "i":I
    :cond_2
    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 309
    if-eqz v1, :cond_3

    .line 310
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailStateChanged()V

    .line 312
    :cond_3
    return-void

    .line 286
    :cond_4
    :try_start_3
    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    array-length v6, v6

    if-lez v6, :cond_0

    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    const/4 v8, 0x0

    aget v6, v6, v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eq v6, p1, :cond_0

    .line 287
    const/4 v1, 0x1

    goto :goto_0

    .line 293
    .restart local v2    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :cond_5
    :try_start_4
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 294
    .local v5, "pageNum":I
    if-lt v5, p1, :cond_6

    if-le v5, p2, :cond_1

    .line 295
    :cond_6
    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 296
    .local v0, "bm":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_7

    .line 297
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 299
    :cond_7
    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailCache:Ljava/util/Hashtable;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 290
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    .end local v2    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    .end local v5    # "pageNum":I
    :catchall_0
    move-exception v6

    monitor-exit v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v6

    .line 281
    :catchall_1
    move-exception v6

    monitor-exit v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v6

    .line 305
    .restart local v2    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    .restart local v3    # "i":I
    :cond_8
    :try_start_6
    iget-object v6, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    add-int v8, p1, v3

    aput v8, v6, v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 304
    add-int/lit8 v3, v3, 0x1

    goto :goto_2
.end method

.method public setThumbnailArray([I)V
    .locals 2
    .param p1, "thumbnailArrayA"    # [I

    .prologue
    .line 269
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    monitor-enter v1

    .line 270
    if-eqz p1, :cond_0

    .line 271
    :try_start_0
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    .line 269
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 276
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailStateChanged()V

    .line 277
    return-void

    .line 273
    :cond_0
    const/4 v0, 0x0

    :try_start_1
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailArray:[I

    goto :goto_0

    .line 269
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public setThumbnailBitmapSize(I)V
    .locals 1
    .param p1, "thumbnailBitmapSizeA"    # I

    .prologue
    .line 315
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailBitmapSize:I

    if-eq v0, p1, :cond_0

    .line 316
    iput p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailBitmapSize:I

    .line 317
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->clearThumbnailCache()V

    .line 318
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailStateChanged()V

    .line 320
    :cond_0
    return-void
.end method

.method public setThumbnailVisibility(Z)V
    .locals 0
    .param p1, "thumbnailsVisibleA"    # Z

    .prologue
    .line 323
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailsVisible:Z

    .line 324
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CpdfRender;->thumbnailStateChanged()V

    .line 325
    return-void
.end method
