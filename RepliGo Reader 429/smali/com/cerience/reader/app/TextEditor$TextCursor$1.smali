.class Lcom/cerience/reader/app/TextEditor$TextCursor$1;
.super Ljava/lang/Object;
.source "TextEditor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/TextEditor$TextCursor;->start(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/TextEditor$TextCursor;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor$TextCursor;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$TextCursor$1;->this$1:Lcom/cerience/reader/app/TextEditor$TextCursor;

    .line 888
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 890
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor$1;->this$1:Lcom/cerience/reader/app/TextEditor$TextCursor;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/TextEditor$TextCursor;->invalidate(Z)V

    .line 891
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor$1;->this$1:Lcom/cerience/reader/app/TextEditor$TextCursor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor$TextCursor;->access$0(Lcom/cerience/reader/app/TextEditor$TextCursor;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 892
    return-void
.end method
