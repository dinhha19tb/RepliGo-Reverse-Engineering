.class public Lcom/cerience/reader/blocker/Blocker$LineMergeInfo;
.super Ljava/lang/Object;
.source "Blocker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/blocker/Blocker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LineMergeInfo"
.end annotation


# instance fields
.field LeftWordWidth:I

.field SpaceAtLeftFromAboveLine:I

.field SpaceAtLeftFromBelowLine:I

.field SpaceAtLeftFromMaxLine:I

.field SpaceAtRightFromAboveLine:I

.field SpaceAtRightFromBelowLine:I

.field SpaceAtRightFromMaxLine:I

.field textLine:Lcom/cerience/reader/blocker/TextLineObj;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    return-void
.end method
