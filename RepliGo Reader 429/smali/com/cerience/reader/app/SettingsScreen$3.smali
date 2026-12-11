.class Lcom/cerience/reader/app/SettingsScreen$3;
.super Ljava/lang/Object;
.source "SettingsScreen.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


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
    iput-object p1, p0, Lcom/cerience/reader/app/SettingsScreen$3;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    iput-object p2, p0, Lcom/cerience/reader/app/SettingsScreen$3;->val$cacheSizePref:Landroid/preference/ListPreference;

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 4
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "newValue"    # Ljava/lang/Object;

    .prologue
    .line 103
    iget-object v0, p0, Lcom/cerience/reader/app/SettingsScreen$3;->this$0:Lcom/cerience/reader/app/SettingsScreen;

    iget-object v1, p0, Lcom/cerience/reader/app/SettingsScreen$3;->val$cacheSizePref:Landroid/preference/ListPreference;

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/cerience/reader/app/SettingsScreen;->access$0(Lcom/cerience/reader/app/SettingsScreen;Landroid/preference/ListPreference;J)V

    .line 104
    const/4 v0, 0x1

    return v0
.end method
