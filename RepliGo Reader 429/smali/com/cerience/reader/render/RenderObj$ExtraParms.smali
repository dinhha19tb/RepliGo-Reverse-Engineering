.class public Lcom/cerience/reader/render/RenderObj$ExtraParms;
.super Ljava/lang/Object;
.source "RenderObj.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/render/RenderObj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ExtraParms"
.end annotation


# instance fields
.field public blendMode:C

.field protected fillOpacity:C

.field public flags:C

.field public groupNum:I

.field public pathEffectArray:[F

.field public pathEffectStart:F

.field protected softMaskObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field

.field protected strokeOpacity:C

.field final synthetic this$0:Lcom/cerience/reader/render/RenderObj;

.field public tileSize:Lcom/cerience/reader/render/XYDimension;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/RenderObj;)V
    .locals 2

    .prologue
    const/16 v1, 0xff

    .line 53
    iput-object p1, p0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->this$0:Lcom/cerience/reader/render/RenderObj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const/4 v0, 0x0

    iput-char v0, p0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    .line 55
    iput-char v1, p0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    .line 56
    iput-char v1, p0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->strokeOpacity:C

    .line 57
    return-void
.end method
