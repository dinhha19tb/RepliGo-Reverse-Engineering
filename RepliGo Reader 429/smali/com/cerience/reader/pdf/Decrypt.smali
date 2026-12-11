.class Lcom/cerience/reader/pdf/Decrypt;
.super Ljava/lang/Object;
.source "Decrypt.java"


# static fields
.field public static final correctOwnerPassword:I = 0x1

.field public static final correctUserPassword:I = 0x2

.field public static final incorrectPassword:I = 0x3

.field private static final passwordPad:[B


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/16 v7, 0x2e

    const/16 v6, 0xc

    const/16 v5, 0x8

    const/4 v4, 0x1

    const/16 v3, 0x4e

    .line 24
    const/16 v0, 0x20

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 25
    const/16 v2, 0x28

    aput-byte v2, v0, v1

    const/16 v1, -0x41

    aput-byte v1, v0, v4

    const/4 v1, 0x2

    aput-byte v3, v0, v1

    const/4 v1, 0x3

    const/16 v2, 0x5e

    aput-byte v2, v0, v1

    const/4 v1, 0x4

    .line 26
    aput-byte v3, v0, v1

    const/4 v1, 0x5

    const/16 v2, 0x75

    aput-byte v2, v0, v1

    const/4 v1, 0x6

    const/16 v2, -0x76

    aput-byte v2, v0, v1

    const/4 v1, 0x7

    const/16 v2, 0x41

    aput-byte v2, v0, v1

    .line 27
    const/16 v1, 0x64

    aput-byte v1, v0, v5

    const/16 v1, 0xa

    aput-byte v3, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0x56

    aput-byte v2, v0, v1

    .line 28
    const/4 v1, -0x1

    aput-byte v1, v0, v6

    const/16 v1, 0xd

    const/4 v2, -0x6

    aput-byte v2, v0, v1

    const/16 v1, 0xe

    aput-byte v4, v0, v1

    const/16 v1, 0xf

    aput-byte v5, v0, v1

    const/16 v1, 0x10

    .line 29
    aput-byte v7, v0, v1

    const/16 v1, 0x11

    aput-byte v7, v0, v1

    const/16 v1, 0x13

    const/16 v2, -0x4a

    aput-byte v2, v0, v1

    const/16 v1, 0x14

    .line 30
    const/16 v2, -0x30

    aput-byte v2, v0, v1

    const/16 v1, 0x15

    const/16 v2, 0x68

    aput-byte v2, v0, v1

    const/16 v1, 0x16

    const/16 v2, 0x3e

    aput-byte v2, v0, v1

    const/16 v1, 0x17

    const/16 v2, -0x80

    aput-byte v2, v0, v1

    const/16 v1, 0x18

    .line 31
    const/16 v2, 0x2f

    aput-byte v2, v0, v1

    const/16 v1, 0x19

    aput-byte v6, v0, v1

    const/16 v1, 0x1a

    const/16 v2, -0x57

    aput-byte v2, v0, v1

    const/16 v1, 0x1b

    const/4 v2, -0x2

    aput-byte v2, v0, v1

    const/16 v1, 0x1c

    .line 32
    const/16 v2, 0x64

    aput-byte v2, v0, v1

    const/16 v1, 0x1d

    const/16 v2, 0x53

    aput-byte v2, v0, v1

    const/16 v1, 0x1e

    const/16 v2, 0x69

    aput-byte v2, v0, v1

    const/16 v1, 0x1f

    const/16 v2, 0x7a

    aput-byte v2, v0, v1

    .line 24
    sput-object v0, Lcom/cerience/reader/pdf/Decrypt;->passwordPad:[B

    .line 33
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static makeFileKey(IIILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZ)I
    .locals 28
    .param p0, "encVersion"    # I
    .param p1, "encRevision"    # I
    .param p2, "keyLength"    # I
    .param p3, "ownerKey"    # Ljava/lang/String;
    .param p4, "userKey"    # Ljava/lang/String;
    .param p5, "permissions"    # I
    .param p6, "fileID"    # Ljava/lang/String;
    .param p7, "ownerPassword"    # Ljava/lang/String;
    .param p8, "userPassword"    # Ljava/lang/String;
    .param p9, "fileKey"    # [B
    .param p10, "encryptMetadata"    # Z

    .prologue
    .line 49
    const/16 v3, 0x20

    new-array v0, v3, [B

    move-object/from16 v25, v0

    .line 53
    .local v25, "test":[B
    const/16 v3, 0x10

    new-array v0, v3, [B

    move-object/from16 v27, v0

    .line 57
    .local v27, "tmpKey":[B
    if-eqz p7, :cond_c

    .line 58
    invoke-virtual/range {p7 .. p7}, Ljava/lang/String;->length()I

    move-result v24

    .line 59
    .local v24, "len":I
    const/16 v3, 0x20

    move/from16 v0, v24

    if-ge v0, v3, :cond_5

    .line 60
    const/16 v22, 0x0

    .local v22, "i":I
    :goto_0
    move/from16 v0, v22

    move/from16 v1, v24

    if-lt v0, v1, :cond_3

    .line 63
    move/from16 v22, v24

    :goto_1
    const/16 v3, 0x20

    move/from16 v0, v22

    if-lt v0, v3, :cond_4

    .line 71
    :cond_0
    const/16 v3, 0x20

    move-object/from16 v0, v25

    move-object/from16 v1, v25

    invoke-static {v0, v3, v1}, Lcom/cerience/reader/pdf/DecryptStream;->md5([BI[B)V

    .line 72
    const/4 v3, 0x3

    move/from16 v0, p1

    if-ne v0, v3, :cond_1

    .line 73
    const/16 v22, 0x0

    :goto_2
    const/16 v3, 0x32

    move/from16 v0, v22

    if-lt v0, v3, :cond_6

    .line 77
    :cond_1
    new-instance v21, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-direct/range {v21 .. v21}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;-><init>()V

    .line 78
    .local v21, "fState":Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
    new-instance v26, Ljava/lang/StringBuffer;

    const/16 v3, 0x20

    move-object/from16 v0, v26

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 79
    .local v26, "test2":Ljava/lang/StringBuffer;
    const/4 v3, 0x2

    move/from16 v0, p1

    if-ne v0, v3, :cond_8

    .line 80
    move-object/from16 v0, v25

    move/from16 v1, p2

    move-object/from16 v2, v21

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/pdf/DecryptStream;->rc4InitKey([BILcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)V

    .line 81
    const/16 v22, 0x0

    :goto_3
    const/16 v3, 0x20

    move/from16 v0, v22

    if-lt v0, v3, :cond_7

    .line 100
    :cond_2
    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v10

    .local v10, "userPassword2":Ljava/lang/String;
    move/from16 v3, p0

    move/from16 v4, p1

    move/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v11, p9

    move/from16 v12, p10

    .line 101
    invoke-static/range {v3 .. v12}, Lcom/cerience/reader/pdf/Decrypt;->makeFileKey2(IIILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BZ)Z

    move-result v3

    .line 103
    if-eqz v3, :cond_c

    .line 104
    const/4 v3, 0x1

    .line 115
    .end local v10    # "userPassword2":Ljava/lang/String;
    .end local v21    # "fState":Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
    .end local v22    # "i":I
    .end local v24    # "len":I
    .end local v26    # "test2":Ljava/lang/StringBuffer;
    :goto_4
    return v3

    .line 61
    .restart local v22    # "i":I
    .restart local v24    # "len":I
    :cond_3
    move-object/from16 v0, p7

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v25, v22

    .line 60
    add-int/lit8 v22, v22, 0x1

    goto :goto_0

    .line 64
    :cond_4
    sget-object v3, Lcom/cerience/reader/pdf/Decrypt;->passwordPad:[B

    sub-int v4, v22, v24

    aget-byte v3, v3, v4

    aput-byte v3, v25, v22

    .line 63
    add-int/lit8 v22, v22, 0x1

    goto :goto_1

    .line 67
    .end local v22    # "i":I
    :cond_5
    const/16 v22, 0x0

    .restart local v22    # "i":I
    :goto_5
    const/16 v3, 0x20

    move/from16 v0, v22

    if-ge v0, v3, :cond_0

    .line 68
    move-object/from16 v0, p7

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v25, v22

    .line 67
    add-int/lit8 v22, v22, 0x1

    goto :goto_5

    .line 74
    :cond_6
    const/16 v3, 0x10

    move-object/from16 v0, v25

    move-object/from16 v1, v25

    invoke-static {v0, v3, v1}, Lcom/cerience/reader/pdf/DecryptStream;->md5([BI[B)V

    .line 73
    add-int/lit8 v22, v22, 0x1

    goto/16 :goto_2

    .line 83
    .restart local v21    # "fState":Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
    .restart local v26    # "test2":Ljava/lang/StringBuffer;
    :cond_7
    move-object/from16 v0, p3

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    .line 82
    move-object/from16 v0, v21

    invoke-static {v0, v3}, Lcom/cerience/reader/pdf/DecryptStream;->rc4DecryptByte(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;B)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    move-object/from16 v0, v26

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 81
    add-int/lit8 v22, v22, 0x1

    goto :goto_3

    .line 86
    :cond_8
    const/16 v22, 0x0

    :goto_6
    const/16 v3, 0x20

    move/from16 v0, v22

    if-lt v0, v3, :cond_9

    .line 89
    const/16 v22, 0x13

    :goto_7
    if-ltz v22, :cond_2

    .line 90
    const/16 v23, 0x0

    .local v23, "j":I
    :goto_8
    move/from16 v0, v23

    move/from16 v1, p2

    if-lt v0, v1, :cond_a

    .line 93
    move-object/from16 v0, v27

    move/from16 v1, p2

    move-object/from16 v2, v21

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/pdf/DecryptStream;->rc4InitKey([BILcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)V

    .line 94
    const/16 v23, 0x0

    :goto_9
    const/16 v3, 0x20

    move/from16 v0, v23

    if-lt v0, v3, :cond_b

    .line 89
    add-int/lit8 v22, v22, -0x1

    goto :goto_7

    .line 87
    .end local v23    # "j":I
    :cond_9
    move-object/from16 v0, p3

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move-object/from16 v0, v26

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 86
    add-int/lit8 v22, v22, 0x1

    goto :goto_6

    .line 91
    .restart local v23    # "j":I
    :cond_a
    aget-byte v3, v25, v23

    xor-int v3, v3, v22

    int-to-byte v3, v3

    aput-byte v3, v27, v23

    .line 90
    add-int/lit8 v23, v23, 0x1

    goto :goto_8

    .line 96
    :cond_b
    move-object/from16 v0, v26

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    .line 95
    move-object/from16 v0, v21

    invoke-static {v0, v3}, Lcom/cerience/reader/pdf/DecryptStream;->rc4DecryptByte(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;B)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    move-object/from16 v0, v26

    move/from16 v1, v23

    invoke-virtual {v0, v1, v3}, Ljava/lang/StringBuffer;->setCharAt(IC)V

    .line 94
    add-int/lit8 v23, v23, 0x1

    goto :goto_9

    .end local v21    # "fState":Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
    .end local v22    # "i":I
    .end local v23    # "j":I
    .end local v24    # "len":I
    .end local v26    # "test2":Ljava/lang/StringBuffer;
    :cond_c
    move/from16 v11, p0

    move/from16 v12, p1

    move/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    move/from16 v16, p5

    move-object/from16 v17, p6

    move-object/from16 v18, p8

    move-object/from16 v19, p9

    move/from16 v20, p10

    .line 109
    invoke-static/range {v11 .. v20}, Lcom/cerience/reader/pdf/Decrypt;->makeFileKey2(IIILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BZ)Z

    move-result v3

    .line 111
    if-eqz v3, :cond_d

    .line 112
    const/4 v3, 0x2

    goto/16 :goto_4

    .line 115
    :cond_d
    const/4 v3, 0x3

    goto/16 :goto_4
.end method

.method static makeFileKey2(IIILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BZ)Z
    .locals 12
    .param p0, "encVersion"    # I
    .param p1, "encRevision"    # I
    .param p2, "keyLength"    # I
    .param p3, "ownerKey"    # Ljava/lang/String;
    .param p4, "userKey"    # Ljava/lang/String;
    .param p5, "permissions"    # I
    .param p6, "fileID"    # Ljava/lang/String;
    .param p7, "userPassword"    # Ljava/lang/String;
    .param p8, "fileKey"    # [B
    .param p9, "encryptMetadata"    # Z

    .prologue
    .line 124
    const/16 v10, 0x20

    new-array v8, v10, [B

    .line 125
    .local v8, "test":[B
    const/16 v10, 0x10

    new-array v9, v10, [B

    .line 130
    .local v9, "tmpKey":[B
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v10, v10, 0x48

    new-array v2, v10, [B

    .line 131
    .local v2, "buf":[B
    if-eqz p7, :cond_7

    .line 132
    invoke-virtual/range {p7 .. p7}, Ljava/lang/String;->length()I

    move-result v6

    .line 133
    .local v6, "len":I
    const/16 v10, 0x20

    if-ge v6, v10, :cond_6

    .line 134
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-lt v4, v6, :cond_4

    .line 137
    move v4, v6

    :goto_1
    const/16 v10, 0x20

    if-lt v4, v10, :cond_5

    .line 150
    .end local v6    # "len":I
    :cond_0
    const/4 v4, 0x0

    :goto_2
    const/16 v10, 0x20

    if-lt v4, v10, :cond_8

    .line 153
    const/16 v10, 0x40

    move/from16 v0, p5

    and-int/lit16 v11, v0, 0xff

    int-to-byte v11, v11

    aput-byte v11, v2, v10

    .line 154
    const/16 v10, 0x41

    shr-int/lit8 v11, p5, 0x8

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    aput-byte v11, v2, v10

    .line 155
    const/16 v10, 0x42

    shr-int/lit8 v11, p5, 0x10

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    aput-byte v11, v2, v10

    .line 156
    const/16 v10, 0x43

    shr-int/lit8 v11, p5, 0x18

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    aput-byte v11, v2, v10

    .line 157
    const/4 v4, 0x0

    :goto_3
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v10

    if-lt v4, v10, :cond_9

    .line 160
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v6, v10, 0x44

    .line 161
    .restart local v6    # "len":I
    if-nez p9, :cond_1

    .line 162
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "len":I
    .local v7, "len":I
    const/4 v10, -0x1

    aput-byte v10, v2, v6

    .line 163
    add-int/lit8 v6, v7, 0x1

    .end local v7    # "len":I
    .restart local v6    # "len":I
    const/4 v10, -0x1

    aput-byte v10, v2, v7

    .line 164
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "len":I
    .restart local v7    # "len":I
    const/4 v10, -0x1

    aput-byte v10, v2, v6

    .line 165
    add-int/lit8 v6, v7, 0x1

    .end local v7    # "len":I
    .restart local v6    # "len":I
    const/4 v10, -0x1

    aput-byte v10, v2, v7

    .line 167
    :cond_1
    move-object/from16 v0, p8

    invoke-static {v2, v6, v0}, Lcom/cerience/reader/pdf/DecryptStream;->md5([BI[B)V

    .line 168
    const/4 v10, 0x3

    if-ne p1, v10, :cond_2

    .line 169
    const/4 v4, 0x0

    :goto_4
    const/16 v10, 0x32

    if-lt v4, v10, :cond_a

    .line 175
    :cond_2
    new-instance v3, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;-><init>()V

    .line 176
    .local v3, "fState":Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
    const/4 v10, 0x2

    if-ne p1, v10, :cond_e

    .line 177
    move-object/from16 v0, p8

    invoke-static {v0, p2, v3}, Lcom/cerience/reader/pdf/DecryptStream;->rc4InitKey([BILcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)V

    .line 178
    const/4 v4, 0x0

    :goto_5
    const/16 v10, 0x20

    if-lt v4, v10, :cond_b

    .line 182
    const/4 v4, 0x0

    :goto_6
    const/16 v10, 0x20

    if-lt v4, v10, :cond_c

    .line 215
    :cond_3
    const/4 v10, 0x1

    :goto_7
    return v10

    .line 135
    .end local v3    # "fState":Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
    :cond_4
    move-object/from16 v0, p7

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v10

    int-to-byte v10, v10

    aput-byte v10, v2, v4

    .line 134
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 138
    :cond_5
    sget-object v10, Lcom/cerience/reader/pdf/Decrypt;->passwordPad:[B

    sub-int v11, v4, v6

    aget-byte v10, v10, v11

    aput-byte v10, v2, v4

    .line 137
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 141
    .end local v4    # "i":I
    :cond_6
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_8
    const/16 v10, 0x20

    if-ge v4, v10, :cond_0

    .line 142
    move-object/from16 v0, p7

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v10

    int-to-byte v10, v10

    aput-byte v10, v2, v4

    .line 141
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 146
    .end local v4    # "i":I
    .end local v6    # "len":I
    :cond_7
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_9
    const/16 v10, 0x20

    if-ge v4, v10, :cond_0

    .line 147
    sget-object v10, Lcom/cerience/reader/pdf/Decrypt;->passwordPad:[B

    aget-byte v10, v10, v4

    aput-byte v10, v2, v4

    .line 146
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 151
    :cond_8
    add-int/lit8 v10, v4, 0x20

    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v11

    int-to-byte v11, v11

    aput-byte v11, v2, v10

    .line 150
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    .line 158
    :cond_9
    add-int/lit8 v10, v4, 0x44

    move-object/from16 v0, p6

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v11

    int-to-byte v11, v11

    aput-byte v11, v2, v10

    .line 157
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3

    .line 170
    .restart local v6    # "len":I
    :cond_a
    move-object/from16 v0, p8

    move-object/from16 v1, p8

    invoke-static {v0, p2, v1}, Lcom/cerience/reader/pdf/DecryptStream;->md5([BI[B)V

    .line 169
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 180
    .restart local v3    # "fState":Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
    :cond_b
    move-object/from16 v0, p4

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v10

    int-to-byte v10, v10

    .line 179
    invoke-static {v3, v10}, Lcom/cerience/reader/pdf/DecryptStream;->rc4DecryptByte(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;B)B

    move-result v10

    aput-byte v10, v8, v4

    .line 178
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 183
    :cond_c
    aget-byte v10, v8, v4

    sget-object v11, Lcom/cerience/reader/pdf/Decrypt;->passwordPad:[B

    aget-byte v11, v11, v4

    if-eq v10, v11, :cond_d

    .line 184
    const/4 v10, 0x0

    goto :goto_7

    .line 182
    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 187
    :cond_e
    const/4 v10, 0x3

    if-ne p1, v10, :cond_16

    .line 188
    const/4 v4, 0x0

    :goto_a
    const/16 v10, 0x20

    if-lt v4, v10, :cond_f

    .line 191
    const/16 v4, 0x13

    :goto_b
    if-gez v4, :cond_10

    .line 200
    const/4 v4, 0x0

    :goto_c
    const/16 v10, 0x20

    if-lt v4, v10, :cond_13

    .line 203
    const/4 v4, 0x0

    :goto_d
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v10

    if-lt v4, v10, :cond_14

    .line 206
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v10, v10, 0x20

    invoke-static {v2, v10, v2}, Lcom/cerience/reader/pdf/DecryptStream;->md5([BI[B)V

    .line 207
    const/4 v4, 0x0

    :goto_e
    const/16 v10, 0x10

    if-ge v4, v10, :cond_3

    .line 208
    aget-byte v10, v8, v4

    aget-byte v11, v2, v4

    if-eq v10, v11, :cond_15

    .line 209
    const/4 v10, 0x0

    goto/16 :goto_7

    .line 189
    :cond_f
    move-object/from16 v0, p4

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v10

    int-to-byte v10, v10

    aput-byte v10, v8, v4

    .line 188
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 192
    :cond_10
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_f
    if-lt v5, p2, :cond_11

    .line 195
    invoke-static {v9, p2, v3}, Lcom/cerience/reader/pdf/DecryptStream;->rc4InitKey([BILcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)V

    .line 196
    const/4 v5, 0x0

    :goto_10
    const/16 v10, 0x20

    if-lt v5, v10, :cond_12

    .line 191
    add-int/lit8 v4, v4, -0x1

    goto :goto_b

    .line 193
    :cond_11
    aget-byte v10, p8, v5

    xor-int/2addr v10, v4

    int-to-byte v10, v10

    aput-byte v10, v9, v5

    .line 192
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 197
    :cond_12
    aget-byte v10, v8, v5

    invoke-static {v3, v10}, Lcom/cerience/reader/pdf/DecryptStream;->rc4DecryptByte(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;B)B

    move-result v10

    aput-byte v10, v8, v5

    .line 196
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    .line 201
    .end local v5    # "j":I
    :cond_13
    sget-object v10, Lcom/cerience/reader/pdf/Decrypt;->passwordPad:[B

    aget-byte v10, v10, v4

    aput-byte v10, v2, v4

    .line 200
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 204
    :cond_14
    add-int/lit8 v10, v4, 0x20

    move-object/from16 v0, p6

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v11

    int-to-byte v11, v11

    aput-byte v11, v2, v10

    .line 203
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 207
    :cond_15
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 213
    :cond_16
    const/4 v10, 0x0

    goto/16 :goto_7
.end method
