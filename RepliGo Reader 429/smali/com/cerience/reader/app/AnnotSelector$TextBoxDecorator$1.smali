.class Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$1;
.super Ljava/lang/Object;
.source "AnnotSelector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->onConfigurationChanged(Landroid/content/res/Configuration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$1;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    .line 1057
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1059
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$1;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$11(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)V

    .line 1060
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$1;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 1062
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$1;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->scrollIntoView(Z)Z

    .line 1064
    :cond_0
    return-void
.end method
