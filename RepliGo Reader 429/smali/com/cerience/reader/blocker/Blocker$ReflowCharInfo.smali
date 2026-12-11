.class public Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;
.super Ljava/lang/Object;
.source "Blocker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/blocker/Blocker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReflowCharInfo"
.end annotation


# instance fields
.field character:Lcom/cerience/reader/blocker/CharObj;

.field fontObj:Lcom/cerience/reader/render/FontObj;

.field fontSize:I

.field width:I


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    return-void
.end method
