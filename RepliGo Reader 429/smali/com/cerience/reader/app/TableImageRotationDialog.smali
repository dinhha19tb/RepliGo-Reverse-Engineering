.class public final Lcom/cerience/reader/app/TableImageRotationDialog;
.super Ljava/lang/Object;

.method public static show(Landroid/content/Context;)V
    .locals 6
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v1, "Table/Image Rotate"
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    const-string v1, "repligo_table_image_rotation"
    const/4 v2, 0x0
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "rotation"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    div-int/lit8 v2, v2, 0x5a
    if-ltz v2, :default_choice
    const/4 v3, 0x3
    if-le v2, v3, :choice_ready
:default_choice
    const/4 v2, 0x0
:choice_ready
    const/4 v3, 0x4
    new-array v3, v3, [Ljava/lang/CharSequence;
    const/4 v4, 0x0
    const-string v5, "0°"
    aput-object v5, v3, v4
    const/4 v4, 0x1
    const-string v5, "90°"
    aput-object v5, v3, v4
    const/4 v4, 0x2
    const-string v5, "180°"
    aput-object v5, v3, v4
    const/4 v4, 0x3
    const-string v5, "270°"
    aput-object v5, v3, v4
    new-instance v4, Lcom/cerience/reader/app/TableImageRotationDialog$1;
    invoke-direct {v4, p0}, Lcom/cerience/reader/app/TableImageRotationDialog$1;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, v3, v2, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v1, "Cancel"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method