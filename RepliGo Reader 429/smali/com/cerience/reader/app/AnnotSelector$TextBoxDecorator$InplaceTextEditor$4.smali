.class Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$4;
.super Ljava/lang/Object;
.source "AnnotSelector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->drawCursor()V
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
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$4;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    .line 1620
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1622
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$4;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$6(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;I)V

    .line 1623
    return-void
.end method
