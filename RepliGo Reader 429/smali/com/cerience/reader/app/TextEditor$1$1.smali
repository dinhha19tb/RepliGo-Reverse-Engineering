.class Lcom/cerience/reader/app/TextEditor$1$1;
.super Ljava/lang/Object;
.source "TextEditor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/TextEditor$1;->onReceiveResult(ILandroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/TextEditor$1;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$1$1;->this$1:Lcom/cerience/reader/app/TextEditor$1;

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 195
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$1$1;->this$1:Lcom/cerience/reader/app/TextEditor$1;

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor$1;->access$0(Lcom/cerience/reader/app/TextEditor$1;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/TextEditor;->calcSoftKeyboardSize()I

    move-result v0

    .line 196
    .local v0, "size":I
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$1$1;->this$1:Lcom/cerience/reader/app/TextEditor$1;

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor$1;->access$0(Lcom/cerience/reader/app/TextEditor$1;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor;->access$6(Lcom/cerience/reader/app/TextEditor;)I

    move-result v1

    if-eq v1, v0, :cond_0

    .line 197
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$1$1;->this$1:Lcom/cerience/reader/app/TextEditor$1;

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor$1;->access$0(Lcom/cerience/reader/app/TextEditor$1;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/TextEditor;->setSoftKeyboardSize(I)V

    .line 199
    :cond_0
    return-void
.end method
