.class Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;
.super Ljava/lang/Object;
.source "LZWStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/LZWStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LZWDecodeTab"
.end annotation


# instance fields
.field head:[I

.field length:[I

.field tail:[B


# direct methods
.method private constructor <init>()V
    .locals 2

    .prologue
    const/16 v1, 0x1001

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;->length:[I

    .line 26
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;->head:[I

    .line 27
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;->tail:[B

    .line 24
    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;)V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;-><init>()V

    return-void
.end method
