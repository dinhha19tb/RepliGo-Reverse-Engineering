.class Lcom/cerience/reader/app/FilesFragment$DirPosOffset;
.super Ljava/lang/Object;
.source "FilesFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/FilesFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DirPosOffset"
.end annotation


# instance fields
.field public offset:I

.field public pos:I


# direct methods
.method public constructor <init>(II)V
    .locals 0
    .param p1, "pos"    # I
    .param p2, "offset"    # I

    .prologue
    .line 1290
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1291
    iput p1, p0, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;->pos:I

    .line 1292
    iput p2, p0, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;->offset:I

    .line 1293
    return-void
.end method
