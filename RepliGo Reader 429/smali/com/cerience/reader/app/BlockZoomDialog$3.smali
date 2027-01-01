.class public final Lcom/cerience/reader/app/BlockZoomDialog$3;
.super Ljava/lang/Object;
.field private final context:Landroid/content/Context;
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/cerience/reader/app/BlockZoomDialog$3;->context:Landroid/content/Context;
    return-void
.end method
.method public getRotation()I
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    .locals 3
    iget-object v0, p0, Lcom/cerience/reader/app/BlockZoomDialog$3;->context:Landroid/content/Context;
    const-string v1, "repligo_table_image_rotation"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "rotation"
    const/4 v2, -0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method
.method public saveRotation(I)V
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    .locals 3
    iget-object v0, p0, Lcom/cerience/reader/app/BlockZoomDialog$3;->context:Landroid/content/Context;
    const-string v1, "repligo_table_image_rotation"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "rotation"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method