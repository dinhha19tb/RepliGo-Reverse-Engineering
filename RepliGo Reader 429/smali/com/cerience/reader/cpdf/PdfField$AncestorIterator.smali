.class public Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;
.super Ljava/lang/Object;
.source "PdfField.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AncestorIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator",
        "<",
        "Lcom/cerience/reader/cpdf/PdfField;",
        ">;",
        "Ljava/lang/Iterable",
        "<",
        "Lcom/cerience/reader/cpdf/PdfField;",
        ">;"
    }
.end annotation


# instance fields
.field private _next:Lcom/cerience/reader/cpdf/PdfField;

.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfField;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField;)V
    .locals 0
    .param p2, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 1049
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;->this$0:Lcom/cerience/reader/cpdf/PdfField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1050
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;->_next:Lcom/cerience/reader/cpdf/PdfField;

    .line 1051
    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .prologue
    .line 1055
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;->_next:Lcom/cerience/reader/cpdf/PdfField;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1072
    return-object p0
.end method

.method public next()Lcom/cerience/reader/cpdf/PdfField;
    .locals 2

    .prologue
    .line 1060
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;->_next:Lcom/cerience/reader/cpdf/PdfField;

    .line 1061
    .local v0, "result":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getParent()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;->_next:Lcom/cerience/reader/cpdf/PdfField;

    .line 1062
    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;->next()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 0

    .prologue
    .line 1068
    return-void
.end method
