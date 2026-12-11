.class Lcom/cerience/reader/app/RenderView$11;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->showAuthorPrompt()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$11;->this$0:Lcom/cerience/reader/app/RenderView;

    .line 3553
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 3556
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$11;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/RenderScreen;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderScreen;->showSettings()V

    .line 3557
    return-void
.end method
