.class public Lcom/cerience/reader/blocker/LineArray;
.super Ljava/lang/Object;
.source "LineArray.java"


# instance fields
.field public height:I

.field public horLines:[Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PathColl;",
            ">;"
        }
    .end annotation
.end field

.field public vertLines:[Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PathColl;",
            ">;"
        }
    .end annotation
.end field

.field public width:I


# direct methods
.method public constructor <init>(II)V
    .locals 1
    .param p1, "widthA"    # I
    .param p2, "heightA"    # I

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput p1, p0, Lcom/cerience/reader/blocker/LineArray;->width:I

    .line 25
    iput p2, p0, Lcom/cerience/reader/blocker/LineArray;->height:I

    .line 26
    iget v0, p0, Lcom/cerience/reader/blocker/LineArray;->height:I

    new-array v0, v0, [Ljava/util/Vector;

    iput-object v0, p0, Lcom/cerience/reader/blocker/LineArray;->horLines:[Ljava/util/Vector;

    .line 27
    iget v0, p0, Lcom/cerience/reader/blocker/LineArray;->width:I

    new-array v0, v0, [Ljava/util/Vector;

    iput-object v0, p0, Lcom/cerience/reader/blocker/LineArray;->vertLines:[Ljava/util/Vector;

    .line 28
    return-void
.end method
