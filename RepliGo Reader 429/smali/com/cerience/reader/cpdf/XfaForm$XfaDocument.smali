.class Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;
.super Ljava/lang/Object;
.source "XfaForm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/XfaForm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "XfaDocument"
.end annotation


# instance fields
.field data:Lorg/w3c/dom/Element;

.field dataset:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

.field datasets:Lorg/w3c/dom/Element;

.field doc:Lorg/w3c/dom/Document;

.field footer:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

.field header:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

.field final synthetic this$0:Lcom/cerience/reader/cpdf/XfaForm;


# direct methods
.method private constructor <init>(Lcom/cerience/reader/cpdf/XfaForm;)V
    .locals 0

    .prologue
    .line 77
    iput-object p1, p0, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->this$0:Lcom/cerience/reader/cpdf/XfaForm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/cpdf/XfaForm;Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;)V
    .locals 0

    .prologue
    .line 77
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;-><init>(Lcom/cerience/reader/cpdf/XfaForm;)V

    return-void
.end method
