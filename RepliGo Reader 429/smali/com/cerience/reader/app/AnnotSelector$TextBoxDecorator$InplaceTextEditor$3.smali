.class Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$3;
.super Ljava/lang/Object;
.source "AnnotSelector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->startCursor(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$3;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    .line 1588
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 1590
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$3;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->drawCursor()V

    .line 1592
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$3;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$10(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1593
    return-void
.end method
