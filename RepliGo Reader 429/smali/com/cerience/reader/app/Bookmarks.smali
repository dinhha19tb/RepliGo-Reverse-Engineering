.class public Lcom/cerience/reader/app/Bookmarks;
.super Ljava/lang/Object;
.source "Bookmarks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/content/Context;Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;)V
    .locals 5
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "bi"    # Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    .prologue
    .line 25
    invoke-static {p0}, Lcom/cerience/reader/app/Bookmarks;->load(Landroid/content/Context;)Ljava/util/Vector;

    move-result-object v1

    .line 28
    .local v1, "bookmarks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    iget-object v3, p1, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    iget v4, p1, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->numPages:I

    invoke-static {v1, v3, v4}, Lcom/cerience/reader/app/Bookmarks;->find(Ljava/util/Vector;Ljava/lang/String;I)Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    move-result-object v0

    .line 29
    .local v0, "bi2":Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;
    if-eqz v0, :cond_0

    .line 30
    invoke-virtual {v1, v0}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    .line 33
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    .line 36
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getNumBookmarks(Landroid/content/Context;)I

    move-result v2

    .line 37
    .local v2, "numBookmarks":I
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v3

    if-le v3, v2, :cond_1

    .line 38
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/util/Vector;->removeElementAt(I)V

    .line 41
    :cond_1
    invoke-static {p0, v1}, Lcom/cerience/reader/app/Bookmarks;->save(Landroid/content/Context;Ljava/util/Vector;)V

    .line 42
    return-void
.end method

.method public static find(Landroid/content/Context;Ljava/lang/String;I)Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "pathName"    # Ljava/lang/String;
    .param p2, "numPages"    # I

    .prologue
    .line 45
    invoke-static {p0}, Lcom/cerience/reader/app/Bookmarks;->load(Landroid/content/Context;)Ljava/util/Vector;

    move-result-object v0

    .line 46
    .local v0, "bookmarks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    invoke-static {v0, p1, p2}, Lcom/cerience/reader/app/Bookmarks;->find(Ljava/util/Vector;Ljava/lang/String;I)Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    move-result-object v1

    return-object v1
.end method

.method private static find(Ljava/util/Vector;Ljava/lang/String;I)Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;
    .locals 3
    .param p1, "pathName"    # Ljava/lang/String;
    .param p2, "numPages"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;",
            ">;",
            "Ljava/lang/String;",
            "I)",
            "Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;"
        }
    .end annotation

    .prologue
    .line 50
    .local p0, "bookmarks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    invoke-virtual {p0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    :cond_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_2

    .line 56
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return-object v0

    .line 51
    :cond_2
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    .line 52
    .local v0, "bi":Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;
    iget-object v2, v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 53
    if-eqz p2, :cond_1

    iget v2, v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->numPages:I

    if-ne v2, p2, :cond_0

    goto :goto_0
.end method

.method private static load(Landroid/content/Context;)Ljava/util/Vector;
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 61
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 64
    .local v0, "bookmarks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 67
    .local v3, "sp":Landroid/content/SharedPreferences;
    const/4 v1, 0x1

    .line 69
    .local v1, "i":I
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "cer_bookmark_info_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 70
    .local v2, "key":Ljava/lang/String;
    invoke-interface {v3, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 71
    new-instance v4, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    const-string v5, ""

    invoke-interface {v3, v2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 72
    add-int/lit8 v1, v1, 0x1

    .line 68
    goto :goto_0

    .line 75
    :cond_0
    return-object v0
.end method

.method public static remove(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 79
    const/4 v1, 0x1

    new-array v0, v1, [Lcom/cerience/reader/app/FileItem;

    .line 80
    .local v0, "fileItems":[Lcom/cerience/reader/app/FileItem;
    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 81
    invoke-static {p0, v0}, Lcom/cerience/reader/app/Bookmarks;->remove(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;)V

    .line 82
    return-void
.end method

.method public static remove(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;)V
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 86
    invoke-static {p0}, Lcom/cerience/reader/app/Bookmarks;->load(Landroid/content/Context;)Ljava/util/Vector;

    move-result-object v1

    .line 89
    .local v1, "bookmarks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    invoke-static {p0}, Lcom/cerience/reader/app/Bookmarks;->removeAll(Landroid/content/Context;)V

    .line 92
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v6, p1

    if-lt v3, v6, :cond_0

    .line 115
    invoke-static {p0, v1}, Lcom/cerience/reader/app/Bookmarks;->save(Landroid/content/Context;Ljava/util/Vector;)V

    .line 116
    return-void

    .line 93
    :cond_0
    aget-object v2, p1, v3

    .line 94
    .local v2, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 95
    .local v5, "pathName":Ljava/lang/String;
    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_1

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 97
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 99
    :cond_1
    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .local v4, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_3

    .line 92
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 100
    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    .line 101
    .local v0, "bi":Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;
    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 103
    iget-object v6, v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 104
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 106
    :cond_4
    iget-object v6, v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 108
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_2
.end method

.method private static removeAll(Landroid/content/Context;)V
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 120
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 121
    .local v2, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 124
    .local v3, "spe":Landroid/content/SharedPreferences$Editor;
    const/4 v0, 0x1

    .line 126
    .local v0, "i":I
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "cer_bookmark_info_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 127
    .local v1, "key":Ljava/lang/String;
    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 128
    invoke-interface {v3, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 129
    add-int/lit8 v0, v0, 0x1

    .line 125
    goto :goto_0

    .line 132
    :cond_0
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 133
    return-void
.end method

.method public static rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "newName"    # Ljava/lang/String;

    .prologue
    .line 137
    invoke-static {p0}, Lcom/cerience/reader/app/Bookmarks;->load(Landroid/content/Context;)Ljava/util/Vector;

    move-result-object v1

    .line 140
    .local v1, "bookmarks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    invoke-static {p0}, Lcom/cerience/reader/app/Bookmarks;->removeAll(Landroid/content/Context;)V

    .line 143
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 144
    .local v3, "oldName":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 145
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 147
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 149
    :cond_0
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 151
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 156
    :cond_1
    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_3

    .line 171
    :goto_1
    invoke-static {p0, v1}, Lcom/cerience/reader/app/Bookmarks;->save(Landroid/content/Context;Ljava/util/Vector;)V

    .line 172
    return-void

    .line 157
    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    .line 158
    .local v0, "bi":Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 160
    iget-object v4, v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 161
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    goto :goto_0

    .line 163
    :cond_4
    iget-object v4, v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 165
    iput-object p2, v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    goto :goto_1
.end method

.method private static save(Landroid/content/Context;Ljava/util/Vector;)V
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 176
    .local p1, "bookmarks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 179
    .local v4, "spe":Landroid/content/SharedPreferences$Editor;
    const/4 v2, 0x1

    .line 180
    .local v2, "i":I
    invoke-virtual {p1}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-nez v6, :cond_0

    .line 187
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 188
    return-void

    .line 181
    :cond_0
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    .line 182
    .local v0, "bi":Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "cer_bookmark_info_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 183
    .local v3, "key":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->toString()Ljava/lang/String;

    move-result-object v5

    .line 184
    .local v5, "value":Ljava/lang/String;
    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 185
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method
