.class public Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;
.super Ljava/lang/Object;
.source "PdfField.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FieldOrWidget"
.end annotation


# instance fields
.field private field:Lcom/cerience/reader/cpdf/PdfField;

.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfField;

.field private widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/cpdf/PdfField;Ljava/lang/Object;)V
    .locals 1
    .param p2, "fieldOrWidget"    # Ljava/lang/Object;

    .prologue
    .line 113
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->this$0:Lcom/cerience/reader/cpdf/PdfField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    instance-of v0, p2, Lcom/cerience/reader/cpdf/PdfField;

    if-eqz v0, :cond_1

    .line 115
    check-cast p2, Lcom/cerience/reader/cpdf/PdfField;

    .end local p2    # "fieldOrWidget":Ljava/lang/Object;
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->field:Lcom/cerience/reader/cpdf/PdfField;

    .line 118
    :cond_0
    :goto_0
    return-void

    .line 116
    .restart local p2    # "fieldOrWidget":Ljava/lang/Object;
    :cond_1
    instance-of v0, p2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    if-eqz v0, :cond_0

    .line 117
    check-cast p2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .end local p2    # "fieldOrWidget":Ljava/lang/Object;
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    goto :goto_0
.end method


# virtual methods
.method public getField()Lcom/cerience/reader/cpdf/PdfField;
    .locals 1

    .prologue
    .line 126
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->field:Lcom/cerience/reader/cpdf/PdfField;

    return-object v0
.end method

.method public getWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .locals 1

    .prologue
    .line 129
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    return-object v0
.end method

.method public isField()Z
    .locals 1

    .prologue
    .line 120
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->field:Lcom/cerience/reader/cpdf/PdfField;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isWidget()Z
    .locals 1

    .prologue
    .line 123
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
