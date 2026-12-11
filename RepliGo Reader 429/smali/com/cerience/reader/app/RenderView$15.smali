.class Lcom/cerience/reader/app/RenderView$15;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->showFontSizePicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field private final synthetic val$annot:Lcom/cerience/reader/cpdf/PdfAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$15;->this$0:Lcom/cerience/reader/app/RenderView;

    iput-object p2, p0, Lcom/cerience/reader/app/RenderView$15;->val$annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 4814
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "item"    # I

    .prologue
    .line 4817
    packed-switch p2, :pswitch_data_0

    .line 4827
    const/16 v0, 0xc

    .line 4829
    .local v0, "size":I
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$15;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    int-to-float v2, v0

    invoke-static {v1, v2}, Lcom/cerience/reader/app/Prefs;->setTextBoxFontSize(Landroid/content/Context;F)V

    .line 4830
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$15;->val$annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v1, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    int-to-float v2, v0

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setFontSize(F)V

    .line 4831
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$15;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v1}, Lcom/cerience/reader/app/ObjectSelector;->refresh()V

    .line 4832
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$15;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->redrawAnnotations()V

    .line 4833
    return-void

    .line 4818
    .end local v0    # "size":I
    :pswitch_0
    const/16 v0, 0x8

    .restart local v0    # "size":I
    goto :goto_0

    .line 4819
    .end local v0    # "size":I
    :pswitch_1
    const/16 v0, 0x9

    .restart local v0    # "size":I
    goto :goto_0

    .line 4820
    .end local v0    # "size":I
    :pswitch_2
    const/16 v0, 0xa

    .restart local v0    # "size":I
    goto :goto_0

    .line 4821
    .end local v0    # "size":I
    :pswitch_3
    const/16 v0, 0xc

    .restart local v0    # "size":I
    goto :goto_0

    .line 4822
    .end local v0    # "size":I
    :pswitch_4
    const/16 v0, 0xe

    .restart local v0    # "size":I
    goto :goto_0

    .line 4823
    .end local v0    # "size":I
    :pswitch_5
    const/16 v0, 0x10

    .restart local v0    # "size":I
    goto :goto_0

    .line 4824
    .end local v0    # "size":I
    :pswitch_6
    const/16 v0, 0x12

    .restart local v0    # "size":I
    goto :goto_0

    .line 4825
    .end local v0    # "size":I
    :pswitch_7
    const/16 v0, 0x14

    .restart local v0    # "size":I
    goto :goto_0

    .line 4826
    .end local v0    # "size":I
    :pswitch_8
    const/16 v0, 0x18

    .restart local v0    # "size":I
    goto :goto_0

    .line 4817
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method
