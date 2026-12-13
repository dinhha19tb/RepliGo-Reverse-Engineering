.class final Lcom/cerience/reader/app/BlockZoomDialog$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private final dialog:Landroid/app/Dialog;

.method constructor <init>(Landroid/app/Dialog;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/cerience/reader/app/BlockZoomDialog$1;->dialog:Landroid/app/Dialog;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    iget-object v0, p0, Lcom/cerience/reader/app/BlockZoomDialog$1;->dialog:Landroid/app/Dialog;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
:done
    return-void
.end method
