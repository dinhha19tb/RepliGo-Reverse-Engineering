.class Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
.super Ljava/lang/Object;
.source "XfaForm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/XfaForm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "XfaPacket"
.end annotation


# instance fields
.field name:Lcom/cerience/reader/cpdf/ParseObject$ParseString;

.field stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

.field streamRef:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/cpdf/ParseObject$ParseString;Lcom/cerience/reader/cpdf/ParseObject$ParseStream;Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;)V
    .locals 0
    .param p1, "n"    # Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    .param p2, "s"    # Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    .param p3, "r"    # Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    .prologue
    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->name:Lcom/cerience/reader/cpdf/ParseObject$ParseString;

    .line 71
    iput-object p2, p0, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    .line 72
    iput-object p3, p0, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->streamRef:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    .line 73
    return-void
.end method
