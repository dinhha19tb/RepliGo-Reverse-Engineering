.class public Lcom/cerience/reader/app/SearchPopup$SearchResult;
.super Ljava/lang/Object;
.source "SearchPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/SearchPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SearchResult"
.end annotation


# instance fields
.field private index:I

.field private keyword:Ljava/lang/String;

.field private offset:I

.field private pageNum:I

.field private text:Ljava/lang/String;

.field final synthetic this$0:Lcom/cerience/reader/app/SearchPopup;


# direct methods
.method private constructor <init>(Lcom/cerience/reader/app/SearchPopup;Ljava/lang/String;IILjava/lang/String;I)V
    .locals 0
    .param p2, "keyword"    # Ljava/lang/String;
    .param p3, "pageNum"    # I
    .param p4, "index"    # I
    .param p5, "text"    # Ljava/lang/String;
    .param p6, "offset"    # I

    .prologue
    .line 347
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 348
    iput-object p2, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->keyword:Ljava/lang/String;

    .line 349
    iput p3, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->pageNum:I

    .line 350
    iput p4, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->index:I

    .line 351
    iput-object p5, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->text:Ljava/lang/String;

    .line 352
    iput p6, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->offset:I

    .line 353
    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/app/SearchPopup;Ljava/lang/String;IILjava/lang/String;ILcom/cerience/reader/app/SearchPopup$SearchResult;)V
    .locals 0

    .prologue
    .line 347
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/app/SearchPopup$SearchResult;-><init>(Lcom/cerience/reader/app/SearchPopup;Ljava/lang/String;IILjava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public getIndex()I
    .locals 1

    .prologue
    .line 378
    iget v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->index:I

    return v0
.end method

.method public getKeyword()Ljava/lang/String;
    .locals 1

    .prologue
    .line 360
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->keyword:Ljava/lang/String;

    return-object v0
.end method

.method public getOffset()I
    .locals 1

    .prologue
    .line 395
    iget v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->offset:I

    return v0
.end method

.method public getPageNum()I
    .locals 1

    .prologue
    .line 368
    iget v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->pageNum:I

    return v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 387
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResult;->text:Ljava/lang/String;

    return-object v0
.end method
