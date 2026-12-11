.class Lcom/cerience/reader/app/RenderView$13;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Lcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->showColorPicker(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field private final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$13;->this$0:Lcom/cerience/reader/app/RenderView;

    iput p2, p0, Lcom/cerience/reader/app/RenderView$13;->val$type:I

    .line 4638
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorChange(I)V
    .locals 2
    .param p1, "color"    # I

    .prologue
    .line 4640
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$13;->this$0:Lcom/cerience/reader/app/RenderView;

    iget v1, p0, Lcom/cerience/reader/app/RenderView$13;->val$type:I

    invoke-static {v0, v1, p1}, Lcom/cerience/reader/app/RenderView;->access$33(Lcom/cerience/reader/app/RenderView;II)V

    .line 4641
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$13;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ObjectSelector;->refresh()V

    .line 4642
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$13;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v0, v0, Lcom/cerience/reader/app/AnnotSelector;

    if-eqz v0, :cond_0

    .line 4643
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$13;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->redrawAnnotations()V

    .line 4645
    :goto_0
    return-void

    .line 4644
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$13;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_0
.end method
