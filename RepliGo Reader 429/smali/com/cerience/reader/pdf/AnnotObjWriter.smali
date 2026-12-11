.class public Lcom/cerience/reader/pdf/AnnotObjWriter;
.super Ljava/lang/Object;
.source "AnnotObjWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/AnnotObjWriter$AllocRefCallback;,
        Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;,
        Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;,
        Lcom/cerience/reader/pdf/AnnotObjWriter$XRefComparator;,
        Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    }
.end annotation


# static fields
.field private static BOM_BE:[B = null

.field private static final MAX_XREF_STREAM_SIZE:I = 0x2710


# instance fields
.field private annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

.field private appVersion:Ljava/lang/String;

.field private doc:Lcom/cerience/reader/pdf/PDFDoc;

.field private dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

.field private pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field private xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

.field private xrefStart:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 38
    const/4 v0, 0x2

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->BOM_BE:[B

    .line 39
    return-void

    .line 38
    nop

    :array_0
    .array-data 1
        -0x2t
        -0x1t
    .end array-data
.end method

.method public constructor <init>(Lcom/cerience/reader/pdf/CpdfRender;Ljava/lang/String;)V
    .locals 1
    .param p1, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;
    .param p2, "appVersion"    # Ljava/lang/String;

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 55
    iput-object p2, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->appVersion:Ljava/lang/String;

    .line 56
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    .line 57
    iget-object v0, p1, Lcom/cerience/reader/pdf/CpdfRender;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    iput-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 58
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/pdf/AnnotObjWriter;)Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    return-object v0
.end method

.method private calcEntrySizes(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)[I
    .locals 13
    .param p1, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    .prologue
    const/16 v12, 0x80

    const/4 v8, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v11, 0x0

    .line 829
    new-array v1, v6, [I

    .line 832
    .local v1, "entrySizes":[I
    iget-object v9, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v9

    long-to-int v9, v9

    iget-object v10, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v10

    add-int/2addr v9, v10

    add-int/lit16 v4, v9, 0x2710

    .line 833
    .local v4, "maxSize":I
    if-ge v4, v12, :cond_1

    .line 834
    aput v7, v1, v11

    .line 843
    :goto_0
    invoke-virtual {p1, v11}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 844
    .local v0, "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    const/4 v3, 0x0

    .line 845
    .local v3, "maxGen":I
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->size()I

    move-result v5

    .line 846
    .local v5, "numEntries":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-lt v2, v5, :cond_4

    .line 852
    if-ge v3, v12, :cond_6

    move v6, v7

    :cond_0
    :goto_2
    aput v6, v1, v7

    .line 853
    return-object v1

    .line 835
    .end local v0    # "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    .end local v2    # "i":I
    .end local v3    # "maxGen":I
    .end local v5    # "numEntries":I
    :cond_1
    const v9, 0x8000

    if-ge v4, v9, :cond_2

    .line 836
    aput v6, v1, v11

    goto :goto_0

    .line 837
    :cond_2
    const/high16 v9, 0x800000

    if-ge v4, v9, :cond_3

    .line 838
    aput v8, v1, v11

    goto :goto_0

    .line 840
    :cond_3
    const/4 v9, 0x4

    aput v9, v1, v11

    goto :goto_0

    .line 847
    .restart local v0    # "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    .restart local v2    # "i":I
    .restart local v3    # "maxGen":I
    .restart local v5    # "numEntries":I
    :cond_4
    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    check-cast v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 848
    .restart local v0    # "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    iget v9, v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->gen:I

    if-ge v3, v9, :cond_5

    .line 849
    iget v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->gen:I

    .line 846
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 852
    :cond_6
    const/16 v9, 0x7fff

    if-lt v3, v9, :cond_0

    move v6, v8

    goto :goto_2
.end method

.method private deflateStream([B)[B
    .locals 5
    .param p1, "stream"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 931
    new-instance v3, Ljava/util/zip/Deflater;

    invoke-direct {v3}, Ljava/util/zip/Deflater;-><init>()V

    .line 932
    .local v3, "deflater":Ljava/util/zip/Deflater;
    invoke-virtual {v3, p1}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 933
    invoke-virtual {v3}, Ljava/util/zip/Deflater;->finish()V

    .line 935
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v4, p1

    invoke-direct {v0, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 936
    .local v0, "bos":Ljava/io/ByteArrayOutputStream;
    const/16 v4, 0x400

    new-array v1, v4, [B

    .line 937
    .local v1, "buffer":[B
    :goto_0
    invoke-virtual {v3}, Ljava/util/zip/Deflater;->finished()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 943
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 945
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    return-object v4

    .line 938
    :cond_0
    invoke-virtual {v3, v1}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v2

    .line 939
    .local v2, "bytesCompressed":I
    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0
.end method

.method private getInfoField(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "field"    # Ljava/lang/String;

    .prologue
    .line 949
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/CpdfRender;->getInfoString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 950
    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_0

    .end local v0    # "s":Ljava/lang/String;
    :goto_0
    return-object v0

    .restart local v0    # "s":Ljava/lang/String;
    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method private hexStrToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "hexStr"    # Ljava/lang/String;

    .prologue
    const/16 v7, 0xa

    .line 986
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    .line 987
    .local v5, "sb":Ljava/lang/StringBuffer;
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    .line 989
    .local v4, "length":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v4, :cond_0

    .line 1002
    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 990
    :cond_0
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 991
    .local v1, "c":C
    shr-int/lit8 v6, v1, 0x4

    int-to-byte v0, v6

    .line 992
    .local v0, "b":B
    if-ge v0, v7, :cond_1

    .line 993
    add-int/lit8 v6, v0, 0x30

    int-to-char v2, v6

    .line 995
    .local v2, "cOut":C
    :goto_1
    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 996
    and-int/lit8 v6, v1, 0xf

    int-to-byte v0, v6

    .line 997
    if-ge v0, v7, :cond_2

    .line 998
    add-int/lit8 v6, v0, 0x30

    int-to-char v2, v6

    .line 1000
    :goto_2
    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 989
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 994
    .end local v2    # "cOut":C
    :cond_1
    add-int/lit8 v6, v0, -0xa

    add-int/lit8 v6, v6, 0x41

    int-to-char v2, v6

    .restart local v2    # "cOut":C
    goto :goto_1

    .line 999
    :cond_2
    add-int/lit8 v6, v0, -0xa

    add-int/lit8 v6, v6, 0x41

    int-to-char v2, v6

    goto :goto_2
.end method

.method private makeFileIdentifier(Ljava/lang/String;I)Ljava/lang/String;
    .locals 8
    .param p1, "pathName"    # Ljava/lang/String;
    .param p2, "fileSize"    # I

    .prologue
    .line 625
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    .line 627
    .local v4, "sb":Ljava/lang/StringBuffer;
    const-string v6, "RepliGo Reader"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 628
    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 629
    invoke-virtual {v4, p2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 630
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    .line 631
    const-string v6, "Producer"

    invoke-direct {p0, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;->getInfoField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 632
    const-string v6, "Keywords"

    invoke-direct {p0, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;->getInfoField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 633
    const-string v6, "Subject"

    invoke-direct {p0, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;->getInfoField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 634
    const-string v6, "Author"

    invoke-direct {p0, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;->getInfoField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 635
    const-string v6, "Title"

    invoke-direct {p0, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;->getInfoField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 636
    const-string v6, "Creator"

    invoke-direct {p0, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;->getInfoField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 637
    const-string v6, "CreationDate"

    invoke-direct {p0, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;->getInfoField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 641
    :try_start_0
    const-string v6, "MD5"

    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    .line 642
    .local v3, "md5":Ljava/security/MessageDigest;
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/security/MessageDigest;->update([B)V

    .line 643
    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 648
    .end local v3    # "md5":Ljava/security/MessageDigest;
    .local v0, "digest":[B
    :goto_0
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 649
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    array-length v6, v0

    if-lt v2, v6, :cond_0

    .line 655
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 644
    .end local v0    # "digest":[B
    .end local v2    # "i":I
    :catch_0
    move-exception v1

    .line 646
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .restart local v0    # "digest":[B
    goto :goto_0

    .line 650
    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v2    # "i":I
    :cond_0
    aget-byte v6, v0, v2

    and-int/lit16 v6, v6, 0xff

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    .line 651
    .local v5, "temp":Ljava/lang/String;
    aget-byte v6, v0, v2

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x10

    if-ge v6, v7, :cond_1

    .line 652
    const/16 v6, 0x30

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 653
    :cond_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 649
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method private makeXRefSectionRanges(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)[I
    .locals 10
    .param p1, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    .prologue
    .line 805
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->size()I

    move-result v6

    .line 806
    .local v6, "numEntries":I
    add-int/lit8 v8, v6, 0x1

    new-array v3, v8, [I

    .line 808
    .local v3, "list":[I
    const/4 v8, 0x0

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 809
    .local v0, "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    const/4 v1, 0x0

    .line 810
    .local v1, "firstIndex":I
    iget v7, v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    .line 811
    .local v7, "prevNum":I
    const/4 v4, 0x0

    .line 812
    .local v4, "listIndex":I
    const/4 v2, 0x0

    .local v2, "i":I
    move v5, v4

    .end local v4    # "listIndex":I
    .local v5, "listIndex":I
    :goto_0
    if-lt v2, v6, :cond_0

    .line 821
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "listIndex":I
    .restart local v4    # "listIndex":I
    aput v1, v3, v5

    .line 824
    aput v6, v3, v4

    .line 825
    return-object v3

    .line 813
    .end local v4    # "listIndex":I
    .restart local v5    # "listIndex":I
    :cond_0
    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    check-cast v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 815
    .restart local v0    # "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    add-int/lit8 v8, v7, 0x1

    iget v9, v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    if-ge v8, v9, :cond_1

    .line 816
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "listIndex":I
    .restart local v4    # "listIndex":I
    aput v1, v3, v5

    .line 817
    move v1, v2

    .line 819
    :goto_1
    iget v7, v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    .line 812
    add-int/lit8 v2, v2, 0x1

    move v5, v4

    .end local v4    # "listIndex":I
    .restart local v5    # "listIndex":I
    goto :goto_0

    :cond_1
    move v4, v5

    .end local v5    # "listIndex":I
    .restart local v4    # "listIndex":I
    goto :goto_1
.end method

.method private requiresArrayUpdate(Lcom/cerience/reader/pdf/Page;Ljava/util/Vector;I)Z
    .locals 10
    .param p1, "page"    # Lcom/cerience/reader/pdf/Page;
    .param p2, "annots"    # Ljava/util/Vector;
    .param p3, "numOnPage"    # I

    .prologue
    const/4 v7, 0x1

    .line 425
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getAnnotsNF()Ljava/lang/Object;

    move-result-object v8

    instance-of v8, v8, Lcom/cerience/reader/pdf/PDFRef;

    if-nez v8, :cond_1

    .line 447
    :cond_0
    :goto_0
    return v7

    .line 429
    :cond_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getAnnotsList()Lcom/cerience/reader/pdf/Annots;

    move-result-object v2

    .line 430
    .local v2, "fileAnnots":Lcom/cerience/reader/pdf/Annots;
    if-eqz v2, :cond_0

    .line 434
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Annots;->getNumAnnots()I

    move-result v8

    if-ne p3, v8, :cond_0

    .line 438
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v6

    .line 439
    .local v6, "size":I
    const/4 v3, 0x0

    .local v3, "i":I
    const/4 v4, 0x0

    .local v4, "j":I
    move v5, v4

    .end local v4    # "j":I
    .local v5, "j":I
    :goto_1
    if-lt v3, v6, :cond_2

    .line 447
    const/4 v7, 0x0

    goto :goto_0

    .line 440
    :cond_2
    invoke-virtual {p2, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 441
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDeleted()Z

    move-result v8

    if-nez v8, :cond_3

    .line 442
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "j":I
    .restart local v4    # "j":I
    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/Annots;->getAnnot(I)Lcom/cerience/reader/pdf/Annot;

    move-result-object v1

    .line 443
    .local v1, "fileAnnot":Lcom/cerience/reader/pdf/Annot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v8

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/Annot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/PDFRef;->equals(Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 439
    .end local v1    # "fileAnnot":Lcom/cerience/reader/pdf/Annot;
    :goto_2
    add-int/lit8 v3, v3, 0x1

    move v5, v4

    .end local v4    # "j":I
    .restart local v5    # "j":I
    goto :goto_1

    :cond_3
    move v4, v5

    .end local v5    # "j":I
    .restart local v4    # "j":I
    goto :goto_2
.end method

.method private writeAnnot(Lcom/cerience/reader/cpdf/PdfAnnot;Ljava/util/Vector;Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V
    .locals 22
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;
    .param p2, "annotRefs"    # Ljava/util/Vector;
    .param p3, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p4, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 338
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v14

    .line 339
    .local v14, "ref":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/XRef;->getNextFreeRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v16

    invoke-virtual/range {p4 .. p4}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->getNumNewObjects()I

    move-result v17

    add-int v3, v16, v17

    .line 340
    .local v3, "baseObjNum":I
    if-nez v14, :cond_0

    .line 341
    move-object/from16 v0, p3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/XRef;->getRef(I)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v14

    .line 342
    add-int/lit8 v3, v3, 0x1

    .line 343
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    invoke-virtual {v0, v14, v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->setRef(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/XRef;)V

    .line 345
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getNumAppearanceRefs()I

    move-result v13

    .line 346
    .local v13, "numSubRefs":I
    if-lez v13, :cond_1

    .line 347
    new-array v15, v13, [Lcom/cerience/reader/pdf/PDFRef;

    .line 348
    .local v15, "subRefs":[Lcom/cerience/reader/pdf/PDFRef;
    const/4 v9, 0x0

    .local v9, "i":I
    move v4, v3

    .end local v3    # "baseObjNum":I
    .local v4, "baseObjNum":I
    :goto_0
    if-lt v9, v13, :cond_7

    .line 352
    move-object/from16 v0, p1

    invoke-virtual {v0, v15}, Lcom/cerience/reader/cpdf/PdfAnnot;->setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    move v3, v4

    .line 354
    .end local v4    # "baseObjNum":I
    .end local v9    # "i":I
    .end local v15    # "subRefs":[Lcom/cerience/reader/pdf/PDFRef;
    .restart local v3    # "baseObjNum":I
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getNumFontRefs()I

    move-result v12

    .line 355
    .local v12, "numFontRefs":I
    if-lez v12, :cond_2

    .line 356
    new-array v7, v12, [Lcom/cerience/reader/pdf/PDFRef;

    .line 357
    .local v7, "fontRefs":[Lcom/cerience/reader/pdf/PDFRef;
    const/4 v9, 0x0

    .restart local v9    # "i":I
    move v4, v3

    .end local v3    # "baseObjNum":I
    .restart local v4    # "baseObjNum":I
    :goto_1
    if-lt v9, v12, :cond_8

    .line 361
    move-object/from16 v0, p1

    invoke-virtual {v0, v7}, Lcom/cerience/reader/cpdf/PdfAnnot;->setFontRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    move v3, v4

    .line 365
    .end local v4    # "baseObjNum":I
    .end local v7    # "fontRefs":[Lcom/cerience/reader/pdf/PDFRef;
    .end local v9    # "i":I
    .restart local v3    # "baseObjNum":I
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v16

    move-wide/from16 v0, v16

    long-to-int v5, v0

    .line 366
    .local v5, "fileSize":I
    move-object/from16 v0, p2

    invoke-virtual {v0, v14}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 367
    new-instance v16, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/16 v17, 0x2

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v18

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v20

    add-int v20, v20, v5

    invoke-direct/range {v16 .. v20}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    move-object/from16 v0, p4

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 368
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v16, v0

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->write()[B

    move-result-object v17

    invoke-virtual/range {v16 .. v17}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 369
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v2

    .line 370
    .local v2, "appearanceRefs":[Lcom/cerience/reader/pdf/PDFRef;
    if-eqz v2, :cond_3

    .line 371
    array-length v13, v2

    .line 372
    const/4 v9, 0x0

    .restart local v9    # "i":I
    :goto_2
    if-lt v9, v13, :cond_9

    .line 377
    .end local v9    # "i":I
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getFonts()Ljava/util/ArrayList;

    move-result-object v8

    .line 378
    .local v8, "fonts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/cpdf/BaseFont;>;"
    if-eqz v8, :cond_5

    .line 379
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :cond_4
    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-nez v17, :cond_a

    .line 390
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getModifiedRefs()[Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v10

    .line 391
    .local v10, "modRefs":[Lcom/cerience/reader/pdf/PDFRef;
    if-eqz v10, :cond_6

    .line 392
    array-length v13, v10

    .line 393
    const/4 v9, 0x0

    .restart local v9    # "i":I
    :goto_4
    if-lt v9, v13, :cond_c

    .line 401
    .end local v9    # "i":I
    :cond_6
    return-void

    .line 349
    .end local v2    # "appearanceRefs":[Lcom/cerience/reader/pdf/PDFRef;
    .end local v3    # "baseObjNum":I
    .end local v5    # "fileSize":I
    .end local v8    # "fonts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/cpdf/BaseFont;>;"
    .end local v10    # "modRefs":[Lcom/cerience/reader/pdf/PDFRef;
    .end local v12    # "numFontRefs":I
    .restart local v4    # "baseObjNum":I
    .restart local v9    # "i":I
    .restart local v15    # "subRefs":[Lcom/cerience/reader/pdf/PDFRef;
    :cond_7
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "baseObjNum":I
    .restart local v3    # "baseObjNum":I
    move v11, v4

    .line 350
    .local v11, "newObjNum":I
    move-object/from16 v0, p3

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/XRef;->getRef(I)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v16

    aput-object v16, v15, v9

    .line 348
    add-int/lit8 v9, v9, 0x1

    move v4, v3

    .end local v3    # "baseObjNum":I
    .restart local v4    # "baseObjNum":I
    goto/16 :goto_0

    .line 358
    .end local v11    # "newObjNum":I
    .end local v15    # "subRefs":[Lcom/cerience/reader/pdf/PDFRef;
    .restart local v7    # "fontRefs":[Lcom/cerience/reader/pdf/PDFRef;
    .restart local v12    # "numFontRefs":I
    :cond_8
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "baseObjNum":I
    .restart local v3    # "baseObjNum":I
    move v11, v4

    .line 359
    .restart local v11    # "newObjNum":I
    move-object/from16 v0, p3

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/XRef;->getRef(I)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v16

    aput-object v16, v7, v9

    .line 357
    add-int/lit8 v9, v9, 0x1

    move v4, v3

    .end local v3    # "baseObjNum":I
    .restart local v4    # "baseObjNum":I
    goto/16 :goto_1

    .line 373
    .end local v4    # "baseObjNum":I
    .end local v7    # "fontRefs":[Lcom/cerience/reader/pdf/PDFRef;
    .end local v11    # "newObjNum":I
    .restart local v2    # "appearanceRefs":[Lcom/cerience/reader/pdf/PDFRef;
    .restart local v3    # "baseObjNum":I
    .restart local v5    # "fileSize":I
    :cond_9
    new-instance v16, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/16 v17, 0x2

    aget-object v18, v2, v9

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v18

    aget-object v19, v2, v9

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v20

    add-int v20, v20, v5

    invoke-direct/range {v16 .. v20}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    move-object/from16 v0, p4

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 374
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v16, v0

    move-object/from16 v0, p1

    invoke-virtual {v0, v9}, Lcom/cerience/reader/cpdf/PdfAnnot;->writeSubObject(I)[B

    move-result-object v17

    invoke-virtual/range {v16 .. v17}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 372
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 379
    .end local v9    # "i":I
    .restart local v8    # "fonts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/cpdf/BaseFont;>;"
    :cond_a
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/cpdf/BaseFont;

    .line 380
    .local v6, "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/BaseFont;->isDirty()Z

    move-result v17

    if-eqz v17, :cond_4

    .line 381
    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/BaseFont;->getNumRefs()I

    move-result v12

    .line 382
    const/4 v9, 0x0

    .restart local v9    # "i":I
    :goto_5
    if-lt v9, v12, :cond_b

    .line 386
    const/16 v17, 0x0

    move/from16 v0, v17

    invoke-virtual {v6, v0}, Lcom/cerience/reader/cpdf/BaseFont;->setDirty(Z)V

    goto/16 :goto_3

    .line 383
    :cond_b
    new-instance v17, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/16 v18, 0x2

    invoke-virtual {v6, v9}, Lcom/cerience/reader/cpdf/BaseFont;->getRef(I)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v19

    invoke-virtual {v6, v9}, Lcom/cerience/reader/cpdf/BaseFont;->getRef(I)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v20

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v21

    add-int v21, v21, v5

    invoke-direct/range {v17 .. v21}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    move-object/from16 v0, p4

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 384
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v17, v0

    invoke-virtual {v6, v9}, Lcom/cerience/reader/cpdf/BaseFont;->renderToBytes(I)[B

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 382
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 395
    .end local v6    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .restart local v10    # "modRefs":[Lcom/cerience/reader/pdf/PDFRef;
    :cond_c
    aget-object v16, v10, v9

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v16

    move-object/from16 v0, p4

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->findElementNumbered(I)Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    move-result-object v16

    if-nez v16, :cond_d

    .line 396
    new-instance v16, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/16 v17, 0x2

    aget-object v18, v10, v9

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v18

    aget-object v19, v10, v9

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v20

    add-int v20, v20, v5

    invoke-direct/range {v16 .. v20}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    move-object/from16 v0, p4

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 397
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v16, v0

    move-object/from16 v0, p1

    invoke-virtual {v0, v9}, Lcom/cerience/reader/cpdf/PdfAnnot;->writeModifiedObject(I)[B

    move-result-object v17

    invoke-virtual/range {v16 .. v17}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 393
    :cond_d
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_4
.end method

.method private writeAnnotsArray(Lcom/cerience/reader/pdf/PDFRef;Ljava/util/Vector;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V
    .locals 12
    .param p1, "arrayRef"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "elementRefs"    # Ljava/util/Vector;
    .param p3, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 452
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v5

    .line 453
    .local v5, "numElements":I
    if-lez v5, :cond_0

    .line 454
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    .line 455
    .local v7, "sb":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .line 456
    .local v1, "count":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v5, :cond_1

    .line 466
    if-lez v1, :cond_0

    .line 467
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v4

    .line 468
    .local v4, "num":I
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v2

    .line 469
    .local v2, "gen":I
    new-instance v8, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/4 v9, 0x2

    iget-object v10, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v10

    long-to-int v10, v10

    iget-object v11, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v11

    add-int/2addr v10, v11

    invoke-direct {v8, v9, v4, v2, v10}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    invoke-virtual {p3, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 471
    iget-object v8, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v8, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 472
    iget-object v8, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v9, 0x20

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 473
    iget-object v8, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v8, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 474
    iget-object v8, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v9, " obj\n["

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 475
    iget-object v8, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 476
    iget-object v8, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v9, "]\n"

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 477
    iget-object v8, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v9, "endobj\n"

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 480
    .end local v1    # "count":I
    .end local v2    # "gen":I
    .end local v3    # "i":I
    .end local v4    # "num":I
    .end local v7    # "sb":Ljava/lang/StringBuffer;
    :cond_0
    return-void

    .line 457
    .restart local v1    # "count":I
    .restart local v3    # "i":I
    .restart local v7    # "sb":Ljava/lang/StringBuffer;
    :cond_1
    invoke-virtual {p2, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 458
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDeleted()Z

    move-result v8

    if-nez v8, :cond_3

    .line 459
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v6

    .line 460
    .local v6, "ref":Lcom/cerience/reader/pdf/PDFRef;
    if-eqz v1, :cond_2

    .line 461
    const/16 v8, 0x20

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 462
    :cond_2
    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 463
    add-int/lit8 v1, v1, 0x1

    .line 456
    .end local v6    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method private writeDocInfo(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V
    .locals 9
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 592
    new-instance v1, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/4 v2, 0x2

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v3

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v4

    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v5

    long-to-int v5, v5

    iget-object v6, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v6

    add-int/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    invoke-virtual {p2, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 593
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 594
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 595
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 596
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v2, " obj\n<<"

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 600
    const-string v1, "Producer"

    invoke-direct {p0, v1, p1, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeInfoField(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 601
    const-string v1, "Keywords"

    invoke-direct {p0, v1, p1, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeInfoField(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 602
    const-string v1, "Subject"

    invoke-direct {p0, v1, p1, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeInfoField(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 603
    const-string v1, "Author"

    invoke-direct {p0, v1, p1, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeInfoField(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 604
    const-string v1, "Title"

    invoke-direct {p0, v1, p1, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeInfoField(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 605
    const-string v1, "Creator"

    invoke-direct {p0, v1, p1, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeInfoField(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 606
    const-string v1, "CreationDate"

    invoke-direct {p0, v1, p1, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeInfoField(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 607
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->appVersion:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 608
    const-string v1, "RepliGoReaderInfo"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RepliGo Reader "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->appVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeInfoField(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 611
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v2, "/ModDate"

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 612
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/cerience/reader/cpdf/PdfUtils;->longToPdfDate(J)Ljava/lang/String;

    move-result-object v0

    .line 613
    .local v0, "mod":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/XRef;->isEncrypted()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 614
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v2, 0x28

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 615
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    iget-object v2, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v2

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v3

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v4

    invoke-virtual {v2, v0, v3, v4}, Lcom/cerience/reader/pdf/XRef;->encodeText(Ljava/lang/String;II)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 616
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 620
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v2, ">>\n"

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 621
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v2, "endobj\n"

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 622
    return-void

    .line 618
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/4 v2, 0x0

    invoke-static {v0, v2, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->encodeText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private writeEOF(I)V
    .locals 2
    .param p1, "xrefTableStart"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 798
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v1, "startxref\n"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 799
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 800
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 801
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v1, "%%EOF\n"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 802
    return-void
.end method

.method private writeInfoField(Ljava/lang/String;Ljava/lang/Object;Z)V
    .locals 8
    .param p1, "field"    # Ljava/lang/String;
    .param p2, "obj"    # Ljava/lang/Object;
    .param p3, "includeBOM"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 954
    const/4 v3, 0x0

    .line 955
    .local v3, "value":Ljava/lang/String;
    const/4 v1, 0x0

    .line 956
    .local v1, "ref":Lcom/cerience/reader/pdf/PDFRef;
    instance-of v4, p2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_3

    move-object v1, p2

    .line 957
    check-cast v1, Lcom/cerience/reader/pdf/PDFRef;

    .line 958
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v4, p1}, Lcom/cerience/reader/pdf/CpdfRender;->getInfoStringNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 959
    .local v0, "data":Ljava/lang/Object;
    if-eqz v0, :cond_0

    .line 960
    instance-of v4, v0, Ljava/lang/String;

    if-eqz v4, :cond_2

    move-object v3, v0

    .line 961
    check-cast v3, Ljava/lang/String;

    .line 972
    .end local v0    # "data":Ljava/lang/Object;
    :cond_0
    :goto_0
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    .line 973
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 974
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v4, p1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 975
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/XRef;->isEncrypted()Z

    move-result v4

    if-eqz v4, :cond_4

    if-eqz v1, :cond_4

    .line 976
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v5, 0x28

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 977
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v5

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v6

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v7

    invoke-virtual {v5, v3, v6, v7}, Lcom/cerience/reader/pdf/XRef;->encodeText(Ljava/lang/String;II)[B

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 978
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v5, 0x29

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 983
    :cond_1
    :goto_1
    return-void

    .line 962
    .restart local v0    # "data":Ljava/lang/Object;
    :cond_2
    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_0

    .line 963
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 964
    .local v2, "sb":Ljava/lang/StringBuffer;
    const/16 v4, 0x20

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 965
    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    .end local v0    # "data":Ljava/lang/Object;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 966
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 969
    goto :goto_0

    .end local v2    # "sb":Ljava/lang/StringBuffer;
    :cond_3
    instance-of v4, p2, Ljava/lang/String;

    if-eqz v4, :cond_0

    move-object v3, p2

    .line 970
    check-cast v3, Ljava/lang/String;

    goto :goto_0

    .line 980
    :cond_4
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/4 v5, 0x0

    invoke-static {v3, v5, p3}, Lcom/cerience/reader/cpdf/PdfUtils;->encodeText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    goto :goto_1
.end method

.method private writePageObject(Lcom/cerience/reader/pdf/Page;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V
    .locals 11
    .param p1, "page"    # Lcom/cerience/reader/pdf/Page;
    .param p2, "annotsArrayRef"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 486
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v5

    .line 487
    .local v5, "ref":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v3

    .line 488
    .local v3, "num":I
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v1

    .line 489
    .local v1, "gen":I
    new-instance v7, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/4 v8, 0x2

    iget-object v9, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v9

    long-to-int v9, v9

    iget-object v10, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v10

    add-int/2addr v9, v10

    invoke-direct {v7, v8, v3, v1, v9}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    invoke-virtual {p3, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 490
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v7, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 491
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v8, 0x20

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 492
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v7, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 493
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, " obj\n<<"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 494
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Type/Page"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 495
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Parent "

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 496
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getParentRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v8

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 498
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getContentsNF()Ljava/lang/Object;

    move-result-object v4

    .line 499
    .local v4, "obj":Ljava/lang/Object;
    if-eqz v4, :cond_0

    .line 500
    instance-of v7, v4, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v7, :cond_10

    .line 501
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Contents "

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 502
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    check-cast v4, Lcom/cerience/reader/pdf/PDFRef;

    .end local v4    # "obj":Ljava/lang/Object;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 510
    :cond_0
    :goto_0
    if-eqz p2, :cond_1

    .line 511
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Annots "

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 512
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p2}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 515
    :cond_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getLastModified()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 516
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/LastModified"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 517
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getLastModified()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 519
    :cond_2
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getRotate()I

    move-result v6

    .line 520
    .local v6, "rotate":I
    if-eqz v6, :cond_3

    .line 521
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Rotate "

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 522
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v7, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 525
    :cond_3
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v2

    .line 526
    .local v2, "mediaBox":Lcom/cerience/reader/pdf/PDFRectangle;
    if-eqz v2, :cond_4

    .line 527
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/MediaBox"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 528
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRectangle;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 530
    :cond_4
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    .line 531
    .local v0, "box":Lcom/cerience/reader/pdf/PDFRectangle;
    if-eqz v0, :cond_5

    .line 532
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/CropBox"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 533
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRectangle;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 535
    :cond_5
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getBleedBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    .line 536
    if-eqz v0, :cond_6

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFRectangle;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 537
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/BleedBox"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 538
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRectangle;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 540
    :cond_6
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getTrimBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    .line 541
    if-eqz v0, :cond_7

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFRectangle;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    .line 542
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/TrimBox"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 543
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRectangle;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 545
    :cond_7
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getArtBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    .line 546
    if-eqz v0, :cond_8

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFRectangle;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    .line 547
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/ArtBox"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 548
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRectangle;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 551
    :cond_8
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->inheritedResources()Z

    move-result v7

    if-nez v7, :cond_9

    .line 552
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getResourceRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v7

    if-eqz v7, :cond_11

    .line 553
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Resources "

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 554
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getResourceRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v8

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 561
    :cond_9
    :goto_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->hasStructParents()Z

    move-result v7

    if-eqz v7, :cond_a

    .line 562
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/StructParents "

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 563
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getStructParents()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 565
    :cond_a
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getTabs()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_b

    .line 566
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Tabs"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 567
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getTabs()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 570
    :cond_b
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getBoxColorInfo()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v7

    if-eqz v7, :cond_c

    .line 571
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/BoxColorInfo"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 572
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getBoxColorInfo()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v8

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFDict;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 574
    :cond_c
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getGroup()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v7

    if-eqz v7, :cond_d

    .line 575
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Group"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 576
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getGroup()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v8

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFDict;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 578
    :cond_d
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getPieceInfo()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v7

    if-eqz v7, :cond_e

    .line 579
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/PieceInfo"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 580
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getPieceInfo()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v8

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFDict;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 582
    :cond_e
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getMetadata()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v4

    .line 583
    .local v4, "obj":Lcom/cerience/reader/pdf/PDFStream;
    instance-of v7, v4, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v7, :cond_f

    .line 584
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Metadata "

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 585
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    check-cast v4, Lcom/cerience/reader/pdf/PDFRef;

    .end local v4    # "obj":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 587
    :cond_f
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, ">>\n"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 588
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "endobj\n"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 589
    return-void

    .line 503
    .end local v0    # "box":Lcom/cerience/reader/pdf/PDFRectangle;
    .end local v2    # "mediaBox":Lcom/cerience/reader/pdf/PDFRectangle;
    .end local v6    # "rotate":I
    .local v4, "obj":Ljava/lang/Object;
    :cond_10
    instance-of v7, v4, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v7, :cond_0

    .line 504
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Contents"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 505
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    .end local v4    # "obj":Ljava/lang/Object;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFArray;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 555
    .restart local v0    # "box":Lcom/cerience/reader/pdf/PDFRectangle;
    .restart local v2    # "mediaBox":Lcom/cerience/reader/pdf/PDFRectangle;
    .restart local v6    # "rotate":I
    :cond_11
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getResourceDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v7

    if-eqz v7, :cond_9

    .line 556
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v8, "/Resources"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 557
    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Page;->getResourceDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v8

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFDict;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    goto/16 :goto_1
.end method

.method private writeTrailerDictValues(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;I)V
    .locals 8
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "infoRef"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "pathName"    # Ljava/lang/String;
    .param p4, "prevXRefStart"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 889
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/Size "

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 890
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/XRef;->getXRefSize()I

    move-result v6

    iget-object v7, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->getNumNewObjects()I

    move-result v7

    add-int/2addr v6, v7

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 891
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/Prev "

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 892
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v5, p4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 893
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/Root "

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 894
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/XRef;->getRoot()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 895
    if-eqz p2, :cond_0

    .line 896
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/Info "

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 897
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {p2}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 899
    :cond_0
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/XRef;->isEncrypted()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 900
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/XRef;->getTrailerDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v5

    const-string v6, "/Encrypt"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 901
    .local v1, "crypt":Ljava/lang/Object;
    if-eqz v1, :cond_1

    instance-of v5, v1, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v5, :cond_1

    move-object v2, v1

    .line 902
    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    .line 903
    .local v2, "cryptRef":Lcom/cerience/reader/pdf/PDFRef;
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "/Encrypt "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 906
    .end local v1    # "crypt":Ljava/lang/Object;
    .end local v2    # "cryptRef":Lcom/cerience/reader/pdf/PDFRef;
    :cond_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/XRef;->getTrailerDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v5

    const-string v6, "/ID"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 907
    .local v3, "obj":Ljava/lang/Object;
    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_2

    move-object v0, v3

    .line 909
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 910
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 911
    .local v4, "tempObj":Ljava/lang/Object;
    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v5, :cond_2

    .line 912
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/ID["

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 915
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "<"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 916
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    check-cast v4, Lcom/cerience/reader/pdf/PDFString;

    .end local v4    # "tempObj":Ljava/lang/Object;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;->hexStrToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 917
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, ">"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 919
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "<"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 920
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    iget-object v6, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v6

    long-to-int v6, v6

    invoke-direct {p0, p3, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;->makeFileIdentifier(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 921
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, ">"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 922
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 925
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    :cond_2
    return-void
.end method

.method private writeXRefHybridUpdate(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;II)V
    .locals 2
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "infoRef"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "xrefStmStart"    # I
    .param p4, "xrefTableStart"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 784
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v1, "xref\n"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 785
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v1, "0 0\n"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 787
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v1, "trailer\n"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 788
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v1, "<<"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 790
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getFileName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0, p4}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeTrailerDictValues(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;I)V

    .line 791
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v1, "/XRefStm "

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 792
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v0, p3}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 793
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v1, ">>\n"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 794
    return-void
.end method

.method private writeXRefStream(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V
    .locals 19
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "infoRef"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "xrefStm"    # I
    .param p4, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 732
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/XRef;->getNextFreeRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v3

    invoke-virtual/range {p4 .. p4}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->getNumNewObjects()I

    move-result v4

    add-int v18, v3, v4

    .line 733
    .local v18, "xrefObjNum":I
    move-object/from16 v0, p1

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->getRef(I)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v13

    .line 735
    .local v13, "ref":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v13}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v10

    .line 736
    .local v10, "gen":I
    new-instance v3, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/4 v4, 0x2

    move/from16 v0, v18

    move/from16 v1, p3

    invoke-direct {v3, v4, v0, v10, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    move-object/from16 v0, p4

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 737
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move/from16 v0, v18

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 738
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 739
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v3, v10}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 740
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, " obj\n"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 743
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter;->calcEntrySizes(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)[I

    move-result-object v7

    .line 744
    .local v7, "entrySizes":[I
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter;->makeXRefSectionRanges(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)[I

    move-result-object v14

    .line 746
    .local v14, "sectionRanges":[I
    const/4 v3, 0x0

    aget v3, v7, v3

    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x1

    aget v4, v7, v4

    add-int v17, v3, v4

    .line 747
    .local v17, "totalEntrySize":I
    invoke-virtual/range {p4 .. p4}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->size()I

    move-result v12

    .line 748
    .local v12, "numEntries":I
    mul-int v15, v12, v17

    .line 749
    .local v15, "size":I
    new-array v8, v15, [B

    .line 750
    .local v8, "b":[B
    const/4 v9, 0x0

    .line 751
    .local v9, "index":I
    const/4 v11, 0x0

    .line 753
    .local v11, "i":I
    :goto_0
    aget v3, v14, v11

    if-lt v3, v12, :cond_0

    .line 761
    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lcom/cerience/reader/pdf/AnnotObjWriter;->deflateStream([B)[B

    move-result-object v16

    .line 764
    .local v16, "stream":[B
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, "<<"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 765
    move-object/from16 v0, v16

    array-length v3, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-direct {v0, v1, v14, v7, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeXRefStreamDictValues(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;[I[II)V

    .line 766
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFDoc;->getFileName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/XRef;->getLastXRefPos()I

    move-result v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeTrailerDictValues(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;I)V

    .line 767
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, ">>\n"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 769
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, "stream\n"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 772
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v0, v16

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 775
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 776
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, "endstream\n"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 777
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, "endobj\n"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 778
    return-void

    .line 755
    .end local v16    # "stream":[B
    :cond_0
    aget v5, v14, v11

    .line 756
    .local v5, "start":I
    add-int/lit8 v3, v11, 0x1

    aget v6, v14, v3

    .local v6, "end":I
    move-object/from16 v3, p0

    move-object/from16 v4, p4

    .line 757
    invoke-direct/range {v3 .. v9}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeXRefStreamSection(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;II[I[BI)V

    .line 758
    sub-int v3, v6, v5

    mul-int v3, v3, v17

    add-int/2addr v9, v3

    .line 759
    add-int/lit8 v11, v11, 0x1

    goto :goto_0
.end method

.method private writeXRefStreamDictValues(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;[I[II)V
    .locals 8
    .param p1, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .param p2, "sectionRanges"    # [I
    .param p3, "entrySizes"    # [I
    .param p4, "xrefStreamLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v7, 0x20

    .line 858
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/Type/XRef"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 859
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/W[1 "

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 860
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/4 v6, 0x0

    aget v6, p3, v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 861
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v5, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 862
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/4 v6, 0x1

    aget v6, p3, v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 863
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const/16 v6, 0x5d

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 864
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/Filter/FlateDecode"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 868
    const/4 v2, 0x0

    .line 869
    .local v2, "i":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/Index["

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 870
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->size()I

    move-result v3

    .line 871
    .local v3, "numEntries":I
    :goto_0
    aget v5, p2, v2

    if-lt v5, v3, :cond_0

    .line 882
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 883
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v6, "/Length "

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 884
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v5, p4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 885
    return-void

    .line 872
    :cond_0
    if-eqz v2, :cond_1

    .line 873
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v5, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 874
    :cond_1
    aget v1, p2, v2

    .line 875
    .local v1, "first":I
    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 876
    .local v0, "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    iget v6, v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 877
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v5, v7}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 878
    add-int/lit8 v5, v2, 0x1

    aget v5, p2, v5

    sub-int v4, v5, v1

    .line 879
    .local v4, "numObjects":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v5, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 880
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private writeXRefStreamSection(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;II[I[BI)V
    .locals 9
    .param p1, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .param p2, "startIndex"    # I
    .param p3, "endIndex"    # I
    .param p4, "entryBytes"    # [I
    .param p5, "b"    # [B
    .param p6, "offset"    # I

    .prologue
    const/4 v8, 0x1

    .line 709
    move v1, p6

    .line 710
    .local v1, "i":I
    move v3, p2

    .local v3, "index":I
    move v2, v1

    .end local v1    # "i":I
    .local v2, "i":I
    :goto_0
    if-lt v3, p3, :cond_0

    .line 726
    return-void

    .line 711
    :cond_0
    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 712
    .local v6, "xre":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "i":I
    .restart local v1    # "i":I
    aput-byte v8, p5, v2

    .line 714
    iget v5, v6, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->offset:I

    .line 715
    .local v5, "temp":I
    const/4 v7, 0x0

    aget v0, p4, v7

    .line 716
    .local v0, "count":I
    add-int/lit8 v7, v0, -0x1

    mul-int/lit8 v4, v7, 0x8

    .local v4, "j":I
    move v2, v1

    .end local v1    # "i":I
    .restart local v2    # "i":I
    :goto_1
    if-gez v4, :cond_1

    .line 720
    iget v5, v6, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->gen:I

    .line 721
    aget v0, p4, v8

    .line 722
    add-int/lit8 v7, v0, -0x1

    mul-int/lit8 v4, v7, 0x8

    :goto_2
    if-gez v4, :cond_2

    .line 710
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 717
    :cond_1
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "i":I
    .restart local v1    # "i":I
    shr-int v7, v5, v4

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, p5, v2

    .line 716
    add-int/lit8 v4, v4, -0x8

    move v2, v1

    .end local v1    # "i":I
    .restart local v2    # "i":I
    goto :goto_1

    .line 723
    :cond_2
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "i":I
    .restart local v1    # "i":I
    shr-int v7, v5, v4

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, p5, v2

    .line 722
    add-int/lit8 v4, v4, -0x8

    move v2, v1

    .end local v1    # "i":I
    .restart local v2    # "i":I
    goto :goto_2
.end method

.method private writeXRefTable(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V
    .locals 5
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "infoRef"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 690
    iget-object v3, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, "xref\n"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 692
    const/4 v0, 0x0

    .line 693
    .local v0, "i":I
    invoke-direct {p0, p3}, Lcom/cerience/reader/pdf/AnnotObjWriter;->makeXRefSectionRanges(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)[I

    move-result-object v2

    .line 695
    .local v2, "sectionRanges":[I
    invoke-virtual {p3}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->size()I

    move-result v1

    .line 696
    .local v1, "numEntries":I
    :goto_0
    aget v3, v2, v0

    if-lt v3, v1, :cond_0

    .line 702
    iget-object v3, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, "trailer\n"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 703
    iget-object v3, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, "<<"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 704
    iget-object v3, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFDoc;->getFileName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/XRef;->getLastXRefPos()I

    move-result v4

    invoke-direct {p0, p1, p2, v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeTrailerDictValues(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;I)V

    .line 705
    iget-object v3, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v4, ">>\n"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 706
    return-void

    .line 698
    :cond_0
    aget v3, v2, v0

    add-int/lit8 v4, v0, 0x1

    aget v4, v2, v4

    invoke-direct {p0, p3, v3, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeXRefTableSection(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;II)V

    .line 699
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private writeXRefTableSection(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;II)V
    .locals 7
    .param p1, "xrefEntries"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
    .param p2, "startIndex"    # I
    .param p3, "endIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v6, 0x20

    .line 660
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 662
    .local v1, "sb2":Ljava/lang/StringBuffer;
    invoke-virtual {p1, p2}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 663
    .local v3, "xre":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    iget v5, v3, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 664
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v4, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeChar(I)V

    .line 665
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    sub-int v5, p3, p2

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeInt(I)V

    .line 666
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 667
    move v0, p2

    .local v0, "i":I
    :goto_0
    if-lt v0, p3, :cond_0

    .line 684
    return-void

    .line 668
    :cond_0
    invoke-virtual {p1, v0}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    .end local v3    # "xre":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    check-cast v3, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 670
    .restart local v3    # "xre":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 671
    const-string v4, "0000000000"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 672
    iget v4, v3, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->offset:I

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 673
    .local v2, "temp":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    rsub-int/lit8 v4, v4, 0xa

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 674
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 675
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 677
    const-string v4, "00000"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 678
    iget v4, v3, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->gen:I

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 679
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x10

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 680
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 681
    const-string v4, " n\r\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 682
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeString(Ljava/lang/String;)V

    .line 667
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public sortXRefEntries(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V
    .locals 5
    .param p1, "list"    # Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    .prologue
    .line 1006
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->toArray()[Ljava/lang/Object;

    move-result-object v1

    .line 1007
    .local v1, "items":[Ljava/lang/Object;
    new-instance v3, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefComparator;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefComparator;-><init>(Lcom/cerience/reader/pdf/AnnotObjWriter;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefComparator;)V

    invoke-static {v1, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 1008
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->removeAllElements()V

    .line 1009
    array-length v2, v1

    .line 1010
    .local v2, "size":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v2, :cond_0

    .line 1013
    return-void

    .line 1011
    :cond_0
    aget-object v3, v1, v0

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Ljava/lang/Object;)V

    .line 1010
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public updateXRefTable()V
    .locals 7

    .prologue
    .line 319
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v3

    .line 320
    .local v3, "xref":Lcom/cerience/reader/pdf/XRef;
    iget v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefStart:I

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/XRef;->setLastXRefPos(I)V

    .line 322
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->size()I

    move-result v2

    .line 323
    .local v2, "numEntries":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v2, :cond_0

    .line 328
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->clear()V

    .line 329
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    .line 330
    return-void

    .line 324
    :cond_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 325
    .local v0, "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    iget v4, v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    iget v5, v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->gen:I

    iget v6, v0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->offset:I

    invoke-virtual {v3, v4, v5, v6}, Lcom/cerience/reader/pdf/XRef;->setRefEntry(III)V

    .line 323
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public writePDF(Ljava/io/File;Z)V
    .locals 38
    .param p1, "file"    # Ljava/io/File;
    .param p2, "mergeRefs"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 150
    const/4 v12, 0x0

    .line 151
    .local v12, "fos":Ljava/io/FileOutputStream;
    const/16 v25, 0x0

    .line 152
    .local v25, "success":Z
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/PDFDoc;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v27

    .line 154
    .local v27, "xref":Lcom/cerience/reader/pdf/XRef;
    :try_start_0
    new-instance v30, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v0, v30

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;-><init>(Lcom/cerience/reader/pdf/AnnotObjWriter;)V

    move-object/from16 v0, v30

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    .line 155
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 156
    .local v8, "dirtyFields":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfField;>;"
    new-instance v17, Ljava/util/Vector;

    invoke-direct/range {v17 .. v17}, Ljava/util/Vector;-><init>()V

    .line 157
    .local v17, "modifiedAnnotRefs":Ljava/util/Vector;
    new-instance v30, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/XRef;->getNextFreeRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v31

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v31

    move-object/from16 v0, v30

    move-object/from16 v1, p0

    move/from16 v2, v31

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;-><init>(Lcom/cerience/reader/pdf/AnnotObjWriter;I)V

    move-object/from16 v0, v30

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    .line 160
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v20

    .line 161
    .local v20, "numPages":I
    const/4 v14, 0x1

    .local v14, "i":I
    :goto_0
    move/from16 v0, v20

    if-le v14, v0, :cond_5

    .line 215
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/CpdfRender;->getForm()Lcom/cerience/reader/cpdf/PdfForm;

    move-result-object v23

    .line 216
    .local v23, "pdfForm":Lcom/cerience/reader/cpdf/PdfForm;
    if-eqz v23, :cond_1

    .line 217
    const/16 v24, 0x0

    .line 218
    .local v24, "ref":Lcom/cerience/reader/pdf/PDFRef;
    new-instance v11, Lcom/cerience/reader/pdf/AnnotObjWriter$1;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Lcom/cerience/reader/pdf/AnnotObjWriter$1;-><init>(Lcom/cerience/reader/pdf/AnnotObjWriter;)V

    .line 222
    .local v11, "filter":Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;
    move-object/from16 v0, v23

    invoke-virtual {v0, v11}, Lcom/cerience/reader/cpdf/PdfForm;->depthIterator(Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)Ljava/lang/Iterable;

    move-result-object v30

    invoke-interface/range {v30 .. v30}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v30

    :goto_1
    invoke-interface/range {v30 .. v30}, Ljava/util/Iterator;->hasNext()Z

    move-result v31

    if-nez v31, :cond_f

    .line 229
    move-object/from16 v4, v27

    .line 230
    .local v4, "allocRefXref":Lcom/cerience/reader/pdf/XRef;
    new-instance v30, Lcom/cerience/reader/pdf/AnnotObjWriter$2;

    move-object/from16 v0, v30

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v4}, Lcom/cerience/reader/pdf/AnnotObjWriter$2;-><init>(Lcom/cerience/reader/pdf/AnnotObjWriter;Lcom/cerience/reader/pdf/XRef;)V

    move-object/from16 v0, v23

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfForm;->getXfaObjRef(Lcom/cerience/reader/pdf/AnnotObjWriter$AllocRefCallback;)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v24

    .line 237
    if-eqz v24, :cond_1

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v30

    if-lez v30, :cond_1

    .line 239
    move-object/from16 v0, v23

    move-object/from16 v1, v24

    invoke-virtual {v0, v1, v8}, Lcom/cerience/reader/cpdf/PdfForm;->writeXfaObj(Lcom/cerience/reader/pdf/PDFRef;Ljava/util/List;)[B

    move-result-object v26

    .line 240
    .local v26, "xfaObj":[B
    if-eqz v26, :cond_1

    .line 241
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfForm;->omitXfa()Z

    move-result v30

    if-nez v30, :cond_0

    .line 242
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    new-instance v31, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/16 v32, 0x2

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v33

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v34

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v35, v0

    invoke-virtual/range {v35 .. v35}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v35

    move-wide/from16 v0, v35

    long-to-int v0, v0

    move/from16 v35, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v36, v0

    invoke-virtual/range {v36 .. v36}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v36

    add-int v35, v35, v36

    invoke-direct/range {v31 .. v35}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    invoke-virtual/range {v30 .. v31}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 243
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v30, v0

    move-object/from16 v0, v30

    move-object/from16 v1, v26

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 245
    :cond_0
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfForm;->needsRewrite()Z

    move-result v30

    if-eqz v30, :cond_1

    .line 246
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfForm;->isIndirect()Z

    move-result v30

    if-eqz v30, :cond_10

    .line 247
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfForm;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v24

    .line 248
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    new-instance v31, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/16 v32, 0x2

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v33

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v34

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v35, v0

    invoke-virtual/range {v35 .. v35}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v35

    move-wide/from16 v0, v35

    long-to-int v0, v0

    move/from16 v35, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v36, v0

    invoke-virtual/range {v36 .. v36}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v36

    add-int v35, v35, v36

    invoke-direct/range {v31 .. v35}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    invoke-virtual/range {v30 .. v31}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 249
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v30, v0

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfForm;->writeFormDictionary()[B

    move-result-object v31

    invoke-virtual/range {v30 .. v31}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 261
    .end local v4    # "allocRefXref":Lcom/cerience/reader/pdf/XRef;
    .end local v11    # "filter":Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;
    .end local v24    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    .end local v26    # "xfaObj":[B
    :cond_1
    :goto_2
    const/4 v15, 0x0

    .line 262
    .local v15, "infoRef":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/XRef;->getDocInfoNF()Ljava/lang/Object;

    move-result-object v21

    .line 263
    .local v21, "obj":Ljava/lang/Object;
    move-object/from16 v0, v21

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v30, v0

    if-eqz v30, :cond_2

    .line 266
    move-object/from16 v0, v21

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    move-object v15, v0

    .line 267
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v30

    invoke-direct {v0, v15, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeDocInfo(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V

    .line 271
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter;->sortXRefEntries(Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V

    .line 272
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v30

    move-wide/from16 v0, v30

    long-to-int v10, v0

    .line 273
    .local v10, "fileSize":I
    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/XRef;->isXRefHybird()Z

    move-result v30

    if-eqz v30, :cond_11

    .line 274
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v30

    add-int v28, v10, v30

    .line 275
    .local v28, "xrefStm":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v27

    move/from16 v2, v28

    move-object/from16 v3, v30

    invoke-direct {v0, v1, v15, v2, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeXRefStream(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V

    .line 276
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v30

    add-int v30, v30, v10

    move/from16 v0, v30

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefStart:I

    .line 277
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v27

    move-object/from16 v2, v30

    invoke-direct {v0, v1, v15, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeXRefTable(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V

    .line 278
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefStart:I

    move/from16 v30, v0

    move-object/from16 v0, p0

    move/from16 v1, v30

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeEOF(I)V

    .line 279
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v30

    add-int v29, v10, v30

    .line 280
    .local v29, "xrefUpdateTable":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefStart:I

    move/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v30

    invoke-direct {v0, v1, v15, v2, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeXRefHybridUpdate(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;II)V

    .line 281
    move/from16 v0, v29

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefStart:I

    .line 290
    .end local v28    # "xrefStm":I
    .end local v29    # "xrefUpdateTable":I
    :goto_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefStart:I

    move/from16 v30, v0

    move-object/from16 v0, p0

    move/from16 v1, v30

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeEOF(I)V

    .line 293
    new-instance v13, Ljava/io/FileOutputStream;

    move-object/from16 v0, p1

    invoke-direct {v13, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 294
    .end local v12    # "fos":Ljava/io/FileOutputStream;
    .local v13, "fos":Ljava/io/FileOutputStream;
    :try_start_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v30, v0

    move-object/from16 v0, v30

    invoke-virtual {v0, v13}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->commit(Ljava/io/FileOutputStream;)V

    .line 296
    if-nez p2, :cond_3

    .line 300
    invoke-static {}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->resetStickyNoteAppearances()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 302
    :cond_3
    const/16 v25, 0x1

    .line 304
    if-eqz v13, :cond_13

    .line 306
    :try_start_2
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    .line 307
    const/4 v12, 0x0

    .line 310
    .end local v13    # "fos":Ljava/io/FileOutputStream;
    .restart local v12    # "fos":Ljava/io/FileOutputStream;
    :goto_4
    if-nez v25, :cond_4

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    .line 312
    :cond_4
    return-void

    .line 162
    .end local v10    # "fileSize":I
    .end local v15    # "infoRef":Lcom/cerience/reader/pdf/PDFRef;
    .end local v21    # "obj":Ljava/lang/Object;
    .end local v23    # "pdfForm":Lcom/cerience/reader/cpdf/PdfForm;
    :cond_5
    :try_start_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-object/from16 v30, v0

    move-object/from16 v0, v30

    invoke-virtual {v0, v14}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasModifiedAnnots(I)Z

    move-result v30

    if-eqz v30, :cond_6

    .line 163
    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->removeAllElements()V

    .line 164
    const/16 v19, 0x0

    .line 165
    .local v19, "numOnPage":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-object/from16 v30, v0

    const/16 v31, 0x0

    move-object/from16 v0, v30

    move/from16 v1, v31

    invoke-virtual {v0, v14, v1}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getAnnotObjs(IZ)Ljava/util/Vector;

    move-result-object v6

    .line 166
    .local v6, "annots":Ljava/util/Vector;
    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v18

    .line 168
    .local v18, "numAnnots":I
    const/16 v16, 0x0

    .local v16, "j":I
    :goto_5
    move/from16 v0, v16

    move/from16 v1, v18

    if-lt v0, v1, :cond_7

    .line 184
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v30

    move-object/from16 v0, v30

    invoke-virtual {v0, v14}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v22

    .line 185
    .local v22, "page":Lcom/cerience/reader/pdf/Page;
    if-nez v19, :cond_c

    .line 187
    const/16 v30, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v31, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v30

    move-object/from16 v3, v31

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writePageObject(Lcom/cerience/reader/pdf/Page;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V

    .line 188
    if-eqz p2, :cond_6

    .line 191
    const/16 v30, 0x0

    move-object/from16 v0, v22

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Page;->setAnnotsRef(Lcom/cerience/reader/pdf/PDFRef;)V

    .line 161
    .end local v6    # "annots":Ljava/util/Vector;
    .end local v16    # "j":I
    .end local v18    # "numAnnots":I
    .end local v19    # "numOnPage":I
    .end local v22    # "page":Lcom/cerience/reader/pdf/Page;
    :cond_6
    :goto_6
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_0

    .line 169
    .restart local v6    # "annots":Ljava/util/Vector;
    .restart local v16    # "j":I
    .restart local v18    # "numAnnots":I
    .restart local v19    # "numOnPage":I
    :cond_7
    move/from16 v0, v16

    invoke-virtual {v6, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 170
    .local v5, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDeleted()Z

    move-result v30

    if-nez v30, :cond_8

    .line 171
    add-int/lit8 v19, v19, 0x1

    .line 172
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDirty()Z

    move-result v30

    if-eqz v30, :cond_9

    .line 173
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, v27

    move-object/from16 v3, v30

    invoke-direct {v0, v5, v1, v2, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeAnnot(Lcom/cerience/reader/cpdf/PdfAnnot;Ljava/util/Vector;Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V

    .line 174
    instance-of v0, v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move/from16 v30, v0

    if-eqz v30, :cond_8

    .line 175
    check-cast v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .end local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v30

    move-object/from16 v0, v30

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    :cond_8
    :goto_7
    add-int/lit8 v16, v16, 0x1

    goto :goto_5

    .line 176
    .restart local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_9
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v30

    if-nez v30, :cond_8

    .line 178
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, v27

    move-object/from16 v3, v30

    invoke-direct {v0, v5, v1, v2, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeAnnot(Lcom/cerience/reader/cpdf/PdfAnnot;Ljava/util/Vector;Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_7

    .line 303
    .end local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v6    # "annots":Ljava/util/Vector;
    .end local v8    # "dirtyFields":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfField;>;"
    .end local v14    # "i":I
    .end local v16    # "j":I
    .end local v17    # "modifiedAnnotRefs":Ljava/util/Vector;
    .end local v18    # "numAnnots":I
    .end local v19    # "numOnPage":I
    .end local v20    # "numPages":I
    :catchall_0
    move-exception v30

    .line 304
    :goto_8
    if-eqz v12, :cond_a

    .line 306
    :try_start_4
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    .line 307
    const/4 v12, 0x0

    .line 310
    :cond_a
    :goto_9
    if-nez v25, :cond_b

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    .line 311
    :cond_b
    throw v30

    .line 193
    .restart local v6    # "annots":Ljava/util/Vector;
    .restart local v8    # "dirtyFields":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfField;>;"
    .restart local v14    # "i":I
    .restart local v16    # "j":I
    .restart local v17    # "modifiedAnnotRefs":Ljava/util/Vector;
    .restart local v18    # "numAnnots":I
    .restart local v19    # "numOnPage":I
    .restart local v20    # "numPages":I
    .restart local v22    # "page":Lcom/cerience/reader/pdf/Page;
    :cond_c
    :try_start_5
    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move/from16 v2, v19

    invoke-direct {v0, v1, v6, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter;->requiresArrayUpdate(Lcom/cerience/reader/pdf/Page;Ljava/util/Vector;I)Z

    move-result v30

    if-eqz v30, :cond_6

    .line 196
    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/pdf/Page;->getAnnotsNF()Ljava/lang/Object;

    move-result-object v21

    .line 197
    .restart local v21    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v21

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v30, v0

    if-eqz v30, :cond_e

    .line 198
    move-object/from16 v0, v21

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    move-object v7, v0

    .line 208
    .local v7, "arrayRef":Lcom/cerience/reader/pdf/PDFRef;
    :cond_d
    :goto_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v30

    invoke-direct {v0, v7, v6, v1}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeAnnotsArray(Lcom/cerience/reader/pdf/PDFRef;Ljava/util/Vector;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V

    goto/16 :goto_6

    .line 201
    .end local v7    # "arrayRef":Lcom/cerience/reader/pdf/PDFRef;
    :cond_e
    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/XRef;->getNextFreeRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v30

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v30

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v31, v0

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->getNumNewObjects()I

    move-result v31

    add-int v30, v30, v31

    move-object/from16 v0, v27

    move/from16 v1, v30

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->getRef(I)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v7

    .line 203
    .restart local v7    # "arrayRef":Lcom/cerience/reader/pdf/PDFRef;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v30

    invoke-direct {v0, v1, v7, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writePageObject(Lcom/cerience/reader/pdf/Page;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V

    .line 204
    if-eqz p2, :cond_d

    .line 205
    move-object/from16 v0, v22

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/Page;->setAnnotsRef(Lcom/cerience/reader/pdf/PDFRef;)V

    goto :goto_a

    .line 222
    .end local v6    # "annots":Ljava/util/Vector;
    .end local v7    # "arrayRef":Lcom/cerience/reader/pdf/PDFRef;
    .end local v16    # "j":I
    .end local v18    # "numAnnots":I
    .end local v19    # "numOnPage":I
    .end local v21    # "obj":Ljava/lang/Object;
    .end local v22    # "page":Lcom/cerience/reader/pdf/Page;
    .restart local v11    # "filter":Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;
    .restart local v23    # "pdfForm":Lcom/cerience/reader/cpdf/PdfForm;
    .restart local v24    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    :cond_f
    invoke-interface/range {v30 .. v30}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/cpdf/PdfField;

    .line 223
    .local v9, "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfField;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v24

    .line 224
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v31, v0

    new-instance v32, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/16 v33, 0x2

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v34

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v35

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v36, v0

    invoke-virtual/range {v36 .. v36}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v36

    move-wide/from16 v0, v36

    long-to-int v0, v0

    move/from16 v36, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v37, v0

    invoke-virtual/range {v37 .. v37}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v37

    add-int v36, v36, v37

    invoke-direct/range {v32 .. v36}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    invoke-virtual/range {v31 .. v32}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 225
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v31, v0

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfField;->write()[B

    move-result-object v32

    invoke-virtual/range {v31 .. v32}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    .line 226
    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 250
    .end local v9    # "field":Lcom/cerience/reader/cpdf/PdfField;
    .restart local v4    # "allocRefXref":Lcom/cerience/reader/pdf/XRef;
    .restart local v26    # "xfaObj":[B
    :cond_10
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfForm;->isXfaIndirect()Z

    move-result v30

    if-nez v30, :cond_1

    .line 252
    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/XRef;->getRoot()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v24

    .line 253
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    new-instance v31, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    const/16 v32, 0x2

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v33

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v34

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    move-object/from16 v35, v0

    invoke-virtual/range {v35 .. v35}, Lcom/cerience/reader/pdf/PDFDoc;->getFileSize()J

    move-result-wide v35

    move-wide/from16 v0, v35

    long-to-int v0, v0

    move/from16 v35, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v36, v0

    invoke-virtual/range {v36 .. v36}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v36

    add-int v35, v35, v36

    invoke-direct/range {v31 .. v35}, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;-><init>(IIII)V

    invoke-virtual/range {v30 .. v31}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V

    .line 254
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v30, v0

    invoke-virtual/range {v23 .. v24}, Lcom/cerience/reader/cpdf/PdfForm;->writeDocCatalog(Lcom/cerience/reader/pdf/PDFRef;)[B

    move-result-object v31

    invoke-virtual/range {v30 .. v31}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->writeBytes([B)V

    goto/16 :goto_2

    .line 282
    .end local v4    # "allocRefXref":Lcom/cerience/reader/pdf/XRef;
    .end local v11    # "filter":Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;
    .end local v24    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    .end local v26    # "xfaObj":[B
    .restart local v10    # "fileSize":I
    .restart local v15    # "infoRef":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v21    # "obj":Ljava/lang/Object;
    :cond_11
    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/XRef;->isXRefStream()Z

    move-result v30

    if-eqz v30, :cond_12

    .line 283
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v30

    add-int v30, v30, v10

    move/from16 v0, v30

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefStart:I

    .line 284
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefStart:I

    move/from16 v30, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v31, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v27

    move/from16 v2, v30

    move-object/from16 v3, v31

    invoke-direct {v0, v1, v15, v2, v3}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeXRefStream(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V

    goto/16 :goto_3

    .line 286
    :cond_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->dw:Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;

    move-object/from16 v30, v0

    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->getLength()I

    move-result v30

    add-int v30, v30, v10

    move/from16 v0, v30

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefStart:I

    .line 287
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/AnnotObjWriter;->xrefEntries:Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-object/from16 v30, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v27

    move-object/from16 v2, v30

    invoke-direct {v0, v1, v15, v2}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writeXRefTable(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_3

    .line 308
    .end local v12    # "fos":Ljava/io/FileOutputStream;
    .restart local v13    # "fos":Ljava/io/FileOutputStream;
    :catch_0
    move-exception v30

    move-object v12, v13

    .end local v13    # "fos":Ljava/io/FileOutputStream;
    .restart local v12    # "fos":Ljava/io/FileOutputStream;
    goto/16 :goto_4

    .end local v8    # "dirtyFields":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfField;>;"
    .end local v10    # "fileSize":I
    .end local v14    # "i":I
    .end local v15    # "infoRef":Lcom/cerience/reader/pdf/PDFRef;
    .end local v17    # "modifiedAnnotRefs":Ljava/util/Vector;
    .end local v20    # "numPages":I
    .end local v21    # "obj":Ljava/lang/Object;
    .end local v23    # "pdfForm":Lcom/cerience/reader/cpdf/PdfForm;
    :catch_1
    move-exception v31

    goto/16 :goto_9

    .line 303
    .end local v12    # "fos":Ljava/io/FileOutputStream;
    .restart local v8    # "dirtyFields":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfField;>;"
    .restart local v10    # "fileSize":I
    .restart local v13    # "fos":Ljava/io/FileOutputStream;
    .restart local v14    # "i":I
    .restart local v15    # "infoRef":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v17    # "modifiedAnnotRefs":Ljava/util/Vector;
    .restart local v20    # "numPages":I
    .restart local v21    # "obj":Ljava/lang/Object;
    .restart local v23    # "pdfForm":Lcom/cerience/reader/cpdf/PdfForm;
    :catchall_1
    move-exception v30

    move-object v12, v13

    .end local v13    # "fos":Ljava/io/FileOutputStream;
    .restart local v12    # "fos":Ljava/io/FileOutputStream;
    goto/16 :goto_8

    .end local v12    # "fos":Ljava/io/FileOutputStream;
    .restart local v13    # "fos":Ljava/io/FileOutputStream;
    :cond_13
    move-object v12, v13

    .end local v13    # "fos":Ljava/io/FileOutputStream;
    .restart local v12    # "fos":Ljava/io/FileOutputStream;
    goto/16 :goto_4
.end method
