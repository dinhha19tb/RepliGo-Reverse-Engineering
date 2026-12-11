.class public Lcom/cerience/reader/app/RecentDocuments;
.super Ljava/lang/Object;
.source "RecentDocuments.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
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

.method public static add(Landroid/content/Context;Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;)V
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "rdi"    # Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    .prologue
    .line 25
    invoke-static {p0}, Lcom/cerience/reader/app/RecentDocuments;->load(Landroid/content/Context;)Ljava/util/Vector;

    move-result-object v2

    .line 28
    .local v2, "recent":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    iget-object v3, p1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cerience/reader/app/RecentDocuments;->find(Ljava/util/Vector;Ljava/lang/String;)Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    move-result-object v1

    .line 29
    .local v1, "rdi2":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    if-eqz v1, :cond_0

    .line 30
    invoke-virtual {v2, v1}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    .line 33
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    .line 36
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getNumRecentDocs(Landroid/content/Context;)I

    move-result v0

    .line 37
    .local v0, "numRecentDocs":I
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v3

    if-le v3, v0, :cond_1

    .line 38
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/Vector;->removeElementAt(I)V

    .line 41
    :cond_1
    invoke-static {p0, v2}, Lcom/cerience/reader/app/RecentDocuments;->save(Landroid/content/Context;Ljava/util/Vector;)V

    .line 42
    return-void
.end method

.method public static find(Landroid/content/Context;Ljava/lang/String;)Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "pathName"    # Ljava/lang/String;

    .prologue
    .line 45
    invoke-static {p0}, Lcom/cerience/reader/app/RecentDocuments;->load(Landroid/content/Context;)Ljava/util/Vector;

    move-result-object v0

    .line 46
    .local v0, "recent":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    invoke-static {v0, p1}, Lcom/cerience/reader/app/RecentDocuments;->find(Ljava/util/Vector;Ljava/lang/String;)Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    move-result-object v1

    return-object v1
.end method

