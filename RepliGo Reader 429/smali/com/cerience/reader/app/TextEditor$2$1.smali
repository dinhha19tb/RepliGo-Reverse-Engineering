.class Lcom/cerience/reader/app/TextEditor$2$1;
.super Ljava/lang/Object;
.source "TextEditor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/TextEditor$2;->afterTextChanged(Landroid/text/Editable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/TextEditor$2;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor$2;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$2$1;->this$1:Lcom/cerience/reader/app/TextEditor$2;

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 324
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$2$1;->this$1:Lcom/cerience/reader/app/TextEditor$2;

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor$2;->access$0(Lcom/cerience/reader/app/TextEditor$2;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/TextEditor;->calcSoftKeyboardSize()I

    move-result v0

    .line 325
    .local v0, "curSize":I
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$2$1;->this$1:Lcom/cerience/reader/app/TextEditor$2;

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor$2;->access$0(Lcom/cerience/reader/app/TextEditor$2;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor;->access$6(Lcom/cerience/reader/app/TextEditor;)I

    move-result v1

    if-le v0, v1, :cond_0

    .line 326
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$2$1;->this$1:Lcom/cerience/reader/app/TextEditor$2;

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor$2;->access$0(Lcom/cerience/reader/app/TextEditor$2;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/cerience/reader/app/TextEditor;->access$9(Lcom/cerience/reader/app/TextEditor;Z)V

    .line 327
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$2$1;->this$1:Lcom/cerience/reader/app/TextEditor$2;

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor$2;->access$0(Lcom/cerience/reader/app/TextEditor$2;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/TextEditor;->setSoftKeyboardSize(I)V

    .line 329
    :cond_0
    return-void
.end method
