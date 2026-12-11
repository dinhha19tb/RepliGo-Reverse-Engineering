.class Lcom/cerience/reader/pdf/StandardSecurityHandler;
.super Lcom/cerience/reader/pdf/SecurityHandler;
.source "StandardSecurityHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;
    }
.end annotation


# instance fields
.field private encAlgorithm:I

.field private encRevision:I

.field private encVersion:I

.field private encryptMetadata:Z

.field private fileID:Ljava/lang/String;

.field private fileKey:[B

.field private fileKeyLength:I

.field private ok:Z

.field private ownerKey:Ljava/lang/String;

.field private ownerPasswordOk:Z

.field private permFlags:I

.field private userKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFDoc;Ljava/lang/Object;)V
    .locals 20
    .param p1, "docA"    # Lcom/cerience/reader/pdf/PDFDoc;
    .param p2, "encryptDictA"    # Ljava/lang/Object;

    .prologue
    .line 46
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/pdf/SecurityHandler;-><init>(Lcom/cerience/reader/pdf/PDFDoc;)V

    .line 34
    const/16 v17, 0x10

    move/from16 v0, v17

    new-array v0, v0, [B

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKey:[B

    .line 55
    const/16 v17, 0x0

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->ok:Z

    .line 56
    const/16 v17, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileID:Ljava/lang/String;

    .line 57
    const/16 v17, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->ownerKey:Ljava/lang/String;

    .line 58
    const/16 v17, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->userKey:Ljava/lang/String;

    move-object/from16 v17, p2

    .line 60
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/V"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .local v16, "versionObj":Ljava/lang/Object;
    move-object/from16 v17, p2

    .line 61
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/R"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    .local v12, "revisionObj":Ljava/lang/Object;
    move-object/from16 v17, p2

    .line 62
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/Length"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .local v9, "lengthObj":Ljava/lang/Object;
    move-object/from16 v17, p2

    .line 63
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/O"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .local v10, "ownerKeyObj":Ljava/lang/Object;
    move-object/from16 v17, p2

    .line 64
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/U"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    .local v15, "userKeyObj":Ljava/lang/Object;
    move-object/from16 v17, p2

    .line 65
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/P"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .line 66
    .local v11, "permObj":Ljava/lang/Object;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/XRef;->getTrailerDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v17

    const-string v18, "/ID"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 67
    .local v7, "fileIDObj":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v0, v0, Ljava/lang/Integer;

    move/from16 v17, v0

    if-eqz v17, :cond_c

    .line 68
    instance-of v0, v12, Ljava/lang/Integer;

    move/from16 v17, v0

    if-eqz v17, :cond_c

    .line 69
    instance-of v0, v10, Lcom/cerience/reader/pdf/PDFString;

    move/from16 v17, v0

    if-eqz v17, :cond_c

    move-object/from16 v17, v10

    .line 70
    check-cast v17, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v17

    const/16 v18, 0x20

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_c

    .line 71
    instance-of v0, v15, Lcom/cerience/reader/pdf/PDFString;

    move/from16 v17, v0

    if-eqz v17, :cond_c

    move-object/from16 v17, v15

    .line 72
    check-cast v17, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v17

    const/16 v18, 0x20

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_c

    .line 73
    instance-of v0, v11, Ljava/lang/Integer;

    move/from16 v17, v0

    if-eqz v17, :cond_c

    .line 74
    check-cast v16, Ljava/lang/Integer;

    .end local v16    # "versionObj":Ljava/lang/Object;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    .line 75
    check-cast v12, Ljava/lang/Integer;

    .end local v12    # "revisionObj":Ljava/lang/Object;
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    .line 76
    const/16 v17, 0x0

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encAlgorithm:I

    .line 79
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    move/from16 v17, v0

    const/16 v18, 0x2

    move/from16 v0, v17

    move/from16 v1, v18

    if-eq v0, v1, :cond_0

    instance-of v0, v9, Ljava/lang/Integer;

    move/from16 v17, v0

    if-nez v17, :cond_5

    .line 80
    :cond_0
    const/16 v17, 0x5

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKeyLength:I

    .line 84
    .end local v9    # "lengthObj":Ljava/lang/Object;
    :goto_0
    const/16 v17, 0x1

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encryptMetadata:Z

    .line 89
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    move/from16 v17, v0

    const/16 v18, 0x4

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_2

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    move/from16 v17, v0

    const/16 v18, 0x4

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_2

    move-object/from16 v17, p2

    .line 90
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/CF"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .local v5, "cryptFiltersObj":Ljava/lang/Object;
    move-object/from16 v17, p2

    .line 91
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/StmF"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .local v13, "streamFilterObj":Ljava/lang/Object;
    move-object/from16 v17, p2

    .line 92
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/StrF"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 93
    .local v14, "stringFilterObj":Ljava/lang/Object;
    instance-of v0, v5, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v17, v0

    if-eqz v17, :cond_1

    .line 94
    instance-of v0, v13, Ljava/lang/String;

    move/from16 v17, v0

    if-eqz v17, :cond_1

    move-object/from16 v17, v13

    .line 95
    check-cast v17, Ljava/lang/String;

    const-string v18, "/"

    invoke-virtual/range {v17 .. v18}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_1

    .line 96
    instance-of v0, v14, Ljava/lang/String;

    move/from16 v17, v0

    if-eqz v17, :cond_1

    move-object/from16 v17, v14

    .line 97
    check-cast v17, Ljava/lang/String;

    const-string v18, "/"

    invoke-virtual/range {v17 .. v18}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_1

    .line 98
    if-ne v13, v14, :cond_1

    .line 99
    const-string v17, "/Identity"

    move-object/from16 v0, v17

    if-ne v13, v0, :cond_6

    .line 101
    const/16 v17, -0x1

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    .line 129
    .end local v5    # "cryptFiltersObj":Ljava/lang/Object;
    .end local v13    # "streamFilterObj":Ljava/lang/Object;
    :cond_1
    :goto_1
    check-cast p2, Lcom/cerience/reader/pdf/PDFDict;

    .end local p2    # "encryptDictA":Ljava/lang/Object;
    const-string v17, "/EncryptMetadata"

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 128
    .local v6, "encryptMetadataObj":Ljava/lang/Object;
    instance-of v0, v6, Ljava/lang/Boolean;

    move/from16 v17, v0

    .line 130
    if-eqz v17, :cond_2

    .line 131
    check-cast v6, Ljava/lang/Boolean;

    .end local v6    # "encryptMetadataObj":Ljava/lang/Object;
    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encryptMetadata:Z

    .line 134
    .end local v14    # "stringFilterObj":Ljava/lang/Object;
    :cond_2
    check-cast v11, Ljava/lang/Integer;

    .end local v11    # "permObj":Ljava/lang/Object;
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->permFlags:I

    .line 135
    check-cast v10, Lcom/cerience/reader/pdf/PDFString;

    .end local v10    # "ownerKeyObj":Ljava/lang/Object;
    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->ownerKey:Ljava/lang/String;

    .line 136
    check-cast v15, Lcom/cerience/reader/pdf/PDFString;

    .end local v15    # "userKeyObj":Ljava/lang/Object;
    invoke-virtual {v15}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->userKey:Ljava/lang/String;

    .line 137
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    move/from16 v17, v0

    const/16 v18, 0x1

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_a

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    move/from16 v17, v0

    const/16 v18, 0x2

    move/from16 v0, v17

    move/from16 v1, v18

    if-gt v0, v1, :cond_a

    .line 138
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    move/from16 v17, v0

    const/16 v18, 0x2

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_a

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    move/from16 v17, v0

    const/16 v18, 0x3

    move/from16 v0, v17

    move/from16 v1, v18

    if-gt v0, v1, :cond_a

    .line 139
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v17, v0

    if-eqz v17, :cond_9

    .line 140
    check-cast v7, Lcom/cerience/reader/pdf/PDFArray;

    .end local v7    # "fileIDObj":Ljava/lang/Object;
    const/16 v17, 0x0

    move/from16 v0, v17

    invoke-virtual {v7, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    .local v8, "fileIDObj1":Ljava/lang/Object;
    instance-of v0, v8, Lcom/cerience/reader/pdf/PDFString;

    move/from16 v17, v0

    .line 141
    if-eqz v17, :cond_8

    .line 142
    check-cast v8, Lcom/cerience/reader/pdf/PDFString;

    .end local v8    # "fileIDObj1":Ljava/lang/Object;
    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileID:Ljava/lang/String;

    .line 149
    :goto_2
    const/16 v17, 0x1

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->ok:Z

    .line 160
    :cond_3
    :goto_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKeyLength:I

    move/from16 v17, v0

    const/16 v18, 0x10

    move/from16 v0, v17

    move/from16 v1, v18

    if-le v0, v1, :cond_4

    .line 161
    const/16 v17, 0x10

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKeyLength:I

    .line 163
    :cond_4
    return-void

    .line 82
    .restart local v7    # "fileIDObj":Ljava/lang/Object;
    .restart local v9    # "lengthObj":Ljava/lang/Object;
    .restart local v10    # "ownerKeyObj":Ljava/lang/Object;
    .restart local v11    # "permObj":Ljava/lang/Object;
    .restart local v15    # "userKeyObj":Ljava/lang/Object;
    .restart local p2    # "encryptDictA":Ljava/lang/Object;
    :cond_5
    check-cast v9, Ljava/lang/Integer;

    .end local v9    # "lengthObj":Ljava/lang/Object;
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v17

    div-int/lit8 v17, v17, 0x8

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKeyLength:I

    goto/16 :goto_0

    .line 104
    .restart local v5    # "cryptFiltersObj":Ljava/lang/Object;
    .restart local v13    # "streamFilterObj":Ljava/lang/Object;
    .restart local v14    # "stringFilterObj":Ljava/lang/Object;
    :cond_6
    check-cast v5, Lcom/cerience/reader/pdf/PDFDict;

    .end local v5    # "cryptFiltersObj":Ljava/lang/Object;
    check-cast v13, Ljava/lang/String;

    .end local v13    # "streamFilterObj":Ljava/lang/Object;
    invoke-virtual {v5, v13}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 103
    .local v4, "cryptFilterObj":Ljava/lang/Object;
    instance-of v0, v4, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v17, v0

    .line 105
    if-eqz v17, :cond_1

    move-object/from16 v17, v4

    .line 106
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    const-string v18, "/CFM"

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 107
    .local v3, "cfmObj":Ljava/lang/Object;
    const-string v17, "/V2"

    move-object/from16 v0, v17

    if-ne v3, v0, :cond_7

    .line 108
    const/16 v17, 0x2

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    .line 109
    const/16 v17, 0x3

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    .line 110
    check-cast v4, Lcom/cerience/reader/pdf/PDFDict;

    .end local v4    # "cryptFilterObj":Ljava/lang/Object;
    const-string v17, "/Length"

    move-object/from16 v0, v17

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "cfLengthObj":Ljava/lang/Object;
    instance-of v0, v2, Ljava/lang/Integer;

    move/from16 v17, v0

    .line 111
    if-eqz v17, :cond_1

    .line 113
    check-cast v2, Ljava/lang/Integer;

    .end local v2    # "cfLengthObj":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKeyLength:I

    goto/16 :goto_1

    .line 115
    .restart local v4    # "cryptFilterObj":Ljava/lang/Object;
    :cond_7
    const-string v17, "/AESV2"

    move-object/from16 v0, v17

    if-ne v3, v0, :cond_1

    .line 116
    const/16 v17, 0x2

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    .line 117
    const/16 v17, 0x3

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    .line 118
    const/16 v17, 0x1

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encAlgorithm:I

    .line 119
    check-cast v4, Lcom/cerience/reader/pdf/PDFDict;

    .end local v4    # "cryptFilterObj":Ljava/lang/Object;
    const-string v17, "/Length"

    move-object/from16 v0, v17

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "cfLengthObj":Ljava/lang/Object;
    instance-of v0, v2, Ljava/lang/Integer;

    move/from16 v17, v0

    .line 120
    if-eqz v17, :cond_1

    .line 122
    check-cast v2, Ljava/lang/Integer;

    .end local v2    # "cfLengthObj":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v17

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKeyLength:I

    goto/16 :goto_1

    .line 144
    .end local v3    # "cfmObj":Ljava/lang/Object;
    .end local v7    # "fileIDObj":Ljava/lang/Object;
    .end local v10    # "ownerKeyObj":Ljava/lang/Object;
    .end local v11    # "permObj":Ljava/lang/Object;
    .end local v14    # "stringFilterObj":Ljava/lang/Object;
    .end local v15    # "userKeyObj":Ljava/lang/Object;
    .end local p2    # "encryptDictA":Ljava/lang/Object;
    .restart local v8    # "fileIDObj1":Ljava/lang/Object;
    :cond_8
    const-string v17, ""

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileID:Ljava/lang/String;

    goto/16 :goto_2

    .line 147
    .end local v8    # "fileIDObj1":Ljava/lang/Object;
    .restart local v7    # "fileIDObj":Ljava/lang/Object;
    :cond_9
    const-string v17, ""

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileID:Ljava/lang/String;

    goto/16 :goto_2

    .line 150
    :cond_a
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    move/from16 v17, v0

    const/16 v18, -0x1

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_b

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    move/from16 v17, v0

    const/16 v18, -0x1

    move/from16 v0, v17

    move/from16 v1, v18

    if-eq v0, v1, :cond_3

    .line 151
    :cond_b
    const/16 v17, -0x1

    .line 152
    new-instance v18, Ljava/lang/StringBuilder;

    const-string v19, "Unsupported version/revision ("

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 153
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, "/"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v18

    .line 154
    const-string v19, ") of Standard security handler"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    .line 152
    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 151
    invoke-static/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_3

    .line 157
    .restart local v9    # "lengthObj":Ljava/lang/Object;
    .restart local v10    # "ownerKeyObj":Ljava/lang/Object;
    .restart local v11    # "permObj":Ljava/lang/Object;
    .restart local v12    # "revisionObj":Ljava/lang/Object;
    .restart local v15    # "userKeyObj":Ljava/lang/Object;
    .restart local v16    # "versionObj":Ljava/lang/Object;
    .restart local p2    # "encryptDictA":Ljava/lang/Object;
    :cond_c
    const/16 v17, 0x1

    sput-boolean v17, Lcom/cerience/reader/pdf/PDFError;->nonStandardSecurityHandler:Z

    .line 158
    const/16 v17, -0x1

    const-string v18, "Weird encryption info"

    invoke-static/range {v17 .. v18}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_3
.end method


# virtual methods
.method authorize(Ljava/lang/Object;)Z
    .locals 14
    .param p1, "authData"    # Ljava/lang/Object;

    .prologue
    const/4 v12, 0x1

    const/4 v13, 0x0

    .line 184
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->ok:Z

    if-nez v0, :cond_1

    .line 199
    .end local p1    # "authData":Ljava/lang/Object;
    :cond_0
    :goto_0
    return v13

    .line 187
    .restart local p1    # "authData":Ljava/lang/Object;
    :cond_1
    if-eqz p1, :cond_2

    move-object v0, p1

    .line 188
    check-cast v0, Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;

    iget-object v7, v0, Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;->ownerPassword:Ljava/lang/String;

    .line 189
    .local v7, "ownerPassword":Ljava/lang/String;
    check-cast p1, Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;

    .end local p1    # "authData":Ljava/lang/Object;
    iget-object v8, p1, Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;->userPassword:Ljava/lang/String;

    .line 194
    .local v8, "userPassword":Ljava/lang/String;
    :goto_1
    iget v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    iget v1, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    iget v2, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKeyLength:I

    .line 195
    iget-object v3, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->ownerKey:Ljava/lang/String;

    iget-object v4, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->userKey:Ljava/lang/String;

    iget v5, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->permFlags:I

    iget-object v6, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileID:Ljava/lang/String;

    .line 196
    iget-object v9, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKey:[B

    .line 197
    iget-boolean v10, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encryptMetadata:Z

    .line 194
    invoke-static/range {v0 .. v10}, Lcom/cerience/reader/pdf/Decrypt;->makeFileKey(IIILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZ)I

    move-result v11

    .line 198
    .local v11, "result":I
    if-ne v11, v12, :cond_3

    move v0, v12

    :goto_2
    iput-boolean v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->ownerPasswordOk:Z

    .line 199
    const/4 v0, 0x3

    if-eq v11, v0, :cond_0

    move v13, v12

    goto :goto_0

    .line 191
    .end local v7    # "ownerPassword":Ljava/lang/String;
    .end local v8    # "userPassword":Ljava/lang/String;
    .end local v11    # "result":I
    .restart local p1    # "authData":Ljava/lang/Object;
    :cond_2
    const/4 v7, 0x0

    .line 192
    .restart local v7    # "ownerPassword":Ljava/lang/String;
    const/4 v8, 0x0

    .restart local v8    # "userPassword":Ljava/lang/String;
    goto :goto_1

    .end local p1    # "authData":Ljava/lang/Object;
    .restart local v11    # "result":I
    :cond_3
    move v0, v13

    .line 198
    goto :goto_2
.end method

.method freeAuthData(Ljava/lang/Object;)V
    .locals 0
    .param p1, "authData"    # Ljava/lang/Object;

    .prologue
    .line 178
    return-void
.end method

.method getAuthData()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 174
    const/4 v0, 0x0

    return-object v0
.end method

.method getEncAlgorithm()I
    .locals 1

    .prologue
    .line 223
    iget v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encAlgorithm:I

    return v0
.end method

.method getEncVersion()I
    .locals 1

    .prologue
    .line 219
    iget v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    return v0
.end method

.method getFileKey()[B
    .locals 1

    .prologue
    .line 211
    iget-object v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKey:[B

    return-object v0
.end method

.method getFileKeyLength()I
    .locals 1

    .prologue
    .line 215
    iget v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->fileKeyLength:I

    return v0
.end method

.method getOwnerPasswordOk()Z
    .locals 1

    .prologue
    .line 207
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->ownerPasswordOk:Z

    return v0
.end method

.method getPermissionFlags()I
    .locals 1

    .prologue
    .line 203
    iget v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->permFlags:I

    return v0
.end method

.method isUnencrypted()Z
    .locals 2

    .prologue
    const/4 v1, -0x1

    .line 166
    iget v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encVersion:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler;->encRevision:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method makeAuthData(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .param p1, "ownerPassword"    # Ljava/lang/String;
    .param p2, "userPassword"    # Ljava/lang/String;

    .prologue
    .line 170
    new-instance v0, Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;

    invoke-direct {v0, p1, p2}, Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
