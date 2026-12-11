.class public Lcom/cerience/reader/pdf/OutlineItem;
.super Ljava/lang/Object;
.source "OutlineItem.java"


# instance fields
.field private action:Lcom/cerience/reader/pdf/LinkAction;

.field private firstRef:Ljava/lang/Object;

.field private kids:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/OutlineItem;",
            ">;"
        }
    .end annotation
.end field

.field private lastRef:Ljava/lang/Object;

.field private nextRef:Ljava/lang/Object;

.field private startsOpen:Z

.field private title:Ljava/lang/String;

.field private xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/XRef;)V
    .locals 8
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "xrefA"    # Lcom/cerience/reader/pdf/XRef;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    const/4 v7, 0x0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p2, p0, Lcom/cerience/reader/pdf/OutlineItem;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 40
    iput-object v7, p0, Lcom/cerience/reader/pdf/OutlineItem;->title:Ljava/lang/String;

    .line 41
    iput-object v7, p0, Lcom/cerience/reader/pdf/OutlineItem;->action:Lcom/cerience/reader/pdf/LinkAction;

    .line 42
    iput-object v7, p0, Lcom/cerience/reader/pdf/OutlineItem;->kids:Ljava/util/Vector;

    .line 44
    const-string v5, "/Title"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj1":Ljava/lang/Object;
    instance-of v5, v2, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v5, :cond_5

    .line 45
    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    .end local v2    # "obj1":Ljava/lang/Object;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    .line 46
    .local v3, "s":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 47
    .local v0, "buf":Ljava/lang/StringBuffer;
    const-string v5, "\u00fe\u00ff"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 48
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x2

    div-int/lit8 v4, v5, 0x2

    .line 49
    .local v4, "titleLen":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v4, :cond_3

    .line 59
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/pdf/OutlineItem;->title:Ljava/lang/String;

    .line 64
    .end local v0    # "buf":Ljava/lang/StringBuffer;
    .end local v1    # "i":I
    .end local v3    # "s":Ljava/lang/String;
    .end local v4    # "titleLen":I
    :goto_1
    const-string v5, "/Dest"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj1":Ljava/lang/Object;
    if-eqz v2, :cond_6

    .line 65
    invoke-static {v2}, Lcom/cerience/reader/pdf/LinkAction;->parseDest(Ljava/lang/Object;)Lcom/cerience/reader/pdf/LinkAction;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/pdf/OutlineItem;->action:Lcom/cerience/reader/pdf/LinkAction;

    .line 75
    :cond_1
    :goto_2
    const-string v5, "/First"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/pdf/OutlineItem;->firstRef:Ljava/lang/Object;

    .line 76
    const-string v5, "/Last"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/pdf/OutlineItem;->lastRef:Ljava/lang/Object;

    .line 77
    const-string v5, "/Next"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/pdf/OutlineItem;->nextRef:Ljava/lang/Object;

    .line 79
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/cerience/reader/pdf/OutlineItem;->startsOpen:Z

    .line 80
    const-string v5, "/Count"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v5, v2, Ljava/lang/Integer;

    if-eqz v5, :cond_2

    .line 81
    check-cast v2, Ljava/lang/Integer;

    .end local v2    # "obj1":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-lez v5, :cond_2

    .line 82
    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/cerience/reader/pdf/OutlineItem;->startsOpen:Z

    .line 85
    :cond_2
    return-void

    .line 50
    .restart local v0    # "buf":Ljava/lang/StringBuffer;
    .restart local v1    # "i":I
    .restart local v3    # "s":Ljava/lang/String;
    .restart local v4    # "titleLen":I
    :cond_3
    mul-int/lit8 v5, v1, 0x2

    add-int/lit8 v5, v5, 0x2

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    .line 51
    mul-int/lit8 v6, v1, 0x2

    add-int/lit8 v6, v6, 0x3

    invoke-virtual {v3, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v5, v6

    int-to-char v5, v5

    .line 50
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 49
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 54
    .end local v1    # "i":I
    .end local v4    # "titleLen":I
    :cond_4
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    .line 55
    .restart local v4    # "titleLen":I
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_3
    if-ge v1, v4, :cond_0

    .line 56
    sget-object v5, Lcom/cerience/reader/pdf/PDFDocEncoding;->enc:[I

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    and-int/lit16 v6, v6, 0xff

    aget v5, v5, v6

    int-to-char v5, v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 55
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 61
    .end local v0    # "buf":Ljava/lang/StringBuffer;
    .end local v1    # "i":I
    .end local v3    # "s":Ljava/lang/String;
    .end local v4    # "titleLen":I
    .restart local v2    # "obj1":Ljava/lang/Object;
    :cond_5
    const-string v5, ""

    iput-object v5, p0, Lcom/cerience/reader/pdf/OutlineItem;->title:Ljava/lang/String;

    goto :goto_1

    .line 66
    :cond_6
    const-string v5, "/A"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 67
    invoke-static {v2, v7}, Lcom/cerience/reader/pdf/LinkAction;->parseAction(Ljava/lang/Object;Ljava/lang/String;)Lcom/cerience/reader/pdf/LinkAction;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/pdf/OutlineItem;->action:Lcom/cerience/reader/pdf/LinkAction;

    goto :goto_2
.end method

.method static readItemList(Ljava/lang/Object;Ljava/lang/Object;Lcom/cerience/reader/pdf/XRef;)Ljava/util/Vector;
    .locals 8
    .param p0, "firstItemRef"    # Ljava/lang/Object;
    .param p1, "lastItemRef"    # Ljava/lang/Object;
    .param p2, "xrefA"    # Lcom/cerience/reader/pdf/XRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Lcom/cerience/reader/pdf/XRef;",
            ")",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/OutlineItem;",
            ">;"
        }
    .end annotation

    .prologue
    .line 94
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    .line 95
    .local v3, "items":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/OutlineItem;>;"
    move-object v5, p0

    .line 96
    .local v5, "p":Ljava/lang/Object;
    :goto_0
    instance-of v6, v5, Lcom/cerience/reader/pdf/PDFRef;

    if-nez v6, :cond_1

    .line 112
    .end local v5    # "p":Ljava/lang/Object;
    :cond_0
    :goto_1
    return-object v3

    .restart local v5    # "p":Ljava/lang/Object;
    :cond_1
    move-object v6, v5

    .line 97
    check-cast v6, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {p2, v6}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj":Ljava/lang/Object;
    instance-of v6, v4, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v6, :cond_0

    .line 101
    :try_start_0
    new-instance v2, Lcom/cerience/reader/pdf/OutlineItem;

    check-cast v4, Lcom/cerience/reader/pdf/PDFDict;

    .end local v4    # "obj":Ljava/lang/Object;
    invoke-direct {v2, v4, p2}, Lcom/cerience/reader/pdf/OutlineItem;-><init>(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/XRef;)V

    .line 102
    .local v2, "item":Lcom/cerience/reader/pdf/OutlineItem;
    invoke-virtual {v3, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 103
    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    .end local v5    # "p":Ljava/lang/Object;
    move-object v0, p1

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    move-object v6, v0

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/PDFRef;->equals(Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 106
    iget-object v5, v2, Lcom/cerience/reader/pdf/OutlineItem;->nextRef:Ljava/lang/Object;
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .restart local v5    # "p":Ljava/lang/Object;
    goto :goto_0

    .line 107
    .end local v2    # "item":Lcom/cerience/reader/pdf/OutlineItem;
    .end local v5    # "p":Ljava/lang/Object;
    :catch_0
    move-exception v1

    .line 108
    .local v1, "exc":Lcom/cerience/reader/pdf/SyntaxException;
    const/4 v6, -0x1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1
.end method


# virtual methods
.method public close()V
    .locals 1

    .prologue
    .line 122
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/OutlineItem;->kids:Ljava/util/Vector;

    .line 123
    return-void
.end method

.method public getAction()Lcom/cerience/reader/pdf/LinkAction;
    .locals 1

    .prologue
    .line 130
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutlineItem;->action:Lcom/cerience/reader/pdf/LinkAction;

    return-object v0
.end method

.method public getKids()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/OutlineItem;",
            ">;"
        }
    .end annotation

    .prologue
    .line 142
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutlineItem;->kids:Ljava/util/Vector;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .prologue
    .line 126
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutlineItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hasKids()Z
    .locals 1

    .prologue
    .line 138
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutlineItem;->firstRef:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    return v0
.end method

.method isOpen()Z
    .locals 1

    .prologue
    .line 134
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/OutlineItem;->startsOpen:Z

    return v0
.end method

.method public open()V
    .locals 3

    .prologue
    .line 116
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutlineItem;->kids:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutlineItem;->firstRef:Ljava/lang/Object;

    iget-object v1, p0, Lcom/cerience/reader/pdf/OutlineItem;->lastRef:Ljava/lang/Object;

    iget-object v2, p0, Lcom/cerience/reader/pdf/OutlineItem;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/pdf/OutlineItem;->readItemList(Ljava/lang/Object;Ljava/lang/Object;Lcom/cerience/reader/pdf/XRef;)Ljava/util/Vector;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/OutlineItem;->kids:Ljava/util/Vector;

    .line 119
    :cond_0
    return-void
.end method
