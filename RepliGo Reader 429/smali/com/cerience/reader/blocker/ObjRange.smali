.class public Lcom/cerience/reader/blocker/ObjRange;
.super Ljava/lang/Object;
.source "ObjRange.java"


# instance fields
.field public end:I

.field public start:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    return-void
.end method

.method public constructor <init>(II)V
    .locals 0
    .param p1, "start"    # I
    .param p2, "end"    # I

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lcom/cerience/reader/blocker/ObjRange;->start:I

    .line 20
    iput p2, p0, Lcom/cerience/reader/blocker/ObjRange;->end:I

    .line 21
    return-void
.end method
