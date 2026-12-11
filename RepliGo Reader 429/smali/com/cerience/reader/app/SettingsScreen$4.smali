.class Lcom/cerience/reader/app/SettingsScreen$4;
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

.field private final synthetic val$cacheSizePref:Landroid/preference/ListPreference;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SettingsScreen;Landroid/preference/ListPreference;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SettingsScreen$4;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    iput-object p2, p0, Lcom/cerience/reader/app/SettingsScreen$4;->val$cacheSizePref:Landroid/preference/ListPreference;

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/SettingsScreen$4;)Lcom/cerience/reader/app/SettingsScreen;
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lcom/cerience/reader/app/SettingsScreen$4;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    return-object v0
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 4
    .param p1, "preference"    # Landroid/preference/Preference;

    .prologue
    .line 116
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/cerience/reader/app/SettingsScreen$4;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 117
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v1, 0x1080027

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 118
    const v1, 0x7f040101

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 119
    const v1, 0x7f0400b6

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 120
    const v1, 0x7f0400cf

    new-instance v2, Lcom/cerience/reader/app/SettingsScreen$4$1;

    iget-object v3, p0, Lcom/cerience/reader/app/SettingsScreen$4;->val$cacheSizePref:Landroid/preference/ListPreference;

    invoke-direct {v2, p0, v3}, Lcom/cerience/reader/app/SettingsScreen$4$1;-><init>(Lcom/cerience/reader/app/SettingsScreen$4;Landroid/preference/ListPreference;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 125
    const v1, 0x7f0400b4

    new-instance v2, Lcom/cerience/reader/app/SettingsScreen$4$2;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/SettingsScreen$4$2;-><init>(Lcom/cerience/reader/app/SettingsScreen$4;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 130
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 131
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 132
    const/4 v1, 0x1

    return v1
.end method
