.class Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
.super Ljava/lang/Object;
.source "GfxPatchMeshShading.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/GfxPatchMeshShading;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "GfxPatch"
.end annotation


# instance fields
.field color:[[[D

.field x:[[F

.field y:[[F


# direct methods
.method constructor <init>()V
    .locals 7

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x4

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/16 v2, 0x20

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    filled-new-array {v5, v5}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    .line 30
    filled-new-array {v5, v5}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    .line 31
    filled-new-array {v6, v6, v2}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[D

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    .line 32
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v0, v0, v3

    new-array v1, v2, [D

    aput-object v1, v0, v3

    .line 33
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v0, v0, v3

    new-array v1, v2, [D

    aput-object v1, v0, v4

    .line 34
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v0, v0, v4

    new-array v1, v2, [D

    aput-object v1, v0, v3

    .line 35
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    aget-object v0, v0, v4

    new-array v1, v2, [D

    aput-object v1, v0, v4

    .line 36
    return-void
.end method
