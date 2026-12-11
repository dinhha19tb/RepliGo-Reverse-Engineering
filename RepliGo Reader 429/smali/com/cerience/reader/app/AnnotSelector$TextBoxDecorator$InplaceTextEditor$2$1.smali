.class Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2$1;
.super Ljava/lang/Object;
.source "AnnotSelector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;->onReceiveResult(ILandroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2$1;->this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;

    .line 1344
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1346
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2$1;->this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$4(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I

    move-result v0

    .line 1347
    .local v0, "size":I
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2$1;->this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$2(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I

    move-result v1

    if-eq v1, v0, :cond_0

    .line 1348
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2$1;->this$3:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$6(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;I)V

    .line 1350
    :cond_0
    return-void
.end method
