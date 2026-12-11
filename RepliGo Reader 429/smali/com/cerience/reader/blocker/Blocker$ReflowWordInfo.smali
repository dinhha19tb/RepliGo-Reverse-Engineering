.class public Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;
.super Ljava/lang/Object;
.source "Blocker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/blocker/Blocker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReflowWordInfo"
.end annotation


# instance fields
.field characters:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/Blocker$ReflowCharInfo;",
            ">;"
        }
    .end annotation
.end field

.field maxFontSize:I

.field numCJKChars:I

.field spaceSize:I

.field width:I


# direct methods
.method constructor <init>()V
    .locals 2

    .prologue
    const/16 v1, 0xa

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1, v1}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/blocker/Blocker$ReflowWordInfo;->characters:Ljava/util/Vector;

    .line 114
    return-void
.end method
