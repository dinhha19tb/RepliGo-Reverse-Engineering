.class Lcom/cerience/reader/app/SettingsScreen$2;
.super Ljava/lang/Object;
.source "SettingsScreen.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SettingsScreen;->onCreate(Landroid/os/Bundle;)V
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
    iput-object p1, p0, Lcom/cerience/reader/app/SettingsScreen$2;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 1
    .param p1, "preference"    # Landroid/preference/Preference;

    .prologue
    .line 84
    iget-object v0, p0, Lcom/cerience/reader/app/SettingsScreen$2;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    invoke-static {v0}, Lcom/cerience/reader/app/Utils;->showRegisterDlg(Landroid/content/Context;)V

    .line 85
    const/4 v0, 0x1

    return v0
.end method