.method private static find(Ljava/util/Vector;Ljava/lang/String;)Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    .locals 3
    .param p1, "pathName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;"
        }
    .end annotation

    .prologue
    .line 50
    .local p0, "recent":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    invoke-virtual {p0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    :cond_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_1

    .line 55
    const/4 v1, 0x0

    :goto_0
    return-object v1

    .line 51
    :cond_1
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    .line 52
    .local v1, "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    iget-object v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0
.end method

.method public static getFileItems(Landroid/content/Context;)[Lcom/cerience/reader/app/FileItem;
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 59
    invoke-static {p0}, Lcom/cerience/reader/app/RecentDocuments;->load(Landroid/content/Context;)Ljava/util/Vector;

    move-result-object v4

    .line 60
    .local v4, "recent":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v5

    new-array v1, v5, [Lcom/cerience/reader/app/FileItem;

    .line 61
    .local v1, "fileItems":[Lcom/cerience/reader/app/FileItem;
    const/4 v2, 0x0

    .line 62
    .local v2, "i":I
    invoke-virtual {v4}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-nez v5, :cond_0

    .line 67
    return-object v1

    .line 63
    :cond_0
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    .line 64
    .local v3, "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    iget-object v5, v3, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    aput-object v5, v1, v2

    .line 65
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private static load(Landroid/content/Context;)Ljava/util/Vector;
    .locals 9
    .param p0, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 72
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    .line 75
    .local v5, "recent":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 78
    .local v6, "sp":Landroid/content/SharedPreferences;
    const-string v7, "cloud"

    invoke-static {p0, v7}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 79
    .local v0, "cloudPath":Ljava/lang/String;
    const/4 v2, 0x1

    .line 81
    .local v2, "i":I
    :goto_0
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "cer_recent_doc_info_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 82
    .local v3, "key":Ljava/lang/String;
    invoke-interface {v6, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 83
    new-instance v4, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    const-string v7, ""

    invoke-interface {v6, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;-><init>(Ljava/lang/String;)V

    .line 84
    .local v4, "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    iget-object v7, v4, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 88
    new-instance v1, Ljava/io/File;

    iget-object v7, v4, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 89
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 90
    new-instance v7, Lcom/cerience/reader/app/FileItem;

    invoke-direct {v7, v1}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/io/File;)V

    iput-object v7, v4, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 93
    .end local v1    # "file":Ljava/io/File;
    :cond_0
    invoke-virtual {v5, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 94
    add-int/lit8 v2, v2, 0x1

    .line 80
    goto :goto_0

    .line 98
    .end local v4    # "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    :cond_1
    return-object v5
.end method

.method public static remove(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 102
    const/4 v1, 0x1

    new-array v0, v1, [Lcom/cerience/reader/app/FileItem;

    .line 103
    .local v0, "fileItems":[Lcom/cerience/reader/app/FileItem;
    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 104
    invoke-static {p0, v0}, Lcom/cerience/reader/app/RecentDocuments;->remove(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;)V

    .line 105
    return-void
.end method

.method public static remove(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;)V
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 109
    invoke-static {p0}, Lcom/cerience/reader/app/RecentDocuments;->load(Landroid/content/Context;)Ljava/util/Vector;

    move-result-object v5

    .line 112
    .local v5, "recent":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    invoke-static {p0}, Lcom/cerience/reader/app/RecentDocuments;->removeAll(Landroid/content/Context;)V

    .line 115
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v6, p1

    if-lt v1, v6, :cond_0

    .line 138
    invoke-static {p0, v5}, Lcom/cerience/reader/app/RecentDocuments;->save(Landroid/content/Context;Ljava/util/Vector;)V

    .line 139
    return-void

    .line 116
    :cond_0
    aget-object v0, p1, v1

    .line 117
    .local v0, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 118
    .local v3, "pathName":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_1

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 120
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 122
    :cond_1
    invoke-virtual {v5}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_3

    .line 115
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 123
    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    .line 124
    .local v4, "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 126
    iget-object v6, v4, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v6}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 127
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 129
    :cond_4
    iget-object v6, v4, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v6}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 131
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_2
.end method

.method public static removeAll(Landroid/content/Context;)V
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 143
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 144
    .local v2, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 147
    .local v3, "spe":Landroid/content/SharedPreferences$Editor;
    const/4 v0, 0x1

    .line 149
    .local v0, "i":I
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "cer_recent_doc_info_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 150
    .local v1, "key":Ljava/lang/String;
    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 151
    invoke-interface {v3, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 152
    add-int/lit8 v0, v0, 0x1

    .line 148
    goto :goto_0

    .line 155
    :cond_0
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 156
    return-void
.end method

.method public static rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "newName"    # Ljava/lang/String;

    .prologue
    .line 160
    invoke-static {p0}, Lcom/cerience/reader/app/RecentDocuments;->load(Landroid/content/Context;)Ljava/util/Vector;

    move-result-object v3

    .line 163
    .local v3, "recent":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    invoke-static {p0}, Lcom/cerience/reader/app/RecentDocuments;->removeAll(Landroid/content/Context;)V

    .line 166
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 167
    .local v1, "oldName":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 168
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 170
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 172
    :cond_0
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 174
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 179
    :cond_1
    invoke-virtual {v3}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_3

    .line 194
    :goto_1
    invoke-static {p0, v3}, Lcom/cerience/reader/app/RecentDocuments;->save(Landroid/content/Context;Ljava/util/Vector;)V

    .line 195
    return-void

    .line 180
    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    .line 181
    .local v2, "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 183
    iget-object v4, v2, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 184
    iget-object v4, v2, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v2, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v6}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/FileItem;->setPath(Ljava/lang/String;)V

    goto :goto_0

    .line 186
    :cond_4
    iget-object v4, v2, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 188
    iget-object v4, v2, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v4, p2}, Lcom/cerience/reader/app/FileItem;->setPath(Ljava/lang/String;)V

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
            "Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 199
    .local p1, "recent":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 202
    .local v4, "spe":Landroid/content/SharedPreferences$Editor;
    const/4 v1, 0x1

    .line 203
    .local v1, "i":I
    invoke-virtual {p1}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-nez v6, :cond_0

    .line 210
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 211
    return-void

    .line 204
    :cond_0
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    .line 205
    .local v3, "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "cer_recent_doc_info_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 206
    .local v2, "key":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->toString()Ljava/lang/String;

    move-result-object v5

    .line 207
    .local v5, "value":Ljava/lang/String;
    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 208
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
