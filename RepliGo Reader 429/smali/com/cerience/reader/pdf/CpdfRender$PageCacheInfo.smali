.class Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;
.super Ljava/lang/Object;
.source "CpdfRender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/CpdfRender;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PageCacheInfo"
.end annotation


# instance fields
.field private bDrawWithBitmap:Z

.field private bPageBlank:Z

.field private bPageError:Z

.field public blocker:Lcom/cerience/reader/blocker/Blocker;

.field private defCTM:[F

.field public height:I

.field private imageObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/ImageObj;",
            ">;"
        }
    .end annotation
.end field

.field public objs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field

.field public objsSize:I

.field private previewImage:Lcom/cerience/reader/render/EncodedImage;

.field private screenHeight:I

.field private screenWidth:I

.field public width:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 1981
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1982
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->imageObjs:Ljava/util/Vector;

    .line 1983
    const/4 v0, 0x6

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->defCTM:[F

    .line 1984
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;Z)V
    .locals 0

    .prologue
    .line 1972
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->bPageBlank:Z

    return-void
.end method

.method static synthetic access$1(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Ljava/util/Vector;
    .locals 1

    .prologue
    .line 1977
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->imageObjs:Ljava/util/Vector;

    return-object v0
.end method

.method static synthetic access$10(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;I)V
    .locals 0

    .prologue
    .line 1976
    iput p1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->screenHeight:I

    return-void
.end method

.method static synthetic access$11(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Lcom/cerience/reader/render/EncodedImage;
    .locals 1

    .prologue
    .line 1979
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->previewImage:Lcom/cerience/reader/render/EncodedImage;

    return-object v0
.end method

.method static synthetic access$12(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;Lcom/cerience/reader/render/EncodedImage;)V
    .locals 0

    .prologue
    .line 1979
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->previewImage:Lcom/cerience/reader/render/EncodedImage;

    return-void
.end method

.method static synthetic access$13(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)[F
    .locals 1

    .prologue
    .line 1978
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->defCTM:[F

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Z
    .locals 1

    .prologue
    .line 1972
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->bPageBlank:Z

    return v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Z
    .locals 1

    .prologue
    .line 1973
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->bPageError:Z

    return v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;Z)V
    .locals 0

    .prologue
    .line 1973
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->bPageError:Z

    return-void
.end method

.method static synthetic access$5(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)Z
    .locals 1

    .prologue
    .line 1974
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->bDrawWithBitmap:Z

    return v0
.end method

.method static synthetic access$6(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;Z)V
    .locals 0

    .prologue
    .line 1974
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->bDrawWithBitmap:Z

    return-void
.end method

.method static synthetic access$7(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)I
    .locals 1

    .prologue
    .line 1975
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->screenWidth:I

    return v0
.end method

.method static synthetic access$8(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;)I
    .locals 1

    .prologue
    .line 1976
    iget v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->screenHeight:I

    return v0
.end method

.method static synthetic access$9(Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;I)V
    .locals 0

    .prologue
    .line 1975
    iput p1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageCacheInfo;->screenWidth:I

    return-void
.end method
