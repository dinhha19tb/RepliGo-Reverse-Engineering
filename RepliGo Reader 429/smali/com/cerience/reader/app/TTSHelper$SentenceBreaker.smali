.class Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;
.super Ljava/lang/Object;
.source "TTSHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/TTSHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SentenceBreaker"
.end annotation


# instance fields
.field private len:I

.field private pos:I

.field private text:Ljava/lang/String;

.field final synthetic this$0:Lcom/cerience/reader/app/TTSHelper;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/TTSHelper;Ljava/lang/String;)V
    .locals 1
    .param p2, "textA"    # Ljava/lang/String;

    .prologue
    .line 297
    iput-object p1, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 298
    iput-object p2, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->text:Ljava/lang/String;

    .line 299
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->len:I

    .line 300
    return-void
.end method


# virtual methods
.method public next()I
    .locals 6

    .prologue
    const/4 v2, -0x1

    .line 303
    iget v0, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->len:I

    .line 304
    .local v0, "index":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    if-ge v3, v0, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->text:Ljava/lang/String;

    iget v4, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x20

    if-eq v3, v4, :cond_1

    .line 305
    iget-object v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->text:Ljava/lang/String;

    iget v4, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_1

    .line 306
    :cond_0
    iget v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    if-ne v3, v0, :cond_2

    .line 316
    :goto_1
    return v2

    .line 305
    :cond_1
    iget v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    goto :goto_0

    .line 307
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->text:Ljava/lang/String;

    const-string v4, ". "

    iget v5, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 308
    .local v1, "temp":I
    if-eq v1, v2, :cond_3

    if-ge v1, v0, :cond_3

    add-int/lit8 v0, v1, 0x1

    .line 309
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->text:Ljava/lang/String;

    const-string v4, "? "

    iget v5, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 310
    if-eq v1, v2, :cond_4

    if-ge v1, v0, :cond_4

    add-int/lit8 v0, v1, 0x1

    .line 311
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->text:Ljava/lang/String;

    const-string v4, "! "

    iget v5, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 312
    if-eq v1, v2, :cond_5

    if-ge v1, v0, :cond_5

    add-int/lit8 v0, v1, 0x1

    .line 313
    :cond_5
    iget-object v3, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->text:Ljava/lang/String;

    const-string v4, "\n"

    iget v5, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 314
    if-eq v1, v2, :cond_6

    if-ge v1, v0, :cond_6

    move v0, v1

    .line 315
    :cond_6
    iput v0, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    .line 316
    iget v2, p0, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->pos:I

    goto :goto_1
.end method
