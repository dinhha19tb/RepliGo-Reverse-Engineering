.class Lcom/cerience/reader/app/Cache$1;
.super Ljava/lang/Object;
.source "Cache.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;J)J
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public compare(Ljava/io/File;Ljava/io/File;)I
    .locals 9
    .param p1, "f1"    # Ljava/io/File;
    .param p2, "f2"    # Ljava/io/File;

    .prologue
    const/4 v7, -0x1

    .line 296
    const-string v8, "lastAccessed"

    invoke-static {p1, v8}, Lcom/cerience/reader/app/Cache;->getMetadataValue(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 297
    .local v5, "val1":Ljava/lang/String;
    const-string v8, "lastAccessed"

    invoke-static {p2, v8}, Lcom/cerience/reader/app/Cache;->getMetadataValue(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 298
    .local v6, "val2":Ljava/lang/String;
    if-eqz v5, :cond_1

    if-eqz v6, :cond_1

    .line 300
    :try_start_0
    invoke-static {v5}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 301
    .local v1, "last1":J
    invoke-static {v6}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v3

    .line 302
    .local v3, "last2":J
    cmp-long v8, v1, v3

    if-gez v8, :cond_0

    .line 310
    .end local v1    # "last1":J
    .end local v3    # "last2":J
    :goto_0
    return v7

    .line 304
    .restart local v1    # "last1":J
    .restart local v3    # "last2":J
    :cond_0
    cmp-long v7, v1, v3

    if-lez v7, :cond_1

    .line 305
    const/4 v7, 0x1

    goto :goto_0

    .line 306
    .end local v1    # "last1":J
    .end local v3    # "last2":J
    :catch_0
    move-exception v0

    .line 307
    .local v0, "e":Ljava/lang/NumberFormatException;
    goto :goto_0

    .line 310
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_1
    const/4 v7, 0x0

    goto :goto_0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/app/Cache$1;->compare(Ljava/io/File;Ljava/io/File;)I

    move-result v0

    return v0
.end method
