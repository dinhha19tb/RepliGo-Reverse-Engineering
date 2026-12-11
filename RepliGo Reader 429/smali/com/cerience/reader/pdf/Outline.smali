.class Lcom/cerience/reader/pdf/Outline;
.super Ljava/lang/Object;
.source "Outline.java"


# instance fields
.field private items:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/OutlineItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;Lcom/cerience/reader/pdf/XRef;)V
    .locals 2
    .param p1, "outlineObj"    # Ljava/lang/Object;
    .param p2, "xref"    # Lcom/cerience/reader/pdf/XRef;

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/Outline;->items:Ljava/util/Vector;

    .line 25
    instance-of v0, p1, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v0, :cond_0

    .line 31
    .end local p1    # "outlineObj":Ljava/lang/Object;
    :goto_0
    return-void

    .restart local p1    # "outlineObj":Ljava/lang/Object;
    :cond_0
    move-object v0, p1

    .line 28
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    const-string v1, "/First"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 29
    check-cast p1, Lcom/cerience/reader/pdf/PDFDict;

    .end local p1    # "outlineObj":Ljava/lang/Object;
    const-string v1, "/Last"

    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 28
    invoke-static {v0, v1, p2}, Lcom/cerience/reader/pdf/OutlineItem;->readItemList(Ljava/lang/Object;Ljava/lang/Object;Lcom/cerience/reader/pdf/XRef;)Ljava/util/Vector;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/Outline;->items:Ljava/util/Vector;

    goto :goto_0
.end method


# virtual methods
.method getItems()Ljava/util/Vector;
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
    .line 34
    iget-object v0, p0, Lcom/cerience/reader/pdf/Outline;->items:Ljava/util/Vector;

    return-object v0
.end method
