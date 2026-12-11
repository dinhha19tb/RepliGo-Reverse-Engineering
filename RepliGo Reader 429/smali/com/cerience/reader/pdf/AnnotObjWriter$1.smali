.class Lcom/cerience/reader/pdf/AnnotObjWriter$1;
.super Ljava/lang/Object;
.source "AnnotObjWriter.java"

# interfaces
.implements Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/pdf/AnnotObjWriter;->writePDF(Ljava/io/File;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/AnnotObjWriter;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$1;->this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Lcom/cerience/reader/cpdf/PdfField;)Z
    .locals 1
    .param p1, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 219
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfField;->isDirty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfField;->isMerged()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
