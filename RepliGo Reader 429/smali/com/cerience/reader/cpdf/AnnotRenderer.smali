.class public abstract Lcom/cerience/reader/cpdf/AnnotRenderer;
.super Ljava/lang/Object;
.source "AnnotRenderer.java"


# instance fields
.field annot:Lcom/cerience/reader/cpdf/PdfAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 0
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/cerience/reader/cpdf/AnnotRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 34
    return-void
.end method

.method static createInstance(Lcom/cerience/reader/cpdf/PdfAnnot;)Lcom/cerience/reader/cpdf/AnnotRenderer;
    .locals 1
    .param p0, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 25
    instance-of v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    if-eqz v0, :cond_0

    .line 26
    new-instance v0, Lcom/cerience/reader/cpdf/TextBoxRenderer;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 29
    :goto_0
    return-object v0

    .line 27
    :cond_0
    instance-of v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;

    if-eqz v0, :cond_1

    .line 28
    new-instance v0, Lcom/cerience/reader/cpdf/DrawingRenderer;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/DrawingRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfAnnot;)V

    goto :goto_0

    .line 29
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method protected abstract renderAppearanceStream(Ljava/io/DataOutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "IZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end method

.method public renderToStream(Lcom/cerience/reader/render/XYRect;)[B
    .locals 4
    .param p1, "userRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 39
    const/4 v2, 0x0

    .line 41
    .local v2, "result":[B
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 42
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 43
    .local v1, "dos":Ljava/io/DataOutputStream;
    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/AnnotRenderer;->renderAppearanceStream(Ljava/io/DataOutputStream;)V

    .line 44
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 45
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V

    .line 46
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 48
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "dos":Ljava/io/DataOutputStream;
    :goto_0
    return-object v2

    .line 47
    :catch_0
    move-exception v3

    goto :goto_0
.end method
