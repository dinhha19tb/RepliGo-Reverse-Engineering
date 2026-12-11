.class Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;
.super Ljava/lang/Object;
.source "FoFiType1C.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/fofi/FoFiType1C;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Type1CIndex"
.end annotation


# instance fields
.field endPos:I

.field len:I

.field offSize:I

.field pos:I

.field startPos:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CIndex;->pos:I

    .line 41
    return-void
.end method
