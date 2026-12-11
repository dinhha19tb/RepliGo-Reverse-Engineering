.class public Lcom/cerience/reader/app/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static msgTextSize:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calcScaledPixelSize(Landroid/content/Context;I)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "size"    # I

    .prologue
    .line 55
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 56
    .local v0, "dm":Landroid/util/DisplayMetrics;
    check-cast p0, Landroid/app/Activity;

    .end local p0    # "ctx":Landroid/content/Context;
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 57
    const/4 v1, 0x2

    int-to-float v2, p1

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    return v1
.end method

.method public static createShareIntent(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)Landroid/content/Intent;
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "docTitle"    # Ljava/lang/String;
    .param p2, "uri"    # Landroid/net/Uri;

    .prologue
    .line 73
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 74
    .local v0, "intent":Landroid/content/Intent;
    const v2, 0x7f0400c2

    const-string v3, "%1"

    invoke-static {p0, v2, v3, p1}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 75
    .local v1, "subject":Ljava/lang/String;
    const-string v2, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 76
    const-string v2, "android.intent.extra.STREAM"

    invoke-virtual {v0, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 77
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 78
    const-string v2, "application/pdf"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 79
    return-object v0
.end method

.method public static createShareIntent(Landroid/content/Context;Ljava/lang/String;[Landroid/net/Uri;)Landroid/content/Intent;
    .locals 9
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "docTitle"    # Ljava/lang/String;
    .param p2, "uris"    # [Landroid/net/Uri;

    .prologue
    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x1

    .line 84
    array-length v5, p2

    if-ne v5, v7, :cond_0

    .line 85
    new-instance v0, Landroid/content/Intent;

    const-string v5, "android.intent.action.SEND"

    invoke-direct {v0, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 86
    .local v0, "intent":Landroid/content/Intent;
    const v5, 0x7f0400c2

    const-string v6, "%1"

    invoke-static {p0, v5, v6, p1}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 87
    .local v2, "subject":Ljava/lang/String;
    const-string v5, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 88
    const-string v5, "android.intent.extra.STREAM"

    aget-object v4, p2, v4

    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 89
    invoke-virtual {v0, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 90
    const-string v4, "application/pdf"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 91
    invoke-static {v0, v8}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 103
    .end local v2    # "subject":Ljava/lang/String;
    :goto_0
    return-object v0

    .line 93
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v5, "android.intent.action.SEND_MULTIPLE"

    invoke-direct {v0, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 94
    .restart local v0    # "intent":Landroid/content/Intent;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 95
    .local v1, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/Uri;>;"
    array-length v5, p2

    :goto_1
    if-lt v4, v5, :cond_1

    .line 98
    const-string v4, "android.intent.extra.STREAM"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 99
    invoke-virtual {v0, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 100
    const-string v4, "application/pdf"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 101
    invoke-static {v0, v8}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 95
    :cond_1
    aget-object v3, p2, v4

    .line 96
    .local v3, "uri":Landroid/net/Uri;
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    add-int/lit8 v4, v4, 0x1

    goto :goto_1
.end method

.method public static createShareIntent(Landroid/content/Context;[Landroid/net/Uri;)Landroid/content/Intent;
    .locals 5
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "uris"    # [Landroid/net/Uri;

    .prologue
    .line 61
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND_MULTIPLE"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 62
    .local v0, "intent":Landroid/content/Intent;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 63
    .local v1, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/Uri;>;"
    array-length v4, p1

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v4, :cond_0

    .line 66
    const-string v3, "android.intent.extra.STREAM"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 67
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 68
    const-string v3, "application/pdf"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 69
    return-object v0

    .line 63
    :cond_0
    aget-object v2, p1, v3

    .line 64
    .local v2, "uri":Landroid/net/Uri;
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public static drawMsg(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 10
    .param p0, "canvas"    # Landroid/graphics/Canvas;
    .param p1, "rect"    # Landroid/graphics/Rect;
    .param p2, "msg"    # Ljava/lang/String;

    .prologue
    .line 108
    const-string v7, "\n"

    invoke-static {v7}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 109
    .local v3, "pattern":Ljava/util/regex/Pattern;
    invoke-virtual {v3, p2}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v1

    .line 112
    .local v1, "lines":[Ljava/lang/String;
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 113
    .local v2, "paint":Landroid/graphics/Paint;
    const v7, -0x333334

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 115
    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 116
    sget v7, Lcom/cerience/reader/app/Utils;->msgTextSize:I

    if-lez v7, :cond_0

    .line 117
    sget v7, Lcom/cerience/reader/app/Utils;->msgTextSize:I

    int-to-float v7, v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 119
    :cond_0
    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontSpacing()F

    move-result v4

    .line 120
    .local v4, "spacing":F
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v7

    int-to-float v5, v7

    .line 121
    .local v5, "x":F
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v7

    int-to-float v7, v7

    array-length v8, v1

    int-to-float v8, v8

    mul-float/2addr v8, v4

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    sub-float v6, v7, v8

    .line 122
    .local v6, "y":F
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v7, v1

    if-lt v0, v7, :cond_1

    .line 124
    return-void

    .line 123
    :cond_1
    aget-object v7, v1, v0

    int-to-float v8, v0

    mul-float/2addr v8, v4

    add-float/2addr v8, v6

    invoke-virtual {p0, v7, v5, v8, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 122
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static ensureLicenseAccepted(Landroid/content/Context;)V
    .locals 5
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 127
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getAcceptedLicense(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 129
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 130
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v3, 0x7f040025

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 131
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 132
    .local v2, "res":Landroid/content/res/Resources;
    const v3, 0x7f0400c4

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 133
    .local v1, "msg":Ljava/lang/String;
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 134
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 135
    const v3, 0x7f0400ae

    new-instance v4, Lcom/cerience/reader/app/Utils$1;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/Utils$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 140
    const v3, 0x7f0400bc

    new-instance v4, Lcom/cerience/reader/app/Utils$2;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/Utils$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 146
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 148
    .end local v0    # "dlg":Landroid/app/AlertDialog$Builder;
    .end local v1    # "msg":Ljava/lang/String;
    .end local v2    # "res":Landroid/content/res/Resources;
    :cond_0
    return-void
.end method

.method public static explodePathName(Ljava/lang/String;)[Ljava/lang/String;
    .locals 7
    .param p0, "pathName"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 151
    const/4 v3, 0x3

    new-array v1, v3, [Ljava/lang/String;

    .line 152
    .local v1, "parts":[Ljava/lang/String;
    sget-char v3, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 153
    .local v2, "slash":I
    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 154
    invoke-virtual {p0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v4

    .line 158
    :goto_0
    const/16 v3, 0x2e

    invoke-virtual {p0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 159
    .local v0, "dot":I
    add-int/lit8 v3, v2, 0x1

    if-le v0, v3, :cond_1

    .line 161
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v5

    .line 162
    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v6

    .line 169
    :goto_1
    return-object v1

    .line 156
    .end local v0    # "dot":I
    :cond_0
    const-string v3, ""

    aput-object v3, v1, v4

    goto :goto_0

    .line 166
    .restart local v0    # "dot":I
    :cond_1
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v5

    .line 167
    const-string v3, ""

    aput-object v3, v1, v6

    goto :goto_1
.end method

.method public static getAppVersionCode(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 174
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 176
    :goto_0
    return v0

    .line 175
    :catch_0
    move-exception v0

    .line 176
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static getAppVersionName(Landroid/content/Context;)Ljava/lang/String;
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 181
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    :goto_0
    return-object v0

    .line 182
    :catch_0
    move-exception v0

    .line 183
    const-string v0, "?"

    goto :goto_0
.end method

.method public static getBarSize(Landroid/app/Activity;)I
    .locals 6
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    .line 193
    const/4 v1, 0x0

    .line 194
    .local v1, "size":I
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0xb

    if-lt v3, v4, :cond_0

    .line 195
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 196
    .local v2, "value":Landroid/util/TypedValue;
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v4, 0x10102eb

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v2, v5}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 197
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 198
    .local v0, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 199
    iget v3, v2, Landroid/util/TypedValue;->data:I

    invoke-static {v3, v0}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v1

    .line 203
    .end local v0    # "metrics":Landroid/util/DisplayMetrics;
    .end local v2    # "value":Landroid/util/TypedValue;
    :goto_0
    return v1

    .line 201
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const/high16 v4, 0x7f090000

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    goto :goto_0
.end method

.method public static getHumanReadableSize(JZ)Ljava/lang/String;
    .locals 13
    .param p0, "size"    # J
    .param p2, "precise"    # Z

    .prologue
    const/4 v7, 0x2

    const/4 v12, 0x1

    const/4 v11, 0x0

    const-wide/high16 v9, 0x4090000000000000L    # 1024.0

    .line 208
    const-wide/16 v3, 0x400

    cmp-long v3, p0, v3

    if-gez v3, :cond_0

    .line 209
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " bytes"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 219
    .local v2, "str":Ljava/lang/String;
    :goto_0
    return-object v2

    .line 211
    .end local v2    # "str":Ljava/lang/String;
    :cond_0
    long-to-double v3, p0

    invoke-static {v3, v4}, Ljava/lang/Math;->log(D)D

    move-result-wide v3

    invoke-static {v9, v10}, Ljava/lang/Math;->log(D)D

    move-result-wide v5

    div-double/2addr v3, v5

    double-to-int v0, v3

    .line 212
    .local v0, "exp":I
    const-string v3, "KMGTPE"

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 213
    .local v1, "pre":C
    if-eqz p2, :cond_1

    .line 214
    const-string v3, "%.1f %cB"

    new-array v4, v7, [Ljava/lang/Object;

    long-to-double v5, p0

    int-to-double v7, v0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v4, v11

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    aput-object v5, v4, v12

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 215
    .restart local v2    # "str":Ljava/lang/String;
    goto :goto_0

    .line 216
    .end local v2    # "str":Ljava/lang/String;
    :cond_1
    const-string v3, "%.0f %cB"

    new-array v4, v7, [Ljava/lang/Object;

    long-to-double v5, p0

    int-to-double v7, v0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v4, v11

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    aput-object v5, v4, v12

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .restart local v2    # "str":Ljava/lang/String;
    goto :goto_0
.end method

.method public static getThumbSize(Landroid/app/Activity;)I
    .locals 6
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    .line 223
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 224
    .local v2, "value":Landroid/util/TypedValue;
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f090001

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v2, v5}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 225
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 226
    .local v0, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 227
    iget v3, v2, Landroid/util/TypedValue;->data:I

    invoke-static {v3, v0}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v1

    .line 228
    .local v1, "size":I
    return v1
.end method

.method public static handleStatusBarVisibility(Landroid/app/Activity;)V
    .locals 3
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    const/16 v2, 0xc00

    .line 232
    invoke-static {}, Lcom/cerience/reader/app/Utils;->isNook()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getShowStatusBar(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 234
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setFlags(II)V

    .line 241
    :goto_0
    return-void

    .line 238
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setFlags(II)V

    goto :goto_0
.end method

.method public static hasNonASCIIChars(Ljava/lang/String;)Z
    .locals 4
    .param p0, "s"    # Ljava/lang/String;

    .prologue
    .line 245
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 246
    .local v1, "length":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 250
    const/4 v2, 0x0

    :goto_1
    return v2

    .line 247
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x7f

    if-le v2, v3, :cond_1

    .line 248
    const/4 v2, 0x1

    goto :goto_1

    .line 246
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static initMsgTextSize(Landroid/content/Context;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 254
    const/16 v0, 0xe

    invoke-static {p0, v0}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v0

    sput v0, Lcom/cerience/reader/app/Utils;->msgTextSize:I

    .line 255
    return-void
.end method

.method public static isMarketAvailable(Landroid/content/Context;)Z
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    const/4 v4, 0x0

    .line 258
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    const-string v5, "market://details?id=dummy"

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v1, v3, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 259
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v1, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    .line 260
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 261
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_1

    .end local v0    # "i":I
    :cond_0
    move v3, v4

    .line 267
    :goto_1
    return v3

    .line 262
    .restart local v0    # "i":I
    :cond_1
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v5, "com.android.vending"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 263
    const/4 v3, 0x1

    goto :goto_1

    .line 261
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static isMultitouchSupported(Landroid/content/Context;)Z
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 271
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x7

    if-lt v0, v1, :cond_0

    .line 272
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.touchscreen.multitouch"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    .line 274
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static isNook()Z
    .locals 2

    .prologue
    .line 278
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "nook"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static performStartupChecks(Landroid/content/Context;)V
    .locals 0
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 283
    invoke-static {p0}, Lcom/cerience/reader/app/Utils;->ensureLicenseAccepted(Landroid/content/Context;)V

    .line 284
    return-void
.end method

.method public static replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "resID"    # I
    .param p2, "pattern"    # Ljava/lang/String;
    .param p3, "replace"    # Ljava/lang/String;

    .prologue
    .line 287
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2, p3}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "replace"    # Ljava/lang/String;

    .prologue
    .line 291
    if-eqz p0, :cond_1

    .line 292
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 293
    .local v1, "len":I
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 294
    .local v2, "sb":Ljava/lang/StringBuffer;
    const/4 v0, -0x1

    .line 295
    .local v0, "found":I
    const/4 v3, 0x0

    .line 297
    .local v3, "start":I
    :goto_0
    invoke-virtual {p0, p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    const/4 v4, -0x1

    if-ne v0, v4, :cond_0

    .line 303
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 305
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    .line 307
    .end local v0    # "found":I
    .end local v1    # "len":I
    .end local v2    # "sb":Ljava/lang/StringBuffer;
    .end local v3    # "start":I
    :goto_1
    return-object v4

    .line 298
    .restart local v0    # "found":I
    .restart local v1    # "len":I
    .restart local v2    # "sb":Ljava/lang/StringBuffer;
    .restart local v3    # "start":I
    :cond_0
    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 299
    invoke-virtual {v2, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 300
    add-int v3, v0, v1

    goto :goto_0

    .line 307
    .end local v0    # "found":I
    .end local v1    # "len":I
    .end local v2    # "sb":Ljava/lang/StringBuffer;
    .end local v3    # "start":I
    :cond_1
    const-string v4, ""

    goto :goto_1
.end method

.method public static setBrightness(Landroid/app/Activity;I)V
    .locals 4
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "brightness"    # I

    .prologue
    .line 651
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 652
    .local v1, "w":Landroid/view/Window;
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 653
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    int-to-float v2, p1

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v2, v3

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 654
    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 655
    return-void
.end method

.method public static setKeepScreenOn(Landroid/app/Activity;Z)V
    .locals 2
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "keepScreenOn"    # Z

    .prologue
    const/16 v1, 0x80

    .line 658
    if-eqz p1, :cond_0

    .line 659
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 663
    :goto_0
    return-void

    .line 661
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    goto :goto_0
.end method

.method public static showAboutDlg(Landroid/content/Context;)V
    .locals 10
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    const/4 v9, 0x1

    .line 362
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 363
    .local v4, "res":Landroid/content/res/Resources;
    const v7, 0x7f0400ad

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 364
    .local v3, "msg":Ljava/lang/String;
    const-string v7, "%1"

    invoke-static {p0}, Lcom/cerience/reader/app/Utils;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v7, v8}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 365
    const-string v7, "%2"

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/util/Calendar;->get(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v7, v8}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 368
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 369
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 370
    .local v2, "inflator":Landroid/view/LayoutInflater;
    const v7, 0x7f03000a

    const/4 v8, 0x0

    invoke-virtual {v2, v7, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 371
    .local v6, "view":Landroid/view/View;
    const v7, 0x7f070016

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 372
    .local v5, "tv":Landroid/widget/TextView;
    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 373
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 374
    invoke-virtual {v0, v6}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 375
    const v7, 0x7f0400cf

    new-instance v8, Lcom/cerience/reader/app/Utils$4;

    invoke-direct {v8}, Lcom/cerience/reader/app/Utils$4;-><init>()V

    invoke-virtual {v0, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 380
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v1

    .line 381
    .local v1, "dlg":Landroid/app/AlertDialog;
    invoke-virtual {v1, v9}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 382
    return-void
.end method

.method public static showAccountDetailsDlg(Landroid/content/Context;Lcom/cerience/reader/app/Account;)V
    .locals 14
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "account"    # Lcom/cerience/reader/app/Account;

    .prologue
    const-wide/16 v12, -0x1

    const/4 v11, 0x1

    .line 311
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 312
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 314
    .local v1, "dlg":Landroid/app/AlertDialog;
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 315
    .local v2, "inflator":Landroid/view/LayoutInflater;
    const v9, 0x7f03000b

    const/4 v10, 0x0

    invoke-virtual {v2, v9, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    .line 318
    .local v8, "view":Landroid/view/View;
    const v9, 0x7f070017

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TableLayout;

    .line 319
    .local v4, "tl":Landroid/widget/TableLayout;
    invoke-virtual {v4, v11, v11}, Landroid/widget/TableLayout;->setColumnShrinkable(IZ)V

    .line 322
    const v9, 0x7f070018

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 323
    .local v6, "tv":Landroid/widget/TextView;
    iget-object v9, p1, Lcom/cerience/reader/app/Account;->accountName:Ljava/lang/String;

    if-eqz v9, :cond_0

    .line 324
    iget-object v9, p1, Lcom/cerience/reader/app/Account;->accountName:Ljava/lang/String;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 328
    :cond_0
    const v9, 0x7f070019

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .end local v6    # "tv":Landroid/widget/TextView;
    check-cast v6, Landroid/widget/TextView;

    .line 329
    .restart local v6    # "tv":Landroid/widget/TextView;
    iget-object v9, p1, Lcom/cerience/reader/app/Account;->userName:Ljava/lang/String;

    if-eqz v9, :cond_1

    .line 330
    iget-object v9, p1, Lcom/cerience/reader/app/Account;->userName:Ljava/lang/String;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 334
    :cond_1
    const v9, 0x7f07001a

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .end local v6    # "tv":Landroid/widget/TextView;
    check-cast v6, Landroid/widget/TextView;

    .line 335
    .restart local v6    # "tv":Landroid/widget/TextView;
    iget-wide v9, p1, Lcom/cerience/reader/app/Account;->quotaUsed:J

    cmp-long v9, v9, v12

    if-eqz v9, :cond_2

    .line 336
    iget-wide v9, p1, Lcom/cerience/reader/app/Account;->quotaTotal:J

    cmp-long v9, v9, v12

    if-eqz v9, :cond_2

    .line 337
    iget-wide v9, p1, Lcom/cerience/reader/app/Account;->quotaUsed:J

    invoke-static {v9, v10, v11}, Lcom/cerience/reader/app/Utils;->getHumanReadableSize(JZ)Ljava/lang/String;

    move-result-object v7

    .line 338
    .local v7, "used":Ljava/lang/String;
    iget-wide v9, p1, Lcom/cerience/reader/app/Account;->quotaTotal:J

    invoke-static {v9, v10, v11}, Lcom/cerience/reader/app/Utils;->getHumanReadableSize(JZ)Ljava/lang/String;

    move-result-object v5

    .line 339
    .local v5, "total":Ljava/lang/String;
    const v9, 0x7f0400e5

    const-string v10, "%1"

    invoke-static {p0, v9, v10, v7}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 340
    .local v3, "storage":Ljava/lang/String;
    const-string v9, "%2"

    invoke-static {v3, v9, v5}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 341
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 346
    .end local v3    # "storage":Ljava/lang/String;
    .end local v5    # "total":Ljava/lang/String;
    .end local v7    # "used":Ljava/lang/String;
    :goto_0
    const v9, 0x7f040063

    invoke-virtual {v1, v9}, Landroid/app/AlertDialog;->setTitle(I)V

    .line 347
    const v9, 0x1080041

    invoke-virtual {v1, v9}, Landroid/app/AlertDialog;->setIcon(I)V

    .line 348
    invoke-virtual {v1, v8}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 350
    const/4 v9, -0x2

    .line 351
    const v10, 0x7f0400b7

    invoke-virtual {p0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 352
    new-instance v11, Lcom/cerience/reader/app/Utils$3;

    invoke-direct {v11}, Lcom/cerience/reader/app/Utils$3;-><init>()V

    .line 350
    invoke-virtual {v1, v9, v10, v11}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 357
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 358
    return-void

    .line 343
    :cond_2
    const v9, 0x7f0400e9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0
.end method

.method public static showAlertDlg(Landroid/content/Context;IZ)V
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "msgID"    # I
    .param p2, "finishActivity"    # Z

    .prologue
    .line 385
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 386
    return-void
.end method

.method public static showAlertDlg(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "finishActivity"    # Z

    .prologue
    .line 389
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 390
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v1, 0x7f040025

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 391
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 392
    const v1, 0x7f0400cf

    new-instance v2, Lcom/cerience/reader/app/Utils$5;

    invoke-direct {v2}, Lcom/cerience/reader/app/Utils$5;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 397
    if-eqz p2, :cond_0

    .line 398
    new-instance v1, Lcom/cerience/reader/app/Utils$6;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/Utils$6;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 405
    :cond_0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 406
    return-void
.end method

.method public static showFileDetailsDlg(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;)V
    .locals 12
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    const/4 v11, 0x1

    .line 409
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 410
    .local v1, "builder":Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 412
    .local v2, "dlg":Landroid/app/AlertDialog;
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    .line 413
    .local v3, "inflator":Landroid/view/LayoutInflater;
    const v9, 0x7f030015

    const/4 v10, 0x0

    invoke-virtual {v3, v9, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    .line 416
    .local v8, "view":Landroid/view/View;
    const v9, 0x7f070017

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TableLayout;

    .line 417
    .local v6, "tl":Landroid/widget/TableLayout;
    invoke-virtual {v6, v11, v11}, Landroid/widget/TableLayout;->setColumnShrinkable(IZ)V

    .line 420
    const v9, 0x7f070018

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 421
    .local v7, "tv":Landroid/widget/TextView;
    invoke-virtual {p1, p0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    const v9, 0x7f07002b

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .end local v7    # "tv":Landroid/widget/TextView;
    check-cast v7, Landroid/widget/TextView;

    .line 425
    .restart local v7    # "tv":Landroid/widget/TextView;
    invoke-static {p0}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v9

    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 426
    .local v0, "account":Lcom/cerience/reader/app/Account;
    if-eqz v0, :cond_2

    .line 427
    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getAccountName()Ljava/lang/String;

    move-result-object v5

    .line 428
    .local v5, "str":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getUserName()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_0

    .line 429
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v10, " ("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getUserName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ")"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 431
    :cond_0
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getParent()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/cerience/reader/app/Account;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 432
    .local v4, "path":Ljava/lang/String;
    const-string v9, "/"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    .line 433
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 435
    :cond_1
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 441
    .end local v4    # "path":Ljava/lang/String;
    .end local v5    # "str":Ljava/lang/String;
    :goto_0
    new-instance v9, Ljava/lang/Thread;

    new-instance v10, Lcom/cerience/reader/app/Utils$7;

    invoke-direct {v10, p0, v8, p1, v0}, Lcom/cerience/reader/app/Utils$7;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/Account;)V

    invoke-direct {v9, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 458
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    .line 461
    const v9, 0x7f07002d

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .end local v7    # "tv":Landroid/widget/TextView;
    check-cast v7, Landroid/widget/TextView;

    .line 462
    .restart local v7    # "tv":Landroid/widget/TextView;
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getDate()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 464
    const v9, 0x7f040063

    invoke-virtual {v2, v9}, Landroid/app/AlertDialog;->setTitle(I)V

    .line 465
    const v9, 0x1080041

    invoke-virtual {v2, v9}, Landroid/app/AlertDialog;->setIcon(I)V

    .line 466
    invoke-virtual {v2, v8}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 468
    const/4 v9, -0x2

    .line 469
    const v10, 0x7f0400b7

    invoke-virtual {p0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 470
    new-instance v11, Lcom/cerience/reader/app/Utils$8;

    invoke-direct {v11}, Lcom/cerience/reader/app/Utils$8;-><init>()V

    .line 468
    invoke-virtual {v2, v9, v10, v11}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 475
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 476
    return-void

    .line 437
    :cond_2
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getParent()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public static showLookup(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 7
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "query"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x0

    .line 479
    new-instance v2, Landroid/content/Intent;

    const-string v4, "colordict.intent.action.SEARCH"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 480
    .local v2, "intent":Landroid/content/Intent;
    const-string v4, "EXTRA_QUERY"

    invoke-virtual {v2, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 481
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 482
    .local v1, "dm":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 483
    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    if-gt v4, v5, :cond_0

    .line 485
    const-string v4, "EXTRA_GRAVITY"

    const/16 v5, 0x50

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 486
    const-string v4, "EXTRA_WIDTH"

    iget v5, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 487
    const-string v4, "EXTRA_HEIGHT"

    iget v5, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 496
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 497
    const/high16 v5, 0x10000

    .line 496
    invoke-virtual {v4, v2, v5}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 498
    .local v3, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v3, :cond_1

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_1

    .line 500
    invoke-virtual {p0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 521
    :goto_1
    return-void

    .line 490
    .end local v3    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_0
    const-string v4, "EXTRA_GRAVITY"

    const/4 v5, 0x5

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 491
    const-string v4, "EXTRA_WIDTH"

    iget v5, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 492
    const-string v4, "EXTRA_HEIGHT"

    iget v5, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_0

    .line 503
    .restart local v3    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 504
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v4, 0x7f040025

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 505
    invoke-static {p0}, Lcom/cerience/reader/app/Utils;->isMarketAvailable(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 506
    const v4, 0x7f0400ba

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 507
    const v4, 0x7f0400ed

    new-instance v5, Lcom/cerience/reader/app/Utils$9;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/Utils$9;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 514
    const v4, 0x7f0400c8

    invoke-virtual {v0, v4, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 519
    :goto_2
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_1

    .line 516
    :cond_2
    const v4, 0x7f0400b9

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 517
    const v4, 0x7f0400cf

    invoke-virtual {v0, v4, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_2
.end method

.method public static showPropertiesDlg(Landroid/content/Context;Lcom/cerience/reader/app/RenderState;)V
    .locals 16
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "rs"    # Lcom/cerience/reader/app/RenderState;

    .prologue
    .line 524
    new-instance v2, Landroid/app/AlertDialog$Builder;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 525
    .local v2, "builder":Landroid/app/AlertDialog$Builder;
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 527
    .local v4, "dlg":Landroid/app/AlertDialog;
    invoke-static/range {p0 .. p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    .line 528
    .local v7, "inflator":Landroid/view/LayoutInflater;
    const v13, 0x7f03001f

    const/4 v14, 0x0

    invoke-virtual {v7, v13, v14}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v12

    .line 531
    .local v12, "view":Landroid/view/View;
    const v13, 0x7f070017

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TableLayout;

    .line 532
    .local v10, "tl":Landroid/widget/TableLayout;
    const/4 v13, 0x1

    const/4 v14, 0x1

    invoke-virtual {v10, v13, v14}, Landroid/widget/TableLayout;->setColumnShrinkable(IZ)V

    .line 535
    new-instance v5, Ljava/io/File;

    move-object/from16 v0, p1

    iget-object v13, v0, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v13}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v5, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 536
    .local v5, "file":Ljava/io/File;
    const v13, 0x7f070045

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    .line 537
    .local v11, "tv":Landroid/widget/TextView;
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    .line 538
    .local v9, "str":Ljava/lang/String;
    if-eqz v9, :cond_0

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 541
    :cond_0
    const v13, 0x7f070046

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .end local v11    # "tv":Landroid/widget/TextView;
    check-cast v11, Landroid/widget/TextView;

    .line 542
    .restart local v11    # "tv":Landroid/widget/TextView;
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v13

    move-object/from16 v0, p1

    iget-object v14, v0, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v14}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v1

    .line 543
    .local v1, "account":Lcom/cerience/reader/app/Account;
    if-eqz v1, :cond_8

    .line 544
    invoke-virtual {v5}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Lcom/cerience/reader/app/Account;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 545
    const-string v13, "/"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_7

    .line 546
    invoke-virtual {v1}, Lcom/cerience/reader/app/Account;->getAccountName()Ljava/lang/String;

    move-result-object v9

    .line 553
    :goto_0
    if-eqz v9, :cond_1

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 556
    :cond_1
    const v13, 0x7f070047

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .end local v11    # "tv":Landroid/widget/TextView;
    check-cast v11, Landroid/widget/TextView;

    .line 557
    .restart local v11    # "tv":Landroid/widget/TextView;
    move-object/from16 v0, p1

    iget-object v13, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/CpdfRender;->getTitle()Ljava/lang/String;

    move-result-object v9

    .line 558
    if-eqz v9, :cond_2

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 561
    :cond_2
    const v13, 0x7f070048

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .end local v11    # "tv":Landroid/widget/TextView;
    check-cast v11, Landroid/widget/TextView;

    .line 562
    .restart local v11    # "tv":Landroid/widget/TextView;
    move-object/from16 v0, p1

    iget-object v13, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/CpdfRender;->getAuthor()Ljava/lang/String;

    move-result-object v9

    .line 563
    if-eqz v9, :cond_3

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 566
    :cond_3
    const v13, 0x7f070049

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .end local v11    # "tv":Landroid/widget/TextView;
    check-cast v11, Landroid/widget/TextView;

    .line 567
    .restart local v11    # "tv":Landroid/widget/TextView;
    move-object/from16 v0, p1

    iget-object v13, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/CpdfRender;->getSubject()Ljava/lang/String;

    move-result-object v9

    .line 568
    if-eqz v9, :cond_4

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 571
    :cond_4
    const v13, 0x7f07004a

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .end local v11    # "tv":Landroid/widget/TextView;
    check-cast v11, Landroid/widget/TextView;

    .line 572
    .restart local v11    # "tv":Landroid/widget/TextView;
    move-object/from16 v0, p1

    iget-object v13, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/CpdfRender;->getKeywords()Ljava/lang/String;

    move-result-object v9

    .line 573
    if-eqz v9, :cond_5

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 576
    :cond_5
    const v13, 0x7f07004b

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .end local v11    # "tv":Landroid/widget/TextView;
    check-cast v11, Landroid/widget/TextView;

    .line 577
    .restart local v11    # "tv":Landroid/widget/TextView;
    move-object/from16 v0, p1

    iget-object v13, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/CpdfRender;->getModDate()Ljava/util/GregorianCalendar;

    move-result-object v6

    .line 578
    .local v6, "gc":Ljava/util/GregorianCalendar;
    if-eqz v6, :cond_6

    .line 579
    new-instance v3, Ljava/util/Date;

    invoke-virtual {v6}, Ljava/util/GregorianCalendar;->getTimeInMillis()J

    move-result-wide v13

    invoke-direct {v3, v13, v14}, Ljava/util/Date;-><init>(J)V

    .line 580
    .local v3, "date":Ljava/util/Date;
    const/4 v13, 0x3

    .line 581
    const/4 v14, 0x2

    .line 580
    invoke-static {v13, v14}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v13

    .line 581
    invoke-virtual {v13, v3}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    .line 582
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 585
    .end local v3    # "date":Ljava/util/Date;
    :cond_6
    const v13, 0x7f040072

    invoke-virtual {v4, v13}, Landroid/app/AlertDialog;->setTitle(I)V

    .line 586
    const v13, 0x108009b

    invoke-virtual {v4, v13}, Landroid/app/AlertDialog;->setIcon(I)V

    .line 587
    invoke-virtual {v4, v12}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 589
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    .line 590
    .local v8, "res":Landroid/content/res/Resources;
    const/4 v13, -0x2

    .line 591
    const v14, 0x7f0400b7

    invoke-virtual {v8, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 592
    new-instance v15, Lcom/cerience/reader/app/Utils$10;

    invoke-direct {v15}, Lcom/cerience/reader/app/Utils$10;-><init>()V

    .line 590
    invoke-virtual {v4, v13, v14, v15}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 597
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 598
    return-void

    .line 548
    .end local v6    # "gc":Ljava/util/GregorianCalendar;
    .end local v8    # "res":Landroid/content/res/Resources;
    :cond_7
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/cerience/reader/app/Account;->getAccountName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 550
    goto/16 :goto_0

    .line 551
    :cond_8
    invoke-virtual {v5}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v9

    goto/16 :goto_0
.end method

.method public static showRegisterDlg(Landroid/content/Context;)V
    .locals 9
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    const/4 v8, 0x0

    .line 666
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 667
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    .line 668
    .local v3, "inflator":Landroid/view/LayoutInflater;
    const v6, 0x7f030020

    invoke-virtual {v3, v6, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    .line 669
    .local v5, "view":Landroid/view/View;
    const v6, 0x7f07004d

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 670
    .local v2, "firstName":Landroid/widget/EditText;
    const v6, 0x7f07004e

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 671
    .local v4, "lastName":Landroid/widget/EditText;
    const v6, 0x7f07004f

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 672
    .local v1, "email":Landroid/widget/EditText;
    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 673
    const v6, 0x7f0400cf

    new-instance v7, Lcom/cerience/reader/app/Utils$11;

    invoke-direct {v7, v2, v4, v1, p0}, Lcom/cerience/reader/app/Utils$11;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;)V

    invoke-virtual {v0, v6, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 686
    const v6, 0x7f0400b4

    invoke-virtual {v0, v6, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 687
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 690
    new-instance v6, Lcom/cerience/reader/app/Utils$12;

    invoke-direct {v6, v2, p0}, Lcom/cerience/reader/app/Utils$12;-><init>(Landroid/widget/EditText;Landroid/content/Context;)V

    .line 696
    const-wide/16 v7, 0x64

    .line 690
    invoke-virtual {v2, v6, v7, v8}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 697
    return-void
.end method

.method public static showWaitPageLoad(Landroid/content/Context;)V
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x0

    .line 601
    const v1, 0x7f040130

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 602
    .local v0, "toast":Landroid/widget/Toast;
    const/16 v1, 0x11

    invoke-virtual {v0, v1, v2, v2}, Landroid/widget/Toast;->setGravity(III)V

    .line 603
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 604
    return-void
.end method

.method public static verifyURIScheme(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "uri"    # Ljava/lang/String;

    .prologue
    const/4 v7, -0x1

    .line 608
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 609
    .local v5, "uriLC":Ljava/lang/String;
    const-string v6, "http:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 642
    .end local p0    # "uri":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object p0

    .line 611
    .restart local p0    # "uri":Ljava/lang/String;
    :cond_1
    const-string v6, "https:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 613
    const-string v6, "mailto:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 615
    const-string v6, "tel:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 621
    const/4 v3, 0x0

    .line 622
    .local v3, "newURI":Ljava/lang/String;
    const/16 v6, 0x3a

    invoke-virtual {p0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ne v6, v7, :cond_2

    .line 623
    const/16 v6, 0x40

    invoke-virtual {p0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-eq v6, v7, :cond_3

    .line 624
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "mailto:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_2
    :goto_1
    move-object p0, v3

    .line 642
    goto :goto_0

    .line 627
    :cond_3
    const/4 v4, 0x1

    .line 628
    .local v4, "phoneNum":Z
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 629
    .local v2, "len":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    if-lt v1, v2, :cond_4

    .line 637
    :goto_3
    if-eqz v4, :cond_6

    .line 638
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "tel:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 630
    :cond_4
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 631
    .local v0, "c":C
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-nez v6, :cond_5

    const/16 v6, 0x20

    if-eq v0, v6, :cond_5

    const/16 v6, 0x2d

    if-eq v0, v6, :cond_5

    .line 632
    const/16 v6, 0x2e

    if-eq v0, v6, :cond_5

    const/16 v6, 0x28

    if-eq v0, v6, :cond_5

    const/16 v6, 0x29

    if-eq v0, v6, :cond_5

    .line 633
    const/4 v4, 0x0

    .line 634
    goto :goto_3

    .line 629
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 639
    .end local v0    # "c":C
    :cond_6
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "http://"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1
.end method
