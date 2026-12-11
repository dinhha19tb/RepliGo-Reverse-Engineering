.class public final Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
.super Ljava/lang/Object;
.source "RecentDocuments.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/RecentDocuments;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RecentDocumentInfo"
.end annotation


# instance fields
.field public fileItem:Lcom/cerience/reader/app/FileItem;

.field public pageNum:I

.field public readMode:Z

.field public rotation:I

.field public viewLevel:I

.field public xScroll:I

.field public yScroll:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 9
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    const/4 v8, 0x7

    const/4 v7, 0x0

    .line 228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 229
    const-string v5, "[|]"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 230
    .local v3, "pattern":Ljava/util/regex/Pattern;
    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v4

    .line 231
    .local v4, "values":[Ljava/lang/String;
    array-length v5, v4

    const/16 v6, 0x8

    if-gt v5, v6, :cond_1

    .line 234
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v5, v4, v5

    const/16 v6, 0x10

    invoke-static {v5, v6}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/lang/String;-><init>([B)V

    .line 235
    .local v2, "path":Ljava/lang/String;
    new-instance v5, Lcom/cerience/reader/app/FileItem;

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v6}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/io/File;)V

    iput-object v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 237
    .end local v2    # "path":Ljava/lang/String;
    :goto_0
    const/4 v5, 0x1

    aget-object v5, v4, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->pageNum:I

    .line 238
    const/4 v5, 0x2

    aget-object v5, v4, v5

    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v5

    iput-boolean v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->readMode:Z

    .line 239
    const/4 v5, 0x3

    aget-object v5, v4, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    .line 241
    const/4 v5, 0x5

    aget-object v5, v4, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->xScroll:I

    .line 242
    const/4 v5, 0x6

    aget-object v5, v4, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->yScroll:I

    .line 243
    array-length v5, v4

    if-le v5, v8, :cond_0

    .line 244
    aget-object v5, v4, v8

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->rotation:I

    .line 255
    :cond_0
    :goto_1
    return-void

    .line 246
    :cond_1
    new-instance v5, Lcom/cerience/reader/app/FileItem;

    invoke-direct {v5, p1}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 247
    aget-object v5, v4, v7

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 248
    .local v0, "index":I
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "index":I
    .local v1, "index":I
    aget-object v5, v4, v0

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->pageNum:I

    .line 249
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "index":I
    .restart local v0    # "index":I
    aget-object v5, v4, v1

    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v5

    iput-boolean v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->readMode:Z

    .line 250
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "index":I
    .restart local v1    # "index":I
    aget-object v5, v4, v0

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    .line 251
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "index":I
    .restart local v0    # "index":I
    aget-object v5, v4, v1

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->xScroll:I

    .line 252
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "index":I
    .restart local v1    # "index":I
    aget-object v5, v4, v0

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->yScroll:I

    .line 253
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "index":I
    .restart local v0    # "index":I
    aget-object v5, v4, v1

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->rotation:I

    goto :goto_1

    .line 236
    .end local v0    # "index":I
    :catch_0
    move-exception v5

    goto/16 :goto_0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 258
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 259
    .local v0, "sb":Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 260
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 261
    iget v1, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->pageNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 262
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 263
    iget-boolean v1, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->readMode:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    .line 264
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 265
    iget v1, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 266
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 267
    iget v1, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->xScroll:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 268
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 269
    iget v1, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->yScroll:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 270
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 271
    iget v1, p0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->rotation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 272
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
