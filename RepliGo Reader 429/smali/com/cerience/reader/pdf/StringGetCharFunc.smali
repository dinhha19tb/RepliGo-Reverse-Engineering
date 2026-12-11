.class Lcom/cerience/reader/pdf/StringGetCharFunc;
.super Lcom/cerience/reader/pdf/GetCharFunc;
.source "StringGetCharFunc.java"


# instance fields
.field private idx:I

.field private s:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "sA"    # Ljava/lang/String;

    .prologue
    .line 25
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GetCharFunc;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/cerience/reader/pdf/StringGetCharFunc;->s:Ljava/lang/String;

    .line 27
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/StringGetCharFunc;->idx:I

    .line 28
    return-void
.end method


# virtual methods
.method getChar()I
    .locals 3

    .prologue
    .line 31
    iget v0, p0, Lcom/cerience/reader/pdf/StringGetCharFunc;->idx:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/StringGetCharFunc;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 32
    const/4 v0, -0x1

    .line 34
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/StringGetCharFunc;->s:Ljava/lang/String;

    iget v1, p0, Lcom/cerience/reader/pdf/StringGetCharFunc;->idx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/StringGetCharFunc;->idx:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    goto :goto_0
.end method
