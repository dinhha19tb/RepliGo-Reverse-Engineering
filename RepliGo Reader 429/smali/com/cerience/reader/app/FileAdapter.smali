.class public Lcom/cerience/reader/app/FileAdapter;
.super Landroid/widget/BaseAdapter;
.source "FileAdapter.java"


# static fields
.field public static final FILE_VIEW_ICONS:I = 0x1

.field public static final FILE_VIEW_LIST:I = 0x2

.field private static final INITIALIZED:I = -0x1


# instance fields
.field private bmBox:Landroid/graphics/Bitmap;

.field private bmDropbox:Landroid/graphics/Bitmap;

.field private bmFolder:Landroid/graphics/Bitmap;

.field private bmGoogleDrive:Landroid/graphics/Bitmap;

.field private bmMicrosoftSkyDrive:Landroid/graphics/Bitmap;

.field private bmPDF:Landroid/graphics/Bitmap;

.field private bmUp:Landroid/graphics/Bitmap;

.field private context:Landroid/content/Context;

.field private fileItems:[Lcom/cerience/reader/app/FileItem;

.field private layout:I

.field private progressPos:I

.field private thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/cerience/reader/app/ThumbnailManager;)V
    .locals 2
    .param p1, "contextA"    # Landroid/content/Context;
    .param p2, "thumbnailManagerA"    # Lcom/cerience/reader/app/ThumbnailManager;

    .prologue
    .line 45
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    .line 47
    iput-object p2, p0, Lcom/cerience/reader/app/FileAdapter;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    .line 48
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020045

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmFolder:Landroid/graphics/Bitmap;

    .line 49
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020048

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmPDF:Landroid/graphics/Bitmap;

    .line 50
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020049

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmUp:Landroid/graphics/Bitmap;

    .line 51
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/app/FileAdapter;->progressPos:I

    .line 52
    return-void
.end method

