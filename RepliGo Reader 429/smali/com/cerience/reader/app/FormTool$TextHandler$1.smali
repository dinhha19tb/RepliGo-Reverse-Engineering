.class Lcom/cerience/reader/app/FormTool$TextHandler$1;
.super Ljava/lang/Object;
.source "FormTool.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FormTool$TextHandler;->onConfigurationChanged(Landroid/content/res/Configuration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/FormTool$TextHandler;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FormTool$TextHandler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FormTool$TextHandler$1;->this$1:Lcom/cerience/reader/app/FormTool$TextHandler;

    .line 669
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 671
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler$1;->this$1:Lcom/cerience/reader/app/FormTool$TextHandler;

    iget-object v0, v0, Lcom/cerience/reader/app/FormTool$TextHandler;->editor:Lcom/cerience/reader/app/TextEditor;

    iget-object v1, p0, Lcom/cerience/reader/app/FormTool$TextHandler$1;->this$1:Lcom/cerience/reader/app/FormTool$TextHandler;

    iget-object v1, v1, Lcom/cerience/reader/app/FormTool$TextHandler;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v1}, Lcom/cerience/reader/app/TextEditor;->calcSoftKeyboardSize()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/TextEditor;->setSoftKeyboardSize(I)V

    .line 672
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler$1;->this$1:Lcom/cerience/reader/app/FormTool$TextHandler;

    iget v0, v0, Lcom/cerience/reader/app/FormTool$TextHandler;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 674
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler$1;->this$1:Lcom/cerience/reader/app/FormTool$TextHandler;

    iget-object v0, v0, Lcom/cerience/reader/app/FormTool$TextHandler;->editor:Lcom/cerience/reader/app/TextEditor;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/TextEditor;->scrollToField(ZZ)Z

    .line 676
    :cond_0
    return-void
.end method
