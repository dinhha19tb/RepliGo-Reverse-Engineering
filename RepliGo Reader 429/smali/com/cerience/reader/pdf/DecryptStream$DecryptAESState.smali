.class Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;
.super Ljava/lang/Object;
.source "DecryptStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/DecryptStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DecryptAESState"
.end annotation


# instance fields
.field private buf:[B

.field private bufIdx:I

.field private cbc:[B

.field private state:[B

.field private w:[I


# direct methods
.method constructor <init>()V
    .locals 2

    .prologue
    const/16 v1, 0x10

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const/16 v0, 0x2c

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->w:[I

    .line 41
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->state:[B

    .line 42
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->cbc:[B

    .line 43
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->buf:[B

    .line 39
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B
    .locals 1

    .prologue
    .line 42
    iget-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->cbc:[B

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;I)V
    .locals 0

    .prologue
    .line 44
    iput p1, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->bufIdx:I

    return-void
.end method

.method static synthetic access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)I
    .locals 1

    .prologue
    .line 44
    iget v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->bufIdx:I

    return v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->buf:[B

    return-object v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[I
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->w:[I

    return-object v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->state:[B

    return-object v0
.end method
