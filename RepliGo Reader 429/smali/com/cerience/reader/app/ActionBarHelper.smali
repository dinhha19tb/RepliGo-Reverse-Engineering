.class public Lcom/cerience/reader/app/ActionBarHelper;
.super Ljava/lang/Object;
.source "ActionBarHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    }
.end annotation


# static fields
.field private static final MENU_ATTR_ICON:Ljava/lang/String; = "icon"

.field private static final MENU_ATTR_ID:Ljava/lang/String; = "id"

.field private static final MENU_ATTR_SHOW_AS_ACTION:Ljava/lang/String; = "showAsAction"

.field private static final MENU_ATTR_TITLE:Ljava/lang/String; = "title"

.field private static final MENU_RES_NAMESPACE:Ljava/lang/String; = "http://schemas.android.com/apk/res/android"

.field private static actionItemWidth:I


# instance fields
.field private actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

.field private actionModeMenuResId:I

.field private activity:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v3, -0x1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput v3, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionModeMenuResId:I

    .line 56
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarHelper;->activity:Landroid/app/Activity;

    .line 59
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f03000c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/ActionBarCompat;

    iput-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    .line 60
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    .line 61
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    .line 62
    invoke-static {p1}, Lcom/cerience/reader/app/Utils;->getBarSize(Landroid/app/Activity;)I

    move-result v2

    .line 61
    invoke-direct {v1, v3, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 60
    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    return-void
.end method

.method public static getActionItemWidth(Landroid/app/Activity;)I
    .locals 6
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    .line 101
    sget v2, Lcom/cerience/reader/app/ActionBarHelper;->actionItemWidth:I

    if-nez v2, :cond_0

    .line 103
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f02002e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 104
    .local v1, "icon":Landroid/graphics/drawable/Drawable;
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f03000d

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    .line 105
    .local v0, "btn":Landroid/widget/ImageButton;
    invoke-virtual {v0}, Landroid/widget/ImageButton;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0}, Landroid/widget/ImageButton;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    sput v2, Lcom/cerience/reader/app/ActionBarHelper;->actionItemWidth:I

    .line 107
    .end local v0    # "btn":Landroid/widget/ImageButton;
    .end local v1    # "icon":Landroid/graphics/drawable/Drawable;
    :cond_0
    sget v2, Lcom/cerience/reader/app/ActionBarHelper;->actionItemWidth:I

    return v2
.end method

