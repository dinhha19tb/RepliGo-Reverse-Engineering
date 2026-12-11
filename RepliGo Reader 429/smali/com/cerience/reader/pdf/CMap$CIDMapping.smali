.class Lcom/cerience/reader/pdf/CMap$CIDMapping;
.super Ljava/lang/Object;
.source "CMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/CMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CIDMapping"
.end annotation


# instance fields
.field cid:I

.field codeLength:I


# direct methods
.method constructor <init>(II)V
    .locals 0
    .param p1, "codeLengthA"    # I
    .param p2, "cidA"    # I

    .prologue
    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput p1, p0, Lcom/cerience/reader/pdf/CMap$CIDMapping;->codeLength:I

    .line 70
    iput p2, p0, Lcom/cerience/reader/pdf/CMap$CIDMapping;->cid:I

    .line 71
    return-void
.end method
