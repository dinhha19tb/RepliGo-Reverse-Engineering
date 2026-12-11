.class Lcom/cerience/reader/app/SettingsScreen$4$1;
.super Ljava/lang/Object;
.source "SettingsScreen.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SettingsScreen$4;->onPreferenceClick(Landroid/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/SettingsScreen$4;

.field private final synthetic val$cacheSizePref:Landroid/preference/ListPreference;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SettingsScreen$4;Landroid/preference/ListPreference;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SettingsScreen$4$1;->this$1:Lcom/cerience/reader/app/SettingsScreen$4;

    iput-object p2, p0, Lcom/cerience/reader/app/SettingsScreen$4$1;->val$cacheSizePref:Landroid/preference/ListPreference;

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 122
    iget-object v0, p0, Lcom/cerience/reader/app/SettingsScreen$4$1;->this$1:Lcom/cerience/reader/app/SettingsScreen$4;

    invoke-static {v0}, Lcom/cerience/reader/app/SettingsScreen$4;->access$0(Lcom/cerience/reader/app/SettingsScreen$4;)Lcom/cerience/reader/app/SettingsScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/SettingsScreen$4$1;->val$cacheSizePref:Landroid/preference/ListPreference;

    const-wide/16 v2, -0x1

    invoke-static {v0, v1, v2, v3}, Lcom/cerience/reader/app/SettingsScreen;->access$0(Lcom/cerience/reader/app/SettingsScreen;Landroid/preference/ListPreference;J)V

    .line 123
    return-void
.end method