.method public static getActionMenuItems(Landroid/app/Activity;IZ)Ljava/util/Vector;
    .locals 24
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "menuResId"    # I
    .param p2, "actionMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "IZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;",
            ">;"
        }
    .end annotation

    .prologue
    .line 137
    new-instance v17, Ljava/util/Vector;

    invoke-direct/range {v17 .. v17}, Ljava/util/Vector;-><init>()V

    .line 139
    .local v17, "items":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;>;"
    const/16 v19, 0x0

    .line 141
    .local v19, "parser":Landroid/content/res/XmlResourceParser;
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    move/from16 v0, p1

    invoke-virtual {v4, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v19

    .line 143
    invoke-interface/range {v19 .. v19}, Landroid/content/res/XmlResourceParser;->getEventType()I
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v13

    .line 146
    .local v13, "eventType":I
    const/4 v12, 0x0

    .line 147
    .local v12, "eof":Z
    :goto_0
    if-eqz v12, :cond_6

    .line 183
    if-eqz v19, :cond_0

    .line 184
    invoke-interface/range {v19 .. v19}, Landroid/content/res/XmlResourceParser;->close()V

    .line 189
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/ActionBarHelper;->getAvailableWidth(Landroid/app/Activity;)I

    move-result v10

    .line 190
    .local v10, "availWidth":I
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/ActionBarHelper;->getActionItemWidth(Landroid/app/Activity;)I

    move-result v16

    .line 192
    .local v16, "itemWidth":I
    if-nez p2, :cond_1

    invoke-static {}, Lcom/cerience/reader/app/ActionBarHelper;->isBackButtonDesireable()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 196
    :cond_1
    sub-int v10, v10, v16

    .line 197
    const/4 v4, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v10, v4

    .line 201
    :cond_2
    const/4 v9, 0x0

    .line 202
    .local v9, "alwaysCount":I
    const/4 v15, 0x0

    .line 203
    .local v15, "ifRoomCount":I
    const/16 v18, 0x0

    .line 204
    .local v18, "neverCount":I
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_1
    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->size()I

    move-result v4

    if-lt v14, v4, :cond_9

    .line 221
    const/4 v4, 0x0

    div-int v22, v10, v16

    sub-int v22, v22, v9

    move/from16 v0, v22

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v20

    .line 222
    .local v20, "roomLeftCount":I
    invoke-static/range {p2 .. p2}, Lcom/cerience/reader/app/ActionBarHelper;->isOverflowMenuAvailable(Z)Z

    move-result v4

    if-eqz v4, :cond_4

    if-lez v20, :cond_4

    .line 223
    move/from16 v0, v20

    if-gt v15, v0, :cond_3

    if-lez v18, :cond_4

    .line 225
    :cond_3
    add-int/lit8 v20, v20, -0x1

    .line 227
    :cond_4
    if-lez v15, :cond_5

    .line 228
    const/4 v14, 0x0

    :goto_2
    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->size()I

    move-result v4

    if-ge v14, v4, :cond_5

    if-gtz v20, :cond_c

    .line 238
    :cond_5
    return-object v17

    .line 148
    .end local v9    # "alwaysCount":I
    .end local v10    # "availWidth":I
    .end local v14    # "i":I
    .end local v15    # "ifRoomCount":I
    .end local v16    # "itemWidth":I
    .end local v18    # "neverCount":I
    .end local v20    # "roomLeftCount":I
    :cond_6
    packed-switch v13, :pswitch_data_0

    .line 176
    :cond_7
    :goto_3
    :try_start_1
    invoke-interface/range {v19 .. v19}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v13

    goto :goto_0

    .line 150
    :pswitch_0
    invoke-interface/range {v19 .. v19}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v22, "item"

    move-object/from16 v0, v22

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 154
    const-string v4, "http://schemas.android.com/apk/res/android"

    .line 155
    const-string v22, "id"

    const/16 v23, 0x0

    .line 154
    move-object/from16 v0, v19

    move-object/from16 v1, v22

    move/from16 v2, v23

    invoke-interface {v0, v4, v1, v2}, Landroid/content/res/XmlResourceParser;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v5

    .line 156
    .local v5, "itemId":I
    if-eqz v5, :cond_7

    .line 160
    const-string v4, "http://schemas.android.com/apk/res/android"

    .line 161
    const-string v22, "icon"

    const/16 v23, 0x0

    .line 160
    move-object/from16 v0, v19

    move-object/from16 v1, v22

    move/from16 v2, v23

    invoke-interface {v0, v4, v1, v2}, Landroid/content/res/XmlResourceParser;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v6

    .line 162
    .local v6, "iconResId":I
    const-string v4, "http://schemas.android.com/apk/res/android"

    .line 163
    const-string v22, "title"

    const/16 v23, 0x0

    .line 162
    move-object/from16 v0, v19

    move-object/from16 v1, v22

    move/from16 v2, v23

    invoke-interface {v0, v4, v1, v2}, Landroid/content/res/XmlResourceParser;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v7

    .line 164
    .local v7, "titleResId":I
    const-string v4, "http://schemas.android.com/apk/res/android"

    .line 165
    const-string v22, "showAsAction"

    const/16 v23, -0x1

    .line 164
    move-object/from16 v0, v19

    move-object/from16 v1, v22

    move/from16 v2, v23

    invoke-interface {v0, v4, v1, v2}, Landroid/content/res/XmlResourceParser;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v8

    .line 166
    .local v8, "actionEnum":I
    new-instance v3, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    move-object/from16 v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;-><init>(Landroid/content/Context;IIII)V

    .line 168
    .local v3, "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 178
    .end local v3    # "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    .end local v5    # "itemId":I
    .end local v6    # "iconResId":I
    .end local v7    # "titleResId":I
    .end local v8    # "actionEnum":I
    .end local v12    # "eof":Z
    .end local v13    # "eventType":I
    :catch_0
    move-exception v11

    .line 179
    .local v11, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_2
    new-instance v4, Landroid/view/InflateException;

    const-string v22, "Error inflating menu XML"

    move-object/from16 v0, v22

    invoke-direct {v4, v0, v11}, Landroid/view/InflateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 182
    .end local v11    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :catchall_0
    move-exception v4

    .line 183
    if-eqz v19, :cond_8

    .line 184
    invoke-interface/range {v19 .. v19}, Landroid/content/res/XmlResourceParser;->close()V

    .line 186
    :cond_8
    throw v4

    .line 172
    .restart local v12    # "eof":Z
    .restart local v13    # "eventType":I
    :pswitch_1
    const/4 v12, 0x1

    goto :goto_3

    .line 180
    .end local v12    # "eof":Z
    .end local v13    # "eventType":I
    :catch_1
    move-exception v11

    .line 181
    .local v11, "e":Ljava/io/IOException;
    :try_start_3
    new-instance v4, Landroid/view/InflateException;

    const-string v22, "Error inflating menu XML"

    move-object/from16 v0, v22

    invoke-direct {v4, v0, v11}, Landroid/view/InflateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 205
    .end local v11    # "e":Ljava/io/IOException;
    .restart local v9    # "alwaysCount":I
    .restart local v10    # "availWidth":I
    .restart local v12    # "eof":Z
    .restart local v13    # "eventType":I
    .restart local v14    # "i":I
    .restart local v15    # "ifRoomCount":I
    .restart local v16    # "itemWidth":I
    .restart local v18    # "neverCount":I
    :cond_9
    move-object/from16 v0, v17

    invoke-virtual {v0, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    .line 206
    .restart local v3    # "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    invoke-virtual {v3}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getShowAsAction()I

    move-result v21

    .line 207
    .local v21, "showAsAction":I
    const/4 v4, 0x2

    move/from16 v0, v21

    if-ne v0, v4, :cond_a

    .line 208
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->setShownAsAction(Z)V

    .line 209
    add-int/lit8 v9, v9, 0x1

    .line 204
    :goto_4
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_1

    .line 211
    :cond_a
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->setShownAsAction(Z)V

    .line 212
    const/4 v4, 0x1

    move/from16 v0, v21

    if-ne v0, v4, :cond_b

    .line 213
    add-int/lit8 v15, v15, 0x1

    .line 214
    goto :goto_4

    .line 215
    :cond_b
    add-int/lit8 v18, v18, 0x1

    goto :goto_4

    .line 229
    .end local v3    # "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    .end local v21    # "showAsAction":I
    .restart local v20    # "roomLeftCount":I
    :cond_c
    move-object/from16 v0, v17

    invoke-virtual {v0, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    .line 230
    .restart local v3    # "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    invoke-virtual {v3}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getShowAsAction()I

    move-result v21

    .line 231
    .restart local v21    # "showAsAction":I
    const/4 v4, 0x1

    move/from16 v0, v21

    if-ne v0, v4, :cond_d

    .line 232
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->setShownAsAction(Z)V

    .line 233
    add-int/lit8 v20, v20, -0x1

    .line 228
    :cond_d
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_2

    .line 148
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getAvailableWidth(Landroid/app/Activity;)I
    .locals 2
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    .line 95
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 96
    .local v0, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 97
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    return v1
.end method

.method public static isBackButtonDesireable()Z
    .locals 1

    .prologue
    .line 121
    const/4 v0, 0x1

    return v0
.end method

.method public static isOverflowMenuAvailable(Z)Z
    .locals 2
    .param p0, "actionMode"    # Z

    .prologue
    .line 129
    if-nez p0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static isSystemMenuButtonAvailable()Z
    .locals 2

    .prologue
    .line 133
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public findActionItem(I)Landroid/widget/ImageButton;
    .locals 4
    .param p1, "itemId"    # I

    .prologue
    .line 66
    iget-object v3, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-virtual {v3}, Lcom/cerience/reader/app/ActionBarCompat;->getChildCount()I

    move-result v0

    .line 67
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v0, :cond_0

    .line 73
    const/4 v2, 0x0

    :goto_1
    return-object v2

    .line 68
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-virtual {v3, v1}, Lcom/cerience/reader/app/ActionBarCompat;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 69
    .local v2, "view":Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    if-ne p1, v3, :cond_1

    .line 70
    check-cast v2, Landroid/widget/ImageButton;

    goto :goto_1

    .line 67
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public finishActionMode(Z)V
    .locals 6
    .param p1, "hideActionBar"    # Z

    .prologue
    const/4 v3, -0x1

    .line 77
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-virtual {v1}, Lcom/cerience/reader/app/ActionBarCompat;->inActionMode()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 78
    if-eqz p1, :cond_0

    .line 80
    invoke-virtual {p0}, Lcom/cerience/reader/app/ActionBarHelper;->hideActionBar()V

    .line 84
    :cond_0
    new-instance v0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarHelper;->activity:Landroid/app/Activity;

    const v2, 0x7f07001c

    move v4, v3

    move v5, v3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;-><init>(Landroid/content/Context;IIII)V

    .line 85
    .local v0, "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarHelper;->activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    .line 87
    .end local v0    # "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    :cond_1
    iput v3, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionModeMenuResId:I

    .line 88
    return-void
.end method

.method public getActionModeMenuResId()I
    .locals 1

    .prologue
    .line 91
    iget v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionModeMenuResId:I

    return v0
.end method

.method public hideActionBar()V
    .locals 2

    .prologue
    .line 242
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    if-eqz v0, :cond_0

    .line 243
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/ActionBarCompat;->show(Z)Z

    .line 245
    :cond_0
    return-void
.end method

.method public inActionMode()Z
    .locals 1

    .prologue
    .line 111
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ActionBarCompat;->inActionMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isActionBarVisible()Z
    .locals 1

    .prologue
    .line 115
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ActionBarCompat;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public showActionBar(I)V
    .locals 3
    .param p1, "menuResId"    # I

    .prologue
    .line 248
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarHelper;->activity:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/cerience/reader/app/ActionBarCompat;->loadMenu(Landroid/app/Activity;IZ)V

    .line 249
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/ActionBarCompat;->show(Z)Z

    .line 250
    return-void
.end method

.method public startActionMode(I)V
    .locals 3
    .param p1, "menuResId"    # I

    .prologue
    const/4 v2, 0x1

    .line 253
    iput p1, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionModeMenuResId:I

    .line 254
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarHelper;->activity:Landroid/app/Activity;

    invoke-virtual {v0, v1, p1, v2}, Lcom/cerience/reader/app/ActionBarCompat;->loadMenu(Landroid/app/Activity;IZ)V

    .line 255
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper;->actionBarCompat:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-virtual {v0, v2}, Lcom/cerience/reader/app/ActionBarCompat;->show(Z)Z

    .line 256
    return-void
.end method
