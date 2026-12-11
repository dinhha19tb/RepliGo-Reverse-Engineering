.class Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1$1;
.super Ljava/lang/Object;
.source "AnnotSelector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->afterTextChanged(Landroid/text/Editable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1$1;->this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;

    .line 1253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 1255
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1$1;->this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$4(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I

    move-result v0

    .line 1256
    .local v0, "curSize":I
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1$1;->this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$2(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I

    move-result v1

    if-le v0, v1, :cond_0

    .line 1257
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1$1;->this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$5(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;Z)V

    .line 1258
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1$1;->this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$6(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;I)V

    .line 1260
    :cond_0
    return-void
.end method
