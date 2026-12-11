.class public Lcom/cerience/reader/app/SettingsScreen;
.super Landroid/preference/PreferenceActivity;
.source "SettingsScreen.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# static fields
.field public static final EXTRA_CACHE_SETTINGS:Ljava/lang/String; = "cache_settings"

.field public static final EXTRA_GENERAL_SETTINGS:Ljava/lang/String; = "general_settings"


# instance fields
.field private readAloudLangPref:Landroid/preference/ListPreference;

.field private textToSpeech:Landroid/speech/tts/TextToSpeech;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/SettingsScreen;Landroid/preference/ListPreference;J)V
    .locals 0

    .prologue
    .line 375
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/app/SettingsScreen;->updateCache(Landroid/preference/ListPreference;J)V

    return-void
.end method

.method private updateCache(Landroid/preference/ListPreference;J)V
    .locals 2
    .param p1, "cacheSizePref"    # Landroid/preference/ListPreference;
    .param p2, "cacheNeeded"    # J

    .prologue
    .line 376
    new-instance v0, Lcom/cerience/reader/app/SettingsScreen$10;

    invoke-direct {v0, p0, p2, p3, p1}, Lcom/cerience/reader/app/SettingsScreen$10;-><init>(Lcom/cerience/reader/app/SettingsScreen;JLandroid/preference/ListPreference;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 410
    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/SettingsScreen$10;->execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;

    .line 411
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 24
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .prologue
    .line 46
    invoke-super/range {p0 .. p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    sget v21, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v22, 0xb

    move/from16 v0, v21

    move/from16 v1, v22

    if-lt v0, v1, :cond_0

    .line 49
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/SettingsScreen;->getActionBar()Landroid/app/ActionBar;

    move-result-object v21

    const/16 v22, 0x1

    invoke-virtual/range {v21 .. v22}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 53
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/SettingsScreen;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object v14

    .line 54
    .local v14, "prefManager":Landroid/preference/PreferenceManager;
    const/16 v21, 0x4

    move/from16 v0, v21

    invoke-virtual {v14, v0}, Landroid/preference/PreferenceManager;->setSharedPreferencesMode(I)V

    .line 55
    const-string v21, "com.cerience.reader.app_preferences"

    move-object/from16 v0, v21

    invoke-virtual {v14, v0}, Landroid/preference/PreferenceManager;->setSharedPreferencesName(Ljava/lang/String;)V

    .line 56
    move-object/from16 v0, p0

    invoke-virtual {v14, v0}, Landroid/preference/PreferenceManager;->createPreferenceScreen(Landroid/content/Context;)Landroid/preference/PreferenceScreen;

    move-result-object v15

    .line 57
    .local v15, "prefScreen":Landroid/preference/PreferenceScreen;
    const v21, 0x7f040083

    move/from16 v0, v21

    invoke-virtual {v15, v0}, Landroid/preference/PreferenceScreen;->setTitle(I)V

    .line 58
    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/cerience/reader/app/SettingsScreen;->setPreferenceScreen(Landroid/preference/PreferenceScreen;)V

    .line 61
    const/16 v21, 0x0

    move/from16 v0, v21

    invoke-virtual {v15, v0}, Landroid/preference/PreferenceScreen;->setOrderingAsAdded(Z)V

    .line 64
    new-instance v3, Landroid/preference/Preference;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 65
    .local v3, "aboutPref":Landroid/preference/Preference;
    invoke-virtual {v15, v3}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 66
    const v21, 0x7f0400fb

    move/from16 v0, v21

    invoke-virtual {v3, v0}, Landroid/preference/Preference;->setTitle(I)V

    .line 67
    const v21, 0x7f0400fa

    move/from16 v0, v21

    invoke-virtual {v3, v0}, Landroid/preference/Preference;->setSummary(I)V

    .line 68
    new-instance v21, Lcom/cerience/reader/app/SettingsScreen$1;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/app/SettingsScreen$1;-><init>(Lcom/cerience/reader/app/SettingsScreen;)V

    move-object/from16 v0, v21

    invoke-virtual {v3, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 77
    new-instance v16, Landroid/preference/Preference;

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 78
    .local v16, "registerPref":Landroid/preference/Preference;
    invoke-virtual/range {v15 .. v16}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 79
    const v21, 0x7f040113

    move-object/from16 v0, v16

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setTitle(I)V

    .line 80
    const v21, 0x7f040112

    move-object/from16 v0, v16

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(I)V

    .line 81
    new-instance v21, Lcom/cerience/reader/app/SettingsScreen$2;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/app/SettingsScreen$2;-><init>(Lcom/cerience/reader/app/SettingsScreen;)V

    move-object/from16 v0, v16

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 89
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/SettingsScreen;->getIntent()Landroid/content/Intent;

    move-result-object v21

    const-string v22, "cache_settings"

    const/16 v23, 0x0

    invoke-virtual/range {v21 .. v23}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v21

    if-eqz v21, :cond_1

    .line 91
    new-instance v7, Landroid/preference/ListPreference;

    move-object/from16 v0, p0

    invoke-direct {v7, v0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    .line 92
    .local v7, "cacheSizePref":Landroid/preference/ListPreference;
    invoke-virtual {v15, v7}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 93
    const-string v21, "cer_cache_size"

    move-object/from16 v0, v21

    invoke-virtual {v7, v0}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    .line 94
    const v21, 0x7f0400ff

    move/from16 v0, v21

    invoke-virtual {v7, v0}, Landroid/preference/ListPreference;->setTitle(I)V

    .line 95
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getCacheSize(Landroid/content/Context;)J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v7, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 96
    const-wide/16 v21, 0x0

    move-object/from16 v0, p0

    move-wide/from16 v1, v21

    invoke-direct {v0, v7, v1, v2}, Lcom/cerience/reader/app/SettingsScreen;->updateCache(Landroid/preference/ListPreference;J)V

    .line 97
    const v21, 0x7f0400ff

    move/from16 v0, v21

    invoke-virtual {v7, v0}, Landroid/preference/ListPreference;->setDialogTitle(I)V

    .line 98
    const/high16 v21, 0x7f080000

    move/from16 v0, v21

    invoke-virtual {v7, v0}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 99
    const v21, 0x7f080001

    move/from16 v0, v21

    invoke-virtual {v7, v0}, Landroid/preference/ListPreference;->setEntryValues(I)V

    .line 100
    new-instance v21, Lcom/cerience/reader/app/SettingsScreen$3;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v7}, Lcom/cerience/reader/app/SettingsScreen$3;-><init>(Lcom/cerience/reader/app/SettingsScreen;Landroid/preference/ListPreference;)V

    move-object/from16 v0, v21

    invoke-virtual {v7, v0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 109
    new-instance v8, Landroid/preference/Preference;

    move-object/from16 v0, p0

    invoke-direct {v8, v0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 110
    .local v8, "clearCachePref":Landroid/preference/Preference;
    invoke-virtual {v15, v8}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 111
    const v21, 0x7f040101

    move/from16 v0, v21

    invoke-virtual {v8, v0}, Landroid/preference/Preference;->setTitle(I)V

    .line 112
    const v21, 0x7f040100

    move/from16 v0, v21

    invoke-virtual {v8, v0}, Landroid/preference/Preference;->setSummary(I)V

    .line 113
    new-instance v21, Lcom/cerience/reader/app/SettingsScreen$4;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v7}, Lcom/cerience/reader/app/SettingsScreen$4;-><init>(Lcom/cerience/reader/app/SettingsScreen;Landroid/preference/ListPreference;)V

    move-object/from16 v0, v21

    invoke-virtual {v8, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 137
    .end local v7    # "cacheSizePref":Landroid/preference/ListPreference;
    .end local v8    # "clearCachePref":Landroid/preference/Preference;
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/SettingsScreen;->getIntent()Landroid/content/Intent;

    move-result-object v21

    const-string v22, "general_settings"

    const/16 v23, 0x0

    invoke-virtual/range {v21 .. v23}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v21

    if-eqz v21, :cond_4

    .line 139
    new-instance v5, Landroid/preference/EditTextPreference;

    move-object/from16 v0, p0

    invoke-direct {v5, v0}, Landroid/preference/EditTextPreference;-><init>(Landroid/content/Context;)V

    .line 140
    .local v5, "authorPref":Landroid/preference/EditTextPreference;
    invoke-virtual {v15, v5}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 141
    invoke-virtual {v5}, Landroid/preference/EditTextPreference;->getEditText()Landroid/widget/EditText;

    move-result-object v21

    const/16 v22, 0x2000

    invoke-virtual/range {v21 .. v22}, Landroid/widget/EditText;->setInputType(I)V

    .line 142
    const-string v21, "cer_author"

    move-object/from16 v0, v21

    invoke-virtual {v5, v0}, Landroid/preference/EditTextPreference;->setKey(Ljava/lang/String;)V

    .line 143
    const v21, 0x7f040107

    move/from16 v0, v21

    invoke-virtual {v5, v0}, Landroid/preference/EditTextPreference;->setTitle(I)V

    .line 144
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getAuthor(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 145
    .local v4, "author":Ljava/lang/String;
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v21

    if-lez v21, :cond_5

    .line 146
    invoke-virtual {v5, v4}, Landroid/preference/EditTextPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 147
    invoke-virtual {v5, v4}, Landroid/preference/EditTextPreference;->setText(Ljava/lang/String;)V

    .line 151
    :goto_0
    const v21, 0x7f040107

    move/from16 v0, v21

    invoke-virtual {v5, v0}, Landroid/preference/EditTextPreference;->setDialogTitle(I)V

    .line 152
    new-instance v21, Lcom/cerience/reader/app/SettingsScreen$5;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/app/SettingsScreen$5;-><init>(Lcom/cerience/reader/app/SettingsScreen;)V

    move-object/from16 v0, v21

    invoke-virtual {v5, v0}, Landroid/preference/EditTextPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 166
    new-instance v6, Landroid/preference/CheckBoxPreference;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    .line 167
    .local v6, "autoSavePref":Landroid/preference/CheckBoxPreference;
    invoke-virtual {v15, v6}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 168
    const-string v21, "cer_auto_save"

    move-object/from16 v0, v21

    invoke-virtual {v6, v0}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    .line 169
    const v21, 0x7f0400fd

    move/from16 v0, v21

    invoke-virtual {v6, v0}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    .line 170
    const v21, 0x7f0400fc

    move/from16 v0, v21

    invoke-virtual {v6, v0}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    .line 171
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getAutoSave(Landroid/content/Context;)Z

    move-result v21

    move/from16 v0, v21

    invoke-virtual {v6, v0}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 174
    new-instance v9, Landroid/preference/ListPreference;

    move-object/from16 v0, p0

    invoke-direct {v9, v0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    .line 175
    .local v9, "commentingToolsPref":Landroid/preference/ListPreference;
    invoke-virtual {v15, v9}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 176
    const-string v21, "cer_commenting_tools"

    move-object/from16 v0, v21

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    .line 177
    const v21, 0x7f040105

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setTitle(I)V

    .line 178
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getCommentingTools(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v19

    .line 179
    .local v19, "value":Ljava/lang/String;
    const-string v21, "right"

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_6

    .line 180
    const v21, 0x7f040104

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    .line 186
    :goto_1
    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 187
    const v21, 0x7f040105

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setDialogTitle(I)V

    .line 188
    const v21, 0x7f080002

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 189
    const v21, 0x7f080003

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setEntryValues(I)V

    .line 190
    new-instance v21, Lcom/cerience/reader/app/SettingsScreen$6;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/app/SettingsScreen$6;-><init>(Lcom/cerience/reader/app/SettingsScreen;)V

    move-object/from16 v0, v21

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 205
    new-instance v10, Landroid/preference/CheckBoxPreference;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    .line 206
    .local v10, "confirmPref":Landroid/preference/CheckBoxPreference;
    invoke-virtual {v15, v10}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 207
    const-string v21, "cer_confirm_before_deleting_comments"

    move-object/from16 v0, v21

    invoke-virtual {v10, v0}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    .line 208
    const v21, 0x7f040108

    move/from16 v0, v21

    invoke-virtual {v10, v0}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    .line 209
    const v21, 0x7f040109

    move/from16 v0, v21

    invoke-virtual {v10, v0}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    .line 210
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getConfirmBeforeDeletingComments(Landroid/content/Context;)Z

    move-result v21

    move/from16 v0, v21

    invoke-virtual {v10, v0}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 213
    new-instance v11, Landroid/preference/CheckBoxPreference;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    .line 214
    .local v11, "keepScreenOnPref":Landroid/preference/CheckBoxPreference;
    invoke-virtual {v15, v11}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 215
    const-string v21, "cer_keep_screen_on"

    move-object/from16 v0, v21

    invoke-virtual {v11, v0}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    .line 216
    const v21, 0x7f04010b

    move/from16 v0, v21

    invoke-virtual {v11, v0}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    .line 217
    const v21, 0x7f04010a

    move/from16 v0, v21

    invoke-virtual {v11, v0}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    .line 218
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getKeepScreenOn(Landroid/content/Context;)Z

    move-result v21

    move/from16 v0, v21

    invoke-virtual {v11, v0}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 221
    new-instance v13, Landroid/preference/ListPreference;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    .line 222
    .local v13, "pageNavPref":Landroid/preference/ListPreference;
    invoke-virtual {v15, v13}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 223
    const-string v21, "cer_page_navigation"

    move-object/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    .line 224
    const v21, 0x7f04010e

    move/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setTitle(I)V

    .line 225
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getPageNavigation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v21

    const-string v22, "cont"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_8

    .line 226
    const v21, 0x7f04010c

    move/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    .line 227
    const-string v21, "cont"

    move-object/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 235
    :goto_2
    const v21, 0x7f04010e

    move/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setDialogTitle(I)V

    .line 236
    const v21, 0x7f080004

    move/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 237
    const v21, 0x7f080005

    move/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setEntryValues(I)V

    .line 238
    new-instance v21, Lcom/cerience/reader/app/SettingsScreen$7;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/app/SettingsScreen$7;-><init>(Lcom/cerience/reader/app/SettingsScreen;)V

    move-object/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 253
    invoke-static {}, Lcom/cerience/reader/app/Utils;->isNook()Z

    move-result v21

    if-nez v21, :cond_2

    .line 254
    new-instance v21, Landroid/preference/ListPreference;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    .line 255
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v15, v0}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 256
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    move-object/from16 v21, v0

    const-string v22, "cer_read_aloud_lang"

    invoke-virtual/range {v21 .. v22}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    .line 257
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    move-object/from16 v21, v0

    const v22, 0x7f040111

    invoke-virtual/range {v21 .. v22}, Landroid/preference/ListPreference;->setTitle(I)V

    .line 258
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getReadAloudLang(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v12

    .line 259
    .local v12, "locale":Ljava/util/Locale;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    move-object/from16 v21, v0

    invoke-virtual {v12, v12}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v22

    invoke-virtual/range {v21 .. v22}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 260
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    move-object/from16 v21, v0

    new-instance v22, Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v23

    invoke-static/range {v23 .. v23}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v23

    invoke-direct/range {v22 .. v23}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v23, "|"

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    invoke-virtual {v12}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v23

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    invoke-virtual/range {v21 .. v22}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 261
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    move-object/from16 v21, v0

    const v22, 0x7f040111

    invoke-virtual/range {v21 .. v22}, Landroid/preference/ListPreference;->setDialogTitle(I)V

    .line 262
    new-instance v21, Landroid/speech/tts/TextToSpeech;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    move-object/from16 v2, p0

    invoke-direct {v0, v1, v2}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/SettingsScreen;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    .line 266
    .end local v12    # "locale":Ljava/util/Locale;
    :cond_2
    invoke-static {}, Lcom/cerience/reader/app/Utils;->isNook()Z

    move-result v21

    if-nez v21, :cond_3

    .line 267
    new-instance v17, Landroid/preference/CheckBoxPreference;

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    .line 268
    .local v17, "showStatusBarPref":Landroid/preference/CheckBoxPreference;
    move-object/from16 v0, v17

    invoke-virtual {v15, v0}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 269
    const-string v21, "cer_show_status_bar"

    move-object/from16 v0, v17

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    .line 270
    const v21, 0x7f040115

    move-object/from16 v0, v17

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    .line 271
    const v21, 0x7f040114

    move-object/from16 v0, v17

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    .line 272
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getShowStatusBar(Landroid/content/Context;)Z

    move-result v21

    move-object/from16 v0, v17

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 276
    .end local v17    # "showStatusBarPref":Landroid/preference/CheckBoxPreference;
    :cond_3
    new-instance v18, Landroid/preference/CheckBoxPreference;

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    .line 277
    .local v18, "showToolbarsOnOpenPref":Landroid/preference/CheckBoxPreference;
    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 278
    const-string v21, "cer_show_toolbars"

    move-object/from16 v0, v18

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    .line 279
    const v21, 0x7f040117

    move-object/from16 v0, v18

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    .line 280
    const v21, 0x7f040116

    move-object/from16 v0, v18

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    .line 281
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getShowToolbars(Landroid/content/Context;)Z

    move-result v21

    move-object/from16 v0, v18

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 284
    new-instance v20, Landroid/preference/CheckBoxPreference;

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    .line 285
    .local v20, "volumeKeyNavigationPref":Landroid/preference/CheckBoxPreference;
    move-object/from16 v0, v20

    invoke-virtual {v15, v0}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 286
    const-string v21, "cer_volume_key_navigation"

    invoke-virtual/range {v20 .. v21}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    .line 287
    const v21, 0x7f040119

    invoke-virtual/range {v20 .. v21}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    .line 288
    const v21, 0x7f040118

    invoke-virtual/range {v20 .. v21}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    .line 289
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getVolumeKeyNavigation(Landroid/content/Context;)Z

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 291
    .end local v4    # "author":Ljava/lang/String;
    .end local v5    # "authorPref":Landroid/preference/EditTextPreference;
    .end local v6    # "autoSavePref":Landroid/preference/CheckBoxPreference;
    .end local v9    # "commentingToolsPref":Landroid/preference/ListPreference;
    .end local v10    # "confirmPref":Landroid/preference/CheckBoxPreference;
    .end local v11    # "keepScreenOnPref":Landroid/preference/CheckBoxPreference;
    .end local v13    # "pageNavPref":Landroid/preference/ListPreference;
    .end local v18    # "showToolbarsOnOpenPref":Landroid/preference/CheckBoxPreference;
    .end local v19    # "value":Ljava/lang/String;
    .end local v20    # "volumeKeyNavigationPref":Landroid/preference/CheckBoxPreference;
    :cond_4
    return-void

    .line 149
    .restart local v4    # "author":Ljava/lang/String;
    .restart local v5    # "authorPref":Landroid/preference/EditTextPreference;
    :cond_5
    const v21, 0x7f040106

    move/from16 v0, v21

    invoke-virtual {v5, v0}, Landroid/preference/EditTextPreference;->setSummary(I)V

    goto/16 :goto_0

    .line 181
    .restart local v6    # "autoSavePref":Landroid/preference/CheckBoxPreference;
    .restart local v9    # "commentingToolsPref":Landroid/preference/ListPreference;
    .restart local v19    # "value":Ljava/lang/String;
    :cond_6
    const-string v21, "left"

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_7

    .line 182
    const v21, 0x7f040103

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_1

    .line 184
    :cond_7
    const v21, 0x7f040102

    move/from16 v0, v21

    invoke-virtual {v9, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    goto/16 :goto_1

    .line 228
    .restart local v10    # "confirmPref":Landroid/preference/CheckBoxPreference;
    .restart local v11    # "keepScreenOnPref":Landroid/preference/CheckBoxPreference;
    .restart local v13    # "pageNavPref":Landroid/preference/ListPreference;
    :cond_8
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getPageNavigation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v21

    const-string v22, "horz"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_9

    .line 229
    const v21, 0x7f04010d

    move/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    .line 230
    const-string v21, "horz"

    move-object/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 232
    :cond_9
    const v21, 0x7f04010f

    move/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setSummary(I)V

    .line 233
    const-string v21, "vert"

    move-object/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    goto/16 :goto_2
.end method

.method public onInit(I)V
    .locals 14
    .param p1, "status"    # I

    .prologue
    .line 295
    if-nez p1, :cond_0

    .line 296
    invoke-static {}, Ljava/util/Locale;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object v0

    .line 297
    .local v0, "availableLocales":[Ljava/util/Locale;
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    .line 298
    .local v3, "entriesVector":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/CharSequence;>;"
    new-instance v11, Ljava/util/Vector;

    invoke-direct {v11}, Ljava/util/Vector;-><init>()V

    .line 299
    .local v11, "valuesVector":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/CharSequence;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v12, v0

    if-lt v4, v12, :cond_1

    .line 320
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v9

    .line 321
    .local v9, "size":I
    if-lez v9, :cond_4

    .line 322
    new-array v2, v9, [Ljava/lang/CharSequence;

    .line 323
    .local v2, "entriesArray":[Ljava/lang/CharSequence;
    new-array v10, v9, [Ljava/lang/CharSequence;

    .line 324
    .local v10, "valuesArray":[Ljava/lang/CharSequence;
    const/4 v4, 0x0

    :goto_1
    if-lt v4, v9, :cond_3

    .line 328
    iget-object v12, p0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    invoke-virtual {v12, v2}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 329
    iget-object v12, p0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    invoke-virtual {v12, v10}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 330
    iget-object v12, p0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    new-instance v13, Lcom/cerience/reader/app/SettingsScreen$8;

    invoke-direct {v13, p0}, Lcom/cerience/reader/app/SettingsScreen$8;-><init>(Lcom/cerience/reader/app/SettingsScreen;)V

    invoke-virtual {v12, v13}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 362
    .end local v2    # "entriesArray":[Ljava/lang/CharSequence;
    .end local v10    # "valuesArray":[Ljava/lang/CharSequence;
    :goto_2
    iget-object v12, p0, Lcom/cerience/reader/app/SettingsScreen;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v12}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    .line 364
    .end local v0    # "availableLocales":[Ljava/util/Locale;
    .end local v3    # "entriesVector":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/CharSequence;>;"
    .end local v4    # "i":I
    .end local v9    # "size":I
    .end local v11    # "valuesVector":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/CharSequence;>;"
    :cond_0
    return-void

    .line 301
    .restart local v0    # "availableLocales":[Ljava/util/Locale;
    .restart local v3    # "entriesVector":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/CharSequence;>;"
    .restart local v4    # "i":I
    .restart local v11    # "valuesVector":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/CharSequence;>;"
    :cond_1
    :try_start_0
    iget-object v12, p0, Lcom/cerience/reader/app/SettingsScreen;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    aget-object v13, v0, v4

    invoke-virtual {v12, v13}, Landroid/speech/tts/TextToSpeech;->isLanguageAvailable(Ljava/util/Locale;)I

    move-result v6

    .line 302
    .local v6, "langAvailable":I
    const/4 v12, 0x1

    if-ne v6, v12, :cond_2

    .line 303
    aget-object v7, v0, v4

    .line 306
    .local v7, "locale":Ljava/util/Locale;
    invoke-virtual {v7}, Ljava/util/Locale;->getVariant()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_2

    .line 307
    invoke-virtual {v7, v7}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 308
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v13, "|"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v7}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 299
    .end local v6    # "langAvailable":I
    .end local v7    # "locale":Ljava/util/Locale;
    :cond_2
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 311
    :catch_0
    move-exception v1

    .line 316
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_3

    .line 325
    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v2    # "entriesArray":[Ljava/lang/CharSequence;
    .restart local v9    # "size":I
    .restart local v10    # "valuesArray":[Ljava/lang/CharSequence;
    :cond_3
    invoke-virtual {v3, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    aput-object v12, v2, v4

    .line 326
    invoke-virtual {v11, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    aput-object v12, v10, v4

    .line 324
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 345
    .end local v2    # "entriesArray":[Ljava/lang/CharSequence;
    .end local v10    # "valuesArray":[Ljava/lang/CharSequence;
    :cond_4
    invoke-virtual {p0}, Lcom/cerience/reader/app/SettingsScreen;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    .line 346
    .local v8, "prefScreen":Landroid/preference/PreferenceScreen;
    iget-object v12, p0, Lcom/cerience/reader/app/SettingsScreen;->readAloudLangPref:Landroid/preference/ListPreference;

    invoke-virtual {v8, v12}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 347
    new-instance v5, Landroid/preference/Preference;

    invoke-direct {v5, p0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 348
    .local v5, "installTTSPref":Landroid/preference/Preference;
    invoke-virtual {v8, v5}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 349
    const v12, 0x7f040111

    invoke-virtual {v5, v12}, Landroid/preference/Preference;->setTitle(I)V

    .line 350
    const v12, 0x7f040110

    invoke-virtual {v5, v12}, Landroid/preference/Preference;->setSummary(I)V

    .line 351
    new-instance v12, Lcom/cerience/reader/app/SettingsScreen$9;

    invoke-direct {v12, p0}, Lcom/cerience/reader/app/SettingsScreen$9;-><init>(Lcom/cerience/reader/app/SettingsScreen;)V

    invoke-virtual {v5, v12}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    goto/16 :goto_2
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 368
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 369
    invoke-virtual {p0}, Lcom/cerience/reader/app/SettingsScreen;->finish()V

    .line 370
    const/4 v0, 0x1

    .line 372
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0
.end method
