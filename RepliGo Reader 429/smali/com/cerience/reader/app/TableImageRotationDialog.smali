.class public final Lcom/cerience/reader/app/TableImageRotationDialog;
.super Ljava/lang/Object;

.method public static show(Landroid/content/Context;)V
    .locals 8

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
    if-ne v2, v4, :label_0_plain
    const-string v5, "🟢 0°"
    goto :label_0_set
:label_0_plain
    const-string v5, "0°"
:label_0_set
    aput-object v5, v3, v4

    const/4 v4, 0x1
    if-ne v2, v4, :label_90_plain
    const-string v5, "🟢 90°"
    goto :label_90_set
:label_90_plain
    const-string v5, "90°"
:label_90_set
    aput-object v5, v3, v4

    const/4 v4, 0x2
    if-ne v2, v4, :label_180_plain
    const-string v5, "🟢 180°"
    goto :label_180_set
:label_180_plain
    const-string v5, "180°"
:label_180_set
    aput-object v5, v3, v4

    const/4 v4, 0x3
    if-ne v2, v4, :label_270_plain
    const-string v5, "🟢 270°"
    goto :label_270_set
:label_270_plain
    const-string v5, "270°"
:label_270_set
    aput-object v5, v3, v4

    new-instance v4, Lcom/cerience/reader/app/TableImageRotationDialog$1;
    invoke-direct {v4, p0}, Lcom/cerience/reader/app/TableImageRotationDialog$1;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, v3, v2, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    move-result-object v1
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x43340000
    mul-float/2addr v4, v3
    float-to-int v4, v4
    const/4 v5, -0x2
    invoke-virtual {v2, v4, v5}, Landroid/view/Window;->setLayout(II)V

    const/16 v4, 0x35
    invoke-virtual {v2, v4}, Landroid/view/Window;->setGravity(I)V

    const/high16 v4, 0x42600000
    mul-float/2addr v4, v3
    float-to-int v4, v4
    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v5
    iput v4, v5, Landroid/view/WindowManager$LayoutParams;->y:I
    invoke-virtual {v2, v5}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    return-void
.end method
