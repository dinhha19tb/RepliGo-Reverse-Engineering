.class Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;
.super Ljava/lang/Object;
.source "CpdfRender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/CpdfRender;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PageRefineInfo"
.end annotation


# instance fields
.field bNewCommand:Z

.field bReadMode:Z

.field command:I

.field hDevDPI:I

.field hUserDPI:I

.field pageNum:I

.field screenHeight:I

.field screenWidth:I

.field final synthetic this$0:Lcom/cerience/reader/pdf/CpdfRender;

.field vDevDPI:I

.field vUserDPI:I


# direct methods
.method private constructor <init>(Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 1

    .prologue
    .line 150
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->bNewCommand:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/pdf/CpdfRender;Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;)V
    .locals 0

    .prologue
    .line 150
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    return-void
.end method
