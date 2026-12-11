.class public Lcom/cerience/reader/render/MarkObj;
.super Lcom/cerience/reader/render/RenderObj;
.source "MarkObj.java"


# instance fields
.field public bFormStart:Z

.field public formDepth:I


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/XYRect;ZI)V
    .locals 6
    .param p1, "bboxA"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "bFormStartA"    # Z
    .param p3, "formDepthA"    # I

    .prologue
    const/4 v3, 0x0

    .line 37
    const/4 v2, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v4, v3

    move-object v5, v3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/render/RenderObj;-><init>(Lcom/cerience/reader/render/XYRect;ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 38
    iput-boolean p2, p0, Lcom/cerience/reader/render/MarkObj;->bFormStart:Z

    .line 39
    iput p3, p0, Lcom/cerience/reader/render/MarkObj;->formDepth:I

    .line 40
    return-void
.end method


# virtual methods
.method public getObjSize()I
    .locals 1

    .prologue
    .line 43
    invoke-super {p0}, Lcom/cerience/reader/render/RenderObj;->getObjSize()I

    move-result v0

    .line 44
    .local v0, "size":I
    add-int/lit8 v0, v0, 0x4

    .line 45
    return v0
.end method

.method public render(Lcom/cerience/reader/render/RenderComps;)V
    .locals 0
    .param p1, "renderComps"    # Lcom/cerience/reader/render/RenderComps;

    .prologue
    .line 49
    return-void
.end method
