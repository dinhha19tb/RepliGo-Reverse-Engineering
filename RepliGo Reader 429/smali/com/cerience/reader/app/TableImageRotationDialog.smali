.class public final Lcom/cerience/reader/app/TableImageRotationDialog;
.super Ljava/lang/Object;

.method public static show(Landroid/content/Context;)V
    .locals 5
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v1, "Table/Image Rotate"
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    const/4 v1, 0x4
    new-array v1, v1, [Ljava/lang/CharSequence;
    const/4 v2, 0x0
    const-string v3, "0°"
    aput-object v3, v1, v2
    const/4 v2, 0x1
    const-string v3, "90°"
    aput-object v3, v1, v2
    const/4 v2, 0x2
    const-string v3, "180°"
    aput-object v3, v1, v2
    const/4 v2, 0x3
    const-string v3, "270°"
    aput-object v3, v1, v2
    new-instance v2, Lcom/cerience/reader/app/TableImageRotationDialog$1;
    invoke-direct {v2, p0}, Lcom/cerience/reader/app/TableImageRotationDialog$1;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v1, "Cancel"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method
