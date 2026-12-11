.class public abstract Lcom/cerience/reader/pdf/LinkAction;
.super Ljava/lang/Object;
.source "LinkAction.java"


# static fields
.field public static final actionGoTo:I = 0x1

.field public static final actionGoToR:I = 0x2

.field public static final actionLaunch:I = 0x3

.field public static final actionMovie:I = 0x6

.field public static final actionNamed:I = 0x5

.field public static final actionURI:I = 0x4

.field public static final actionUnknown:I = 0x7


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getFileSpecName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 14
    .param p0, "fileSpecObj"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    const/4 v13, 0x2

    const/16 v12, 0x5c

    const/16 v11, 0x2f

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 122
    const-string v9, "os.name"

    invoke-static {v9}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .local v5, "os":Ljava/lang/String;
    if-eqz v5, :cond_1

    .line 123
    const-string v9, "Windows"

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    move v6, v7

    .line 125
    .local v6, "win":Z
    :goto_0
    const/4 v3, 0x0

    .line 128
    .local v3, "name":Ljava/lang/StringBuffer;
    instance-of v9, p0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v9, :cond_2

    .line 129
    new-instance v3, Ljava/lang/StringBuffer;

    .end local v3    # "name":Ljava/lang/StringBuffer;
    check-cast p0, Lcom/cerience/reader/pdf/PDFString;

    .end local p0    # "fileSpecObj":Ljava/lang/Object;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 146
    .restart local v3    # "name":Ljava/lang/StringBuffer;
    :cond_0
    :goto_1
    if-nez v3, :cond_5

    .line 147
    new-instance v7, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v8, "Illegal file spec in link"

    invoke-direct {v7, v8}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v7

    .end local v3    # "name":Ljava/lang/StringBuffer;
    .end local v6    # "win":Z
    .restart local p0    # "fileSpecObj":Ljava/lang/Object;
    :cond_1
    move v6, v8

    .line 122
    goto :goto_0

    .line 132
    .restart local v3    # "name":Ljava/lang/StringBuffer;
    .restart local v6    # "win":Z
    :cond_2
    instance-of v9, p0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v9, :cond_0

    move-object v0, p0

    .line 133
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 134
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    if-eqz v6, :cond_4

    .line 135
    const-string v9, "/DOS"

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 139
    .local v4, "obj":Ljava/lang/Object;
    :goto_2
    instance-of v9, v4, Lcom/cerience/reader/pdf/PDFString;

    if-nez v9, :cond_3

    .line 140
    const-string v9, "/F"

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    instance-of v9, v4, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v9, :cond_0

    .line 141
    :cond_3
    new-instance v3, Ljava/lang/StringBuffer;

    .end local v3    # "name":Ljava/lang/StringBuffer;
    check-cast v4, Lcom/cerience/reader/pdf/PDFString;

    .end local v4    # "obj":Ljava/lang/Object;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .restart local v3    # "name":Ljava/lang/StringBuffer;
    goto :goto_1

    .line 137
    :cond_4
    const-string v9, "/Unix"

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj":Ljava/lang/Object;
    goto :goto_2

    .line 151
    .end local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v4    # "obj":Ljava/lang/Object;
    .end local p0    # "fileSpecObj":Ljava/lang/Object;
    :cond_5
    if-eqz v6, :cond_7

    .line 157
    const/4 v1, 0x0

    .line 158
    .local v1, "i":I
    invoke-virtual {v3, v8}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v9

    if-ne v9, v11, :cond_6

    .line 159
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    if-lt v9, v13, :cond_8

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v9

    if-ne v9, v11, :cond_8

    .line 160
    invoke-virtual {v3, v8}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 161
    const/4 v1, 0x0

    .line 183
    :cond_6
    :goto_3
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    if-lt v1, v7, :cond_10

    .line 196
    .end local v1    # "i":I
    :cond_7
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 162
    .restart local v1    # "i":I
    :cond_8
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    if-lt v9, v13, :cond_c

    .line 163
    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v9

    const/16 v10, 0x61

    if-lt v9, v10, :cond_9

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v9

    const/16 v10, 0x7a

    if-le v9, v10, :cond_a

    .line 164
    :cond_9
    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v9

    const/16 v10, 0x41

    if-lt v9, v10, :cond_c

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v9

    const/16 v10, 0x5a

    if-gt v9, v10, :cond_c

    .line 165
    :cond_a
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    if-eq v9, v13, :cond_b

    invoke-virtual {v3, v13}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v9

    if-ne v9, v11, :cond_c

    .line 166
    :cond_b
    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v9

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuffer;->setCharAt(IC)V

    .line 167
    const/16 v8, 0x3a

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuffer;->setCharAt(IC)V

    .line 168
    const/4 v1, 0x2

    .line 169
    goto :goto_3

    .line 170
    :cond_c
    const/4 v2, 0x2

    .local v2, "j":I
    :goto_4
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    if-lt v2, v7, :cond_e

    .line 176
    :cond_d
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    if-ge v2, v7, :cond_6

    .line 177
    invoke-virtual {v3, v8, v12}, Ljava/lang/StringBuffer;->setCharAt(IC)V

    .line 178
    invoke-virtual {v3, v8, v12}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    .line 179
    const/4 v1, 0x2

    .line 183
    goto :goto_3

    .line 171
    :cond_e
    add-int/lit8 v7, v2, -0x1

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v7

    if-eq v7, v12, :cond_f

    .line 172
    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v7

    if-eq v7, v11, :cond_d

    .line 170
    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 184
    .end local v2    # "j":I
    :cond_10
    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v7

    if-ne v7, v11, :cond_12

    .line 185
    invoke-virtual {v3, v1, v12}, Ljava/lang/StringBuffer;->setCharAt(IC)V

    .line 183
    :cond_11
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 186
    :cond_12
    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v7

    if-ne v7, v12, :cond_11

    .line 187
    add-int/lit8 v7, v1, 0x1

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v8

    if-ge v7, v8, :cond_11

    .line 188
    add-int/lit8 v7, v1, 0x1

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v7

    if-ne v7, v11, :cond_11

    .line 189
    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    goto :goto_5
