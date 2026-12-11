.class Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
.super Ljava/lang/Object;
.source "DecryptStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/DecryptStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DecryptRC4State"
.end annotation


# instance fields
.field private buf:I

.field private state:[I

.field private x:I

.field private y:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/16 v0, 0x100

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->state:[I

    .line 30
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V
    .locals 0

    .prologue
    .line 32
    iput p1, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->y:I

    return-void
.end method

.method static synthetic access$1(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V
    .locals 0

    .prologue
    .line 32
    iput p1, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->x:I

    return-void
.end method

.method static synthetic access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V
    .locals 0

    .prologue
    .line 33
    iput p1, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->buf:I

    return-void
.end method

.method static synthetic access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I
    .locals 1

    .prologue
    .line 33
    iget v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->buf:I

    return v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I
    .locals 1

    .prologue
    .line 32
    iget v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->x:I

    return v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I
    .locals 1

    .prologue
    .line 32
    iget v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->y:I

    return v0
.end method

.method static synthetic access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->state:[I

    return-object v0
.end method