.method private getBitmap(Lcom/cerience/reader/app/FileItem;)Landroid/graphics/Bitmap;
    .locals 4
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 118
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 120
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v2, :cond_1

    .line 121
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/app/ThumbnailManager;->getThumbnail(Lcom/cerience/reader/app/FileItem;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 125
    .local v0, "bm":Landroid/graphics/Bitmap;
    :goto_0
    if-nez v0, :cond_0

    .line 126
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmPDF:Landroid/graphics/Bitmap;

    .line 157
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    :cond_0
    :goto_1
    return-object v0

    .line 123
    :cond_1
    const/4 v0, 0x0

    .restart local v0    # "bm":Landroid/graphics/Bitmap;
    goto :goto_0

    .line 129
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    :cond_2
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->isUp()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 130
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmUp:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 131
    :cond_3
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 132
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getType()I

    move-result v1

    .line 133
    .local v1, "type":I
    const/4 v2, 0x6

    if-ne v1, v2, :cond_5

    .line 134
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->bmBox:Landroid/graphics/Bitmap;

    if-nez v2, :cond_4

    .line 135
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020041

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->bmBox:Landroid/graphics/Bitmap;

    .line 137
    :cond_4
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmBox:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 138
    :cond_5
    const/4 v2, 0x4

    if-ne v1, v2, :cond_7

    .line 139
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->bmDropbox:Landroid/graphics/Bitmap;

    if-nez v2, :cond_6

    .line 140
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020043

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->bmDropbox:Landroid/graphics/Bitmap;

    .line 142
    :cond_6
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmDropbox:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 143
    :cond_7
    const/4 v2, 0x5

    if-ne v1, v2, :cond_9

    .line 144
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->bmGoogleDrive:Landroid/graphics/Bitmap;

    if-nez v2, :cond_8

    .line 145
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020046

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->bmGoogleDrive:Landroid/graphics/Bitmap;

    .line 147
    :cond_8
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmGoogleDrive:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 148
    :cond_9
    const/4 v2, 0x7

    if-ne v1, v2, :cond_c

    .line 149
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->bmMicrosoftSkyDrive:Landroid/graphics/Bitmap;

    if-nez v2, :cond_a

    .line 150
    iget-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020047

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/FileAdapter;->bmMicrosoftSkyDrive:Landroid/graphics/Bitmap;

    .line 152
    :cond_a
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmMicrosoftSkyDrive:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 155
    .end local v1    # "type":I
    :cond_b
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->bmFolder:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 157
    .restart local v1    # "type":I
    :cond_c
    const/4 v0, 0x0

    goto :goto_1
.end method

.method private getGridView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v10, 0x0

    .line 162
    if-nez p2, :cond_2

    .line 163
    iget-object v8, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-static {v8}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v8

    const v9, 0x7f030016

    invoke-virtual {v8, v9, p3, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 166
    .local v7, "view":Landroid/view/View;
    :goto_0
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/FileAdapter;->getItem(I)Lcom/cerience/reader/app/FileItem;

    move-result-object v2

    .line 168
    .local v2, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-direct {p0, v2}, Lcom/cerience/reader/app/FileAdapter;->getBitmap(Lcom/cerience/reader/app/FileItem;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 169
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    const v8, 0x7f070027

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 170
    .local v3, "iconView":Landroid/widget/ImageView;
    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 172
    const v8, 0x7f070028

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 173
    .local v5, "nameView":Landroid/widget/TextView;
    iget-object v8, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 174
    .local v4, "name":Ljava/lang/String;
    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 175
    const/4 v8, 0x5

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setLines(I)V

    .line 176
    iget-object v8, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/app/FileItem;->getDetails(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 177
    .local v1, "details":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_0

    .line 178
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, " ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 183
    .end local v1    # "details":Ljava/lang/String;
    :cond_0
    :goto_1
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    const v8, 0x7f07002e

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ProgressBar;

    .line 191
    .local v6, "progressBar":Landroid/widget/ProgressBar;
    iget v8, p0, Lcom/cerience/reader/app/FileAdapter;->progressPos:I

    if-eq p1, v8, :cond_1

    iget v8, p0, Lcom/cerience/reader/app/FileAdapter;->progressPos:I

    const/4 v9, -0x1

    if-ne v8, v9, :cond_4

    :cond_1
    if-nez v0, :cond_4

    .line 192
    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->exists()Z

    move-result v8

    if-eqz v8, :cond_4

    iget-object v8, p0, Lcom/cerience/reader/app/FileAdapter;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v8, :cond_4

    .line 193
    iput p1, p0, Lcom/cerience/reader/app/FileAdapter;->progressPos:I

    .line 194
    invoke-virtual {v6, v10}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 199
    :goto_2
    return-object v7

    .line 164
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v2    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v3    # "iconView":Landroid/widget/ImageView;
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "nameView":Landroid/widget/TextView;
    .end local v6    # "progressBar":Landroid/widget/ProgressBar;
    .end local v7    # "view":Landroid/view/View;
    :cond_2
    move-object v7, p2

    .restart local v7    # "view":Landroid/view/View;
    goto/16 :goto_0

    .line 181
    .restart local v0    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v2    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .restart local v3    # "iconView":Landroid/widget/ImageView;
    .restart local v4    # "name":Ljava/lang/String;
    .restart local v5    # "nameView":Landroid/widget/TextView;
    :cond_3
    const/4 v8, 0x2

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setLines(I)V

    goto :goto_1

    .line 196
    .restart local v6    # "progressBar":Landroid/widget/ProgressBar;
    :cond_4
    const/4 v8, 0x4

    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_2
.end method

.method private getListView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v10, 0x0

    .line 209
    if-nez p2, :cond_1

    .line 210
    iget-object v8, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-static {v8}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v8

    const v9, 0x7f030017

    invoke-virtual {v8, v9, p3, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 213
    .local v7, "view":Landroid/view/View;
    :goto_0
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/FileAdapter;->getItem(I)Lcom/cerience/reader/app/FileItem;

    move-result-object v3

    .line 215
    .local v3, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-direct {p0, v3}, Lcom/cerience/reader/app/FileAdapter;->getBitmap(Lcom/cerience/reader/app/FileItem;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 216
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    const v8, 0x7f070027

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 217
    .local v4, "iconView":Landroid/widget/ImageView;
    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 219
    const v8, 0x7f070028

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 220
    .local v5, "nameView":Landroid/widget/TextView;
    iget-object v8, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v3, v8}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    const v8, 0x7f07002a

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 223
    .local v2, "detailsView":Landroid/widget/TextView;
    iget-object v8, p0, Lcom/cerience/reader/app/FileAdapter;->context:Landroid/content/Context;

    invoke-virtual {v3, v8}, Lcom/cerience/reader/app/FileItem;->getDetails(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 224
    .local v1, "details":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_2

    .line 225
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 236
    :goto_1
    const v8, 0x7f07002e

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ProgressBar;

    .line 237
    .local v6, "progressBar":Landroid/widget/ProgressBar;
    iget v8, p0, Lcom/cerience/reader/app/FileAdapter;->progressPos:I

    if-eq p1, v8, :cond_0

    iget v8, p0, Lcom/cerience/reader/app/FileAdapter;->progressPos:I

    const/4 v9, -0x1

    if-ne v8, v9, :cond_3

    :cond_0
    if-nez v0, :cond_3

    .line 238
    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->exists()Z

    move-result v8

    if-eqz v8, :cond_3

    iget-object v8, p0, Lcom/cerience/reader/app/FileAdapter;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v8, :cond_3

    .line 239
    iput p1, p0, Lcom/cerience/reader/app/FileAdapter;->progressPos:I

    .line 240
    invoke-virtual {v6, v10}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 245
    :goto_2
    invoke-virtual {v4, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 246
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 247
    const/16 v8, 0x13

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 249
    return-object v7

    .line 211
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v1    # "details":Ljava/lang/String;
    .end local v2    # "detailsView":Landroid/widget/TextView;
    .end local v3    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v4    # "iconView":Landroid/widget/ImageView;
    .end local v5    # "nameView":Landroid/widget/TextView;
    .end local v6    # "progressBar":Landroid/widget/ProgressBar;
    .end local v7    # "view":Landroid/view/View;
    :cond_1
    move-object v7, p2

    .restart local v7    # "view":Landroid/view/View;
    goto :goto_0

    .line 228
    .restart local v0    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v1    # "details":Ljava/lang/String;
    .restart local v2    # "detailsView":Landroid/widget/TextView;
    .restart local v3    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .restart local v4    # "iconView":Landroid/widget/ImageView;
    .restart local v5    # "nameView":Landroid/widget/TextView;
    :cond_2
    const/16 v8, 0x8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 242
    .restart local v6    # "progressBar":Landroid/widget/ProgressBar;
    :cond_3
    const/4 v8, 0x4

    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_2
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->fileItems:[Lcom/cerience/reader/app/FileItem;

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v0, v0

    .line 59
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getItem(I)Lcom/cerience/reader/app/FileItem;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 64
    iget-object v0, p0, Lcom/cerience/reader/app/FileAdapter;->fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/FileAdapter;->getItem(I)Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 69
    int-to-long v0, p1

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 2
    .param p1, "position"    # I

    .prologue
    const/4 v0, 0x1

    .line 80
    monitor-enter p0

    .line 81
    :try_start_0
    iget v1, p0, Lcom/cerience/reader/app/FileAdapter;->layout:I

    if-ne v1, v0, :cond_0

    .line 82
    monitor-exit p0

    const/4 v0, 0x0

    .line 84
    :goto_0
    return v0

    :cond_0
    monitor-exit p0

    goto :goto_0

    .line 80
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 91
    monitor-enter p0

    .line 92
    :try_start_0
    iget v0, p0, Lcom/cerience/reader/app/FileAdapter;->layout:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 93
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/app/FileAdapter;->getListView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    monitor-exit p0

    .line 95
    :goto_0
    return-object v0

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/app/FileAdapter;->getGridView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    monitor-exit p0

    goto :goto_0

    .line 91
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getViewTypeCount()I
    .locals 1

    .prologue
    .line 75
    const/4 v0, 0x2

    return v0
.end method

.method public setProgressPos(I)V
    .locals 0
    .param p1, "position"    # I

    .prologue
    .line 101
    iput p1, p0, Lcom/cerience/reader/app/FileAdapter;->progressPos:I

    .line 102
    return-void
.end method

.method public update([Lcom/cerience/reader/app/FileItem;I)V
    .locals 1
    .param p1, "fileItemsA"    # [Lcom/cerience/reader/app/FileItem;
    .param p2, "layoutA"    # I

    .prologue
    .line 105
    monitor-enter p0

    .line 106
    if-eqz p1, :cond_0

    .line 107
    :try_start_0
    iput-object p1, p0, Lcom/cerience/reader/app/FileAdapter;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 109
    :cond_0
    iput p2, p0, Lcom/cerience/reader/app/FileAdapter;->layout:I

    .line 110
    invoke-virtual {p0}, Lcom/cerience/reader/app/FileAdapter;->notifyDataSetChanged()V

    .line 105
    monitor-exit p0

    .line 112
    return-void

    .line 105
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
