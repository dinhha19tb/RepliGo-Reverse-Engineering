.class Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;
.super Landroid/os/ResultReceiver;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->openKeyboard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;Landroid/os/Handler;)V
    .locals 0
    .param p2, "$anonymous0"    # Landroid/os/Handler;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    .line 1339
    invoke-direct {p0, p2}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;
    .locals 1

    .prologue
    .line 1339
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    return-object v0
.end method


# virtual methods
.method protected onReceiveResult(ILandroid/os/Bundle;)V
    .locals 4
    .param p1, "resultCode"    # I
    .param p2, "resultData"    # Landroid/os/Bundle;

    .prologue
    .line 1342
    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    if-nez p1, :cond_1

    .line 1344
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    move-result-object v0

    new-instance v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2$1;-><init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;)V

    .line 1351
    const-wide/16 v2, 0x1f4

    .line 1344
    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1353
    :cond_1
    return-void
.end method
