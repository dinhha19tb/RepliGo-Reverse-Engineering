.class Lcom/cerience/reader/app/RenderView$5;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->closeDocWithSave(Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field private final synthetic val$exit:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$5;->this$0:Lcom/cerience/reader/app/RenderView;

    iput-boolean p2, p0, Lcom/cerience/reader/app/RenderView$5;->val$exit:Z

    .line 921
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 923
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$5;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-boolean v1, p0, Lcom/cerience/reader/app/RenderView$5;->val$exit:Z

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->closeDoc(Z)V

    .line 924
    return-void
.end method
