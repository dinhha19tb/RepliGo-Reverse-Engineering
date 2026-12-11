.class Lcom/cerience/reader/app/TextEditor$1;
.super Landroid/os/ResultReceiver;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/TextEditor;->openKeyboard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/TextEditor;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor;Landroid/os/Handler;)V
    .locals 0
    .param p2, "$anonymous0"    # Landroid/os/Handler;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$1;->this$0:Lcom/cerience/reader/app/TextEditor;

    .line 188
    invoke-direct {p0, p2}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/TextEditor$1;)Lcom/cerience/reader/app/TextEditor;
    .locals 1

    .prologue
    .line 188
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$1;->this$0:Lcom/cerience/reader/app/TextEditor;

    return-object v0
.end method


# virtual methods
.method protected onReceiveResult(ILandroid/os/Bundle;)V
    .locals 4
    .param p1, "resultCode"    # I
    .param p2, "resultData"    # Landroid/os/Bundle;

    .prologue
    .line 191
    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    if-nez p1, :cond_1

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$1;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$5(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    move-result-object v0

    new-instance v1, Lcom/cerience/reader/app/TextEditor$1$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/TextEditor$1$1;-><init>(Lcom/cerience/reader/app/TextEditor$1;)V

    .line 200
    const-wide/16 v2, 0x1f4

    .line 193
    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 202
    :cond_1
    return-void
.end method
