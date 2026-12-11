.class Lcom/cerience/reader/pdf/CidToUnicodeTableK1;
.super Ljava/lang/Object;
.source "CidToUnicodeTableK1.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/CidToUnicodeTableK1$Korea1Table;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCidToUnicodeTable(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 3
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 1867
    invoke-static {}, Lcom/cerience/reader/pdf/CidToUnicodeTableK1$Korea1Table;->access$0()[I

    move-result-object v0

    .line 1868
    .local v0, "c":[I
    new-instance v1, Lcom/cerience/reader/pdf/CharCodeToUnicode;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;-><init>(Ljava/lang/String;[ILjava/util/Vector;)V

    return-object v1
.end method