.end method

.method static parseAction(Ljava/lang/Object;Ljava/lang/String;)Lcom/cerience/reader/pdf/LinkAction;
    .locals 8
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "baseURI"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 51
    instance-of v6, p0, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v6, :cond_0

    .line 52
    new-instance v6, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v7, "Bad annotation action"

    invoke-direct {v6, v7}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v6

    :cond_0
    move-object v1, p0

    .line 54
    check-cast v1, Lcom/cerience/reader/pdf/PDFDict;

    .line 56
    .local v1, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v6, "/S"

    invoke-virtual {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 59
    .local v2, "obj2":Ljava/lang/Object;
    const-string v6, "/GoTo"

    if-ne v2, v6, :cond_1

    .line 60
    const-string v6, "/D"

    invoke-virtual {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 62
    .local v3, "obj3":Ljava/lang/Object;
    :try_start_0
    new-instance v0, Lcom/cerience/reader/pdf/LinkGoTo;

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/LinkGoTo;-><init>(Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    .end local v2    # "obj2":Ljava/lang/Object;
    .end local v3    # "obj3":Ljava/lang/Object;
    .local v0, "action":Lcom/cerience/reader/pdf/LinkAction;
    :goto_0
    return-object v0

    .line 63
    .end local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    .restart local v2    # "obj2":Ljava/lang/Object;
    .restart local v3    # "obj3":Ljava/lang/Object;
    :catch_0
    move-exception v5

    .line 67
    .local v5, "se":Lcom/cerience/reader/pdf/SyntaxException;
    const/4 v0, 0x0

    .line 70
    .restart local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    goto :goto_0

    .end local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    .end local v3    # "obj3":Ljava/lang/Object;
    .end local v5    # "se":Lcom/cerience/reader/pdf/SyntaxException;
    :cond_1
    const-string v6, "/GoToR"

    if-ne v2, v6, :cond_2

    .line 71
    const-string v6, "/F"

    invoke-virtual {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 72
    .restart local v3    # "obj3":Ljava/lang/Object;
    const-string v6, "/D"

    invoke-virtual {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 73
    .local v4, "obj4":Ljava/lang/Object;
    new-instance v0, Lcom/cerience/reader/pdf/LinkGoToR;

    invoke-direct {v0, v3, v4}, Lcom/cerience/reader/pdf/LinkGoToR;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 76
    .restart local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    goto :goto_0

    .end local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    .end local v3    # "obj3":Ljava/lang/Object;
    .end local v4    # "obj4":Ljava/lang/Object;
    :cond_2
    const-string v6, "/Launch"

    if-ne v2, v6, :cond_3

    .line 77
    new-instance v0, Lcom/cerience/reader/pdf/LinkLaunch;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/LinkLaunch;-><init>(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 80
    .restart local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    goto :goto_0

    .end local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    :cond_3
    const-string v6, "/URI"

    if-ne v2, v6, :cond_4

    .line 81
    const-string v6, "/URI"

    invoke-virtual {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 82
    .restart local v3    # "obj3":Ljava/lang/Object;
    new-instance v0, Lcom/cerience/reader/pdf/LinkURI;

    invoke-direct {v0, v3, p1}, Lcom/cerience/reader/pdf/LinkURI;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    .restart local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    goto :goto_0

    .end local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    .end local v3    # "obj3":Ljava/lang/Object;
    :cond_4
    const-string v6, "/Named"

    if-ne v2, v6, :cond_5

    .line 86
    const-string v6, "/N"

    invoke-virtual {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 87
    .restart local v3    # "obj3":Ljava/lang/Object;
    new-instance v0, Lcom/cerience/reader/pdf/LinkNamed;

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/LinkNamed;-><init>(Ljava/lang/Object;)V

    .line 90
    .restart local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    goto :goto_0

    .end local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    .end local v3    # "obj3":Ljava/lang/Object;
    :cond_5
    const-string v6, "Movie"

    if-ne v2, v6, :cond_6

    .line 91
    const-string v6, "/Annot"

    invoke-virtual {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 92
    .restart local v3    # "obj3":Ljava/lang/Object;
    const-string v6, "/T"

    invoke-virtual {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 93
    .restart local v4    # "obj4":Ljava/lang/Object;
    new-instance v0, Lcom/cerience/reader/pdf/LinkMovie;

    invoke-direct {v0, v3, v4}, Lcom/cerience/reader/pdf/LinkMovie;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 96
    .restart local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    goto :goto_0

    .end local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    .end local v3    # "obj3":Ljava/lang/Object;
    .end local v4    # "obj4":Ljava/lang/Object;
    :cond_6
    instance-of v6, v2, Ljava/lang/String;

    if-eqz v6, :cond_7

    move-object v6, v2

    check-cast v6, Ljava/lang/String;

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 97
    new-instance v0, Lcom/cerience/reader/pdf/LinkUnknown;

    check-cast v2, Ljava/lang/String;

    .end local v2    # "obj2":Ljava/lang/Object;
    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Lcom/cerience/reader/pdf/LinkUnknown;-><init>(Ljava/lang/String;)V

    .line 100
    .restart local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    goto :goto_0

    .line 101
    .end local v0    # "action":Lcom/cerience/reader/pdf/LinkAction;
    .restart local v2    # "obj2":Ljava/lang/Object;
    :cond_7
    new-instance v6, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v7, "Bad annotation action"

    invoke-direct {v6, v7}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method static parseDest(Ljava/lang/Object;)Lcom/cerience/reader/pdf/LinkAction;
    .locals 1
    .param p0, "obj"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 38
    new-instance v0, Lcom/cerience/reader/pdf/LinkGoTo;

    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/LinkGoTo;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public abstract getKind()I
.end method
