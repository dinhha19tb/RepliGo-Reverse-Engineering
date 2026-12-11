.class Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
.super Ljava/lang/Object;
.source "TextBoxRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/TextBoxRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FontSpan"
.end annotation


# instance fields
.field end:I

.field font:Lcom/cerience/reader/cpdf/BaseFont;

.field start:I

.field final synthetic this$0:Lcom/cerience/reader/cpdf/TextBoxRenderer;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/TextBoxRenderer;Lcom/cerience/reader/cpdf/BaseFont;II)V
    .locals 0
    .param p2, "font"    # Lcom/cerience/reader/cpdf/BaseFont;
    .param p3, "start"    # I
    .param p4, "end"    # I

    .prologue
    .line 48
    iput-object p1, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;->this$0:Lcom/cerience/reader/cpdf/TextBoxRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p2, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;->font:Lcom/cerience/reader/cpdf/BaseFont;

    .line 50
    iput p3, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;->start:I

    .line 51
    iput p4, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;->end:I

    .line 52
    return-void
.end method
