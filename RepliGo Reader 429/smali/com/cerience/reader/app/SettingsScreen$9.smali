.class Lcom/cerience/reader/app/SettingsScreen$9;
.super Ljava/lang/Object;
.source "SettingsScreen.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SettingsScreen;->onInit(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SettingsScreen;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SettingsScreen;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SettingsScreen$9;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 2
    .param p1, "preference"    # Landroid/preference/Preference;

    .prologue
    .line 354
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 355
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.speech.tts.engine.INSTALL_TTS_DATA"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 356
    iget-object v1, p0, Lcom/cerience/reader/app/SettingsScreen$9;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/SettingsScreen;->startActivity(Landroid/content/Intent;)V

    .line 357
    const/4 v1, 0x1

    return v1
.end method
