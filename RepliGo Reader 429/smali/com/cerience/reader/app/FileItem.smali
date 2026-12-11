.class public Lcom/cerience/reader/app/FileItem;
.super Ljava/lang/Object;
.source "FileItem.java"


# static fields
.field public static final MODIFIED_UNKNOWN:I = -0x1

.field public static final SIZE_UNKNOWN:I = -0x1

.field public static final TYPE_BOX:I = 0x6

.field public static final TYPE_DIR:I = 0x1

.field public static final TYPE_DROPBOX:I = 0x4

.field public static final TYPE_FILE:I = 0x2

.field public static final TYPE_GOOGLE_DRIVE:I = 0x5

.field public static final TYPE_MICROSOFT_SKYDRIVE:I = 0x7

.field public static final TYPE_NONE:I = 0x0

.field public static final TYPE_UP:I = 0x3


# instance fields
.field private id:Ljava/lang/String;

.field private lastModified:J

.field private path:Ljava/lang/String;

.field private size:J

.field private type:I

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2
    .param p1, "file"    # Ljava/io/File;

    .prologue
    const-wide/16 v0, -0x1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-wide v0, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    .line 37
    iput-wide v0, p0, Lcom/cerience/reader/app/FileItem;->size:J

    .line 43
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    .line 44
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    .line 45
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cerience/reader/app/FileItem;->size:J

    .line 46
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput v0, p0, Lcom/cerience/reader/app/FileItem;->type:I

    .line 47
    return-void

    .line 46
    :cond_0
    const/4 v0, 0x2

    goto :goto_0
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 7
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    const-wide/16 v2, -0x1

    const/4 v6, 0x6

    const/4 v5, 0x5

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-wide v2, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    .line 37
    iput-wide v2, p0, Lcom/cerience/reader/app/FileItem;->size:J

    .line 50
    const-string v2, "[|]"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 51
    .local v0, "pattern":Ljava/util/regex/Pattern;
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v1

    .line 54
    .local v1, "values":[Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x1

    aget-object v3, v1, v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([B)V

    iput-object v2, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    .line 55
    const/4 v2, 0x2

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    .line 56
    const/4 v2, 0x3

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/cerience/reader/app/FileItem;->size:J

    .line 57
    const/4 v2, 0x4

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/app/FileItem;->type:I

    .line 58
    array-length v2, v1

    if-le v2, v5, :cond_0

    const/4 v2, 0x5

    aget-object v2, v1, v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 59
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x5

    aget-object v3, v1, v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([B)V

    iput-object v2, p0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    .line 61
    :cond_0
    array-length v2, v1

    if-le v2, v6, :cond_1

    const/4 v2, 0x6

    aget-object v2, v1, v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 62
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x6

    aget-object v3, v1, v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([B)V

    iput-object v2, p0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    :cond_1
    :goto_0
    return-void

    .line 64
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method public constructor <init>(Ljava/lang/String;JJI)V
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "lastModified"    # J
    .param p4, "size"    # J
    .param p6, "type"    # I

    .prologue
    const-wide/16 v0, -0x1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-wide v0, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    .line 37
    iput-wide v0, p0, Lcom/cerience/reader/app/FileItem;->size:J

    .line 68
    iput-object p1, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    .line 69
    iput-wide p2, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    .line 70
    iput-wide p4, p0, Lcom/cerience/reader/app/FileItem;->size:J

    .line 71
    iput p6, p0, Lcom/cerience/reader/app/FileItem;->type:I

    .line 72
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "lastModified"    # J
    .param p4, "size"    # J
    .param p6, "type"    # I
    .param p7, "id"    # Ljava/lang/String;
    .param p8, "url"    # Ljava/lang/String;

    .prologue
    const-wide/16 v0, -0x1

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-wide v0, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    .line 37
    iput-wide v0, p0, Lcom/cerience/reader/app/FileItem;->size:J

    .line 75
    iput-object p1, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    .line 76
    iput-wide p2, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    .line 77
    iput-wide p4, p0, Lcom/cerience/reader/app/FileItem;->size:J

    .line 78
    iput p6, p0, Lcom/cerience/reader/app/FileItem;->type:I

    .line 79
    iput-object p7, p0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    .line 80
    iput-object p8, p0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    .line 81
    return-void
.end method

.method private calcDirSize(Ljava/io/File;)J
    .locals 7
    .param p1, "dir"    # Ljava/io/File;

    .prologue
    .line 87
    const-wide/16 v3, 0x0

    .line 88
    .local v3, "size":J
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 89
    .local v2, "list":[Ljava/io/File;
    if-eqz v2, :cond_0

    .line 90
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v5, v2

    if-lt v1, v5, :cond_1

    .line 101
    .end local v1    # "i":I
    :cond_0
    return-wide v3

    .line 91
    .restart local v1    # "i":I
    :cond_1
    aget-object v0, v2, v1

    .line 92
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 93
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 94
    invoke-direct {p0, v0}, Lcom/cerience/reader/app/FileItem;->calcDirSize(Ljava/io/File;)J

    move-result-wide v5

    add-long/2addr v3, v5

    .line 90
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 96
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v3, v5

    goto :goto_1
.end method

.method public static getParent(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 242
    if-eqz p0, :cond_1

    .line 243
    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 244
    .local v0, "index":I
    if-nez v0, :cond_0

    .line 245
    const-string v1, "/"

    .line 250
    .end local v0    # "index":I
    :goto_0
    return-object v1

    .line 246
    .restart local v0    # "index":I
    :cond_0
    if-lez v0, :cond_1

    .line 247
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 250
    .end local v0    # "index":I
    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 114
    if-ne p0, p1, :cond_1

    .line 138
    :cond_0
    :goto_0
    return v1

    .line 116
    :cond_1
    if-nez p1, :cond_2

    move v1, v2

    .line 117
    goto :goto_0

    .line 118
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    if-eq v3, v4, :cond_3

    move v1, v2

    .line 119
    goto :goto_0

    :cond_3
    move-object v0, p1

    .line 120
    check-cast v0, Lcom/cerience/reader/app/FileItem;

    .line 121
    .local v0, "other":Lcom/cerience/reader/app/FileItem;
    iget-object v3, p0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    if-nez v3, :cond_4

    .line 122
    iget-object v3, v0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    if-eqz v3, :cond_5

    move v1, v2

    .line 123
    goto :goto_0

    .line 124
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    iget-object v4, v0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    move v1, v2

    .line 125
    goto :goto_0

    .line 126
    :cond_5
    iget-object v3, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    if-nez v3, :cond_6

    .line 127
    iget-object v3, v0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    if-eqz v3, :cond_7

    move v1, v2

    .line 128
    goto :goto_0

    .line 129
    :cond_6
    iget-object v3, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    iget-object v4, v0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    move v1, v2

    .line 130
    goto :goto_0

    .line 131
    :cond_7
    iget v3, p0, Lcom/cerience/reader/app/FileItem;->type:I

    iget v4, v0, Lcom/cerience/reader/app/FileItem;->type:I

    if-eq v3, v4, :cond_8

    move v1, v2

    .line 132
    goto :goto_0

    .line 133
    :cond_8
    iget-object v3, p0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    if-nez v3, :cond_9

    .line 134
    iget-object v3, v0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    if-eqz v3, :cond_0

    move v1, v2

    .line 135
    goto :goto_0

    .line 136
    :cond_9
    iget-object v3, p0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    iget-object v4, v0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    move v1, v2

    .line 137
    goto :goto_0
.end method

.method public exists()Z
    .locals 2

    .prologue
    .line 105
    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 106
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 107
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    .line 109
    .end local v0    # "file":Ljava/io/File;
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getDate()Ljava/lang/String;
    .locals 4

    .prologue
    .line 153
    iget-wide v0, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 154
    const/4 v0, 0x3

    .line 155
    const/4 v1, 0x2

    .line 154
    invoke-static {v0, v1}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v0

    .line 155
    new-instance v1, Ljava/util/Date;

    iget-wide v2, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 157
    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public getDetails(Landroid/content/Context;)Ljava/lang/String;
    .locals 5
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    .line 162
    invoke-virtual {p0}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 163
    invoke-static {p1}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 164
    .local v0, "account":Lcom/cerience/reader/app/Account;
    if-eqz v0, :cond_3

    .line 165
    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getUserName()Ljava/lang/String;

    move-result-object v2

    .line 166
    .local v2, "userName":Ljava/lang/String;
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 180
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    .end local v2    # "userName":Ljava/lang/String;
    :goto_0
    return-object v2

    .line 170
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 171
    invoke-virtual {p0}, Lcom/cerience/reader/app/FileItem;->getDate()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 172
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 173
    invoke-virtual {p0}, Lcom/cerience/reader/app/FileItem;->getHumanReadableSize()Ljava/lang/String;

    move-result-object v1

    .line 174
    .local v1, "str":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 175
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 177
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/cerience/reader/app/FileItem;->getDate()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .line 178
    goto :goto_0

    .line 180
    .end local v1    # "str":Ljava/lang/String;
    :cond_3
    const-string v2, ""

    goto :goto_0
.end method

.method public getFile()Ljava/io/File;
    .locals 2

    .prologue
    .line 184
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getHumanReadableSize()Ljava/lang/String;
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 188
    iget v0, p0, Lcom/cerience/reader/app/FileItem;->type:I

    if-ne v0, v2, :cond_0

    .line 189
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/cerience/reader/app/FileItem;->calcDirSize(Ljava/io/File;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cerience/reader/app/FileItem;->size:J

    .line 191
    :cond_0
    iget-wide v0, p0, Lcom/cerience/reader/app/FileItem;->size:J

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->getHumanReadableSize(JZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 195
    iget-object v0, p0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getLastModified()J
    .locals 2

    .prologue
    .line 199
    iget-wide v0, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    return-wide v0
.end method

.method public getName(Landroid/content/Context;)Ljava/lang/String;
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    .line 203
    invoke-virtual {p0}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 204
    invoke-static {p1}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 205
    .local v0, "account":Lcom/cerience/reader/app/Account;
    if-eqz v0, :cond_0

    .line 206
    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getAccountName()Ljava/lang/String;

    move-result-object v1

    .line 207
    .local v1, "accountName":Ljava/lang/String;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 229
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    .end local v1    # "accountName":Ljava/lang/String;
    :goto_0
    return-object v1

    .line 214
    .restart local v0    # "account":Lcom/cerience/reader/app/Account;
    :cond_0
    iget v3, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v4, 0x6

    if-ne v3, v4, :cond_1

    .line 215
    const v3, 0x7f040020

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 216
    :cond_1
    iget v3, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_2

    .line 217
    const v3, 0x7f040021

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 218
    :cond_2
    iget v3, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v4, 0x5

    if-ne v3, v4, :cond_3

    .line 219
    const v3, 0x7f040022

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 220
    :cond_3
    iget v3, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v4, 0x7

    if-ne v3, v4, :cond_4

    .line 221
    const v3, 0x7f040023

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 223
    :cond_4
    const-string v1, ""

    goto :goto_0

    .line 225
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    :cond_5
    iget-object v3, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    .line 226
    .local v2, "index":I
    if-ltz v2, :cond_6

    .line 227
    iget-object v3, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    iget-object v4, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 229
    :cond_6
    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    goto :goto_0
.end method

.method public getParent()Ljava/lang/String;
    .locals 1

    .prologue
    .line 238
    iget-object v0, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    invoke-static {v0}, Lcom/cerience/reader/app/FileItem;->getParent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getParentFile()Ljava/io/File;
    .locals 2

    .prologue
    .line 254
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FileItem;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 234
    iget-object v0, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getSize()J
    .locals 2

    .prologue
    .line 258
    iget-wide v0, p0, Lcom/cerience/reader/app/FileItem;->size:J

    return-wide v0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 262
    iget v0, p0, Lcom/cerience/reader/app/FileItem;->type:I

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 266
    iget-object v0, p0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 5

    .prologue
    const/4 v3, 0x0

    .line 143
    const/16 v0, 0x1f

    .line 144
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 145
    .local v1, "result":I
    iget-object v2, p0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    if-nez v2, :cond_0

    move v2, v3

    :goto_0
    add-int/lit8 v1, v2, 0x1f

    .line 146
    mul-int/lit8 v4, v1, 0x1f

    iget-object v2, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    if-nez v2, :cond_1

    move v2, v3

    :goto_1
    add-int v1, v4, v2

    .line 147
    mul-int/lit8 v2, v1, 0x1f

    iget v4, p0, Lcom/cerience/reader/app/FileItem;->type:I

    add-int v1, v2, v4

    .line 148
    mul-int/lit8 v2, v1, 0x1f

    iget-object v4, p0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    if-nez v4, :cond_2

    :goto_2
    add-int v1, v2, v3

    .line 149
    return v1

    .line 145
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    goto :goto_0

    .line 146
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    goto :goto_1

    .line 148
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    goto :goto_2
.end method

.method public isAccount()Z
    .locals 2

    .prologue
    .line 270
    iget v0, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 271
    iget v0, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    .line 270
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isDirectory()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 275
    iget v1, p0, Lcom/cerience/reader/app/FileItem;->type:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFile()Z
    .locals 2

    .prologue
    .line 279
    iget v0, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isUp()Z
    .locals 2

    .prologue
    .line 283
    iget v0, p0, Lcom/cerience/reader/app/FileItem;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 287
    iput-object p1, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    .line 288
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 292
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 294
    .local v0, "sb":Ljava/lang/StringBuffer;
    const/4 v1, 0x7

    :try_start_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 295
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 296
    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->path:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 297
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 298
    iget-wide v1, p0, Lcom/cerience/reader/app/FileItem;->lastModified:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    .line 299
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 300
    iget-wide v1, p0, Lcom/cerience/reader/app/FileItem;->size:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    .line 301
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 302
    iget v1, p0, Lcom/cerience/reader/app/FileItem;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 303
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 304
    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 305
    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 307
    :cond_0
    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 308
    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 309
    iget-object v1, p0, Lcom/cerience/reader/app/FileItem;->url:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 312
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 311
    :catch_0
    move-exception v1

    goto :goto_0
.end method
