.class Lcom/cerience/reader/app/RenderScreen$3;
.super Ljava/lang/Object;
.source "RenderScreen.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderScreen;->showSaveAs(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderScreen;

.field private final synthetic val$exit:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderScreen;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderScreen$3;->this$0:Lcom/cerience/reader/app/RenderScreen;

    iput-boolean p2, p0, Lcom/cerience/reader/app/RenderScreen$3;->val$exit:Z

    .line 724
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 727
    iget-object v0, p0, Lcom/cerience/reader/app/RenderScreen$3;->this$0:Lcom/cerience/reader/app/RenderScreen;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderScreen;->access$0(Lcom/cerience/reader/app/RenderScreen;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    iget-boolean v1, p0, Lcom/cerience/reader/app/RenderScreen$3;->val$exit:Z

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->closeDoc(Z)V

    .line 728
    return-void
.end method
