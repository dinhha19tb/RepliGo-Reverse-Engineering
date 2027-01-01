.class public final Lcom/cerience/reader/app/BlockZoomDialog$2;
.super Ljava/lang/Object;

.field private final dialog:Landroid/app/Dialog;

.method public constructor <init>(Landroid/app/Dialog;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/cerience/reader/app/BlockZoomDialog$2;->dialog:Landroid/app/Dialog;
    return-void
.end method

.method public close()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lcom/cerience/reader/app/BlockZoomDialog$2;->dialog:Landroid/app/Dialog;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
:done
    return-void
.end method
