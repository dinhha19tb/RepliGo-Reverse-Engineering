.class Lcom/cerience/reader/app/RenderView$14;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->showThicknessPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field private final synthetic val$allowNoBorder:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$14;->this$0:Lcom/cerience/reader/app/RenderView;

    iput-boolean p2, p0, Lcom/cerience/reader/app/RenderView$14;->val$allowNoBorder:Z

    .line 4742
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "item"    # I

    .prologue
    .line 4745
    iget-boolean v1, p0, Lcom/cerience/reader/app/RenderView$14;->val$allowNoBorder:Z

    if-nez v1, :cond_0

    .line 4746
    add-int/lit8 p2, p2, 0x1

    .line 4747
    :cond_0
    packed-switch p2, :pswitch_data_0

    .line 4761
    const/high16 v0, 0x3f800000    # 1.0f

    .line 4763
    .local v0, "lineWidth":F
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$14;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/RenderView;->setToolLineWidth(F)V

    .line 4764
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$14;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v1}, Lcom/cerience/reader/app/ObjectSelector;->refresh()V

    .line 4765
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$14;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v1, v1, Lcom/cerience/reader/app/AnnotSelector;

    if-eqz v1, :cond_1

    .line 4766
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$14;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->redrawAnnotations()V

    .line 4768
    :goto_1
    return-void

    .line 4748
    .end local v0    # "lineWidth":F
    :pswitch_0
    const/4 v0, 0x0

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4749
    .end local v0    # "lineWidth":F
    :pswitch_1
    const/high16 v0, 0x3f000000    # 0.5f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4750
    .end local v0    # "lineWidth":F
    :pswitch_2
    const/high16 v0, 0x3f800000    # 1.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4751
    .end local v0    # "lineWidth":F
    :pswitch_3
    const/high16 v0, 0x40000000    # 2.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4752
    .end local v0    # "lineWidth":F
    :pswitch_4
    const/high16 v0, 0x40400000    # 3.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4753
    .end local v0    # "lineWidth":F
    :pswitch_5
    const/high16 v0, 0x40800000    # 4.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4754
    .end local v0    # "lineWidth":F
    :pswitch_6
    const/high16 v0, 0x40a00000    # 5.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4755
    .end local v0    # "lineWidth":F
    :pswitch_7
    const/high16 v0, 0x40c00000    # 6.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4756
    .end local v0    # "lineWidth":F
    :pswitch_8
    const/high16 v0, 0x40e00000    # 7.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4757
    .end local v0    # "lineWidth":F
    :pswitch_9
    const/high16 v0, 0x41000000    # 8.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4758
    .end local v0    # "lineWidth":F
    :pswitch_a
    const/high16 v0, 0x41100000    # 9.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4759
    .end local v0    # "lineWidth":F
    :pswitch_b
    const/high16 v0, 0x41200000    # 10.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4760
    .end local v0    # "lineWidth":F
    :pswitch_c
    const/high16 v0, 0x41300000    # 11.0f

    .restart local v0    # "lineWidth":F
    goto :goto_0

    .line 4767
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$14;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_1

    .line 4747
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
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
    .end packed-switch
.end method
