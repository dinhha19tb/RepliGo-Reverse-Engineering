.class public Lcom/cerience/reader/cpdf/XfaForm;
.super Ljava/lang/Object;
.source "XfaForm.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;,
        Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    }
.end annotation


# instance fields
.field private packets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;",
            ">;"
        }
    .end annotation
.end field

.field private pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

.field private renameHeaderFooter:Z


# direct methods
.method public constructor <init>(Lcom/cerience/reader/cpdf/PdfForm;Ljava/lang/Object;)V
    .locals 27
    .param p1, "pdfFormA"    # Lcom/cerience/reader/cpdf/PdfForm;
    .param p2, "obj"    # Ljava/lang/Object;

    .prologue
    .line 86
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 87
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/cpdf/XfaForm;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    .line 88
    new-instance v24, Ljava/util/LinkedHashMap;

    invoke-direct/range {v24 .. v24}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v0, v24

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/cpdf/XfaForm;->packets:Ljava/util/Map;

    .line 99
    move-object/from16 v0, p2

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v24, v0

    if-eqz v24, :cond_5

    move-object/from16 v4, p2

    .line 100
    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    .line 101
    .local v4, "array":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v24

    move/from16 v0, v24

    if-lt v9, v0, :cond_1

    .line 156
    .end local v4    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .end local v9    # "i":I
    :cond_0
    :goto_1
    return-void

    .line 102
    .restart local v4    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v9    # "i":I
    :cond_1
    mul-int/lit8 v24, v9, 0x2

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 103
    .local v13, "obj2":Ljava/lang/Object;
    const/4 v12, 0x0

    .line 104
    .local v12, "name":Ljava/lang/String;
    instance-of v0, v13, Ljava/lang/String;

    move/from16 v24, v0

    if-eqz v24, :cond_4

    move-object v12, v13

    .line 105
    check-cast v12, Ljava/lang/String;

    .line 115
    .end local v13    # "obj2":Ljava/lang/Object;
    :cond_2
    :goto_2
    mul-int/lit8 v24, v9, 0x2

    add-int/lit8 v24, v24, 0x1

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v13

    .restart local v13    # "obj2":Ljava/lang/Object;
    instance-of v0, v13, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v24, v0

    if-eqz v24, :cond_3

    .line 116
    mul-int/lit8 v24, v9, 0x2

    add-int/lit8 v24, v24, 0x1

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 117
    .local v14, "obj3":Ljava/lang/Object;
    instance-of v0, v14, Lcom/cerience/reader/pdf/PDFStream;

    move/from16 v24, v0

    if-eqz v24, :cond_3

    .line 118
    new-instance v15, Lcom/cerience/reader/cpdf/ParseObject$ParseString;

    invoke-direct {v15, v12}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;-><init>(Ljava/lang/Object;)V

    .line 119
    .local v15, "packetName":Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    invoke-static {v14}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v17

    check-cast v17, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    .line 120
    .local v17, "packetStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    new-instance v16, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    move-object/from16 v0, v16

    invoke-direct {v0, v13}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;-><init>(Ljava/lang/Object;)V

    .line 121
    .local v16, "packetRef":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/XfaForm;->packets:Ljava/util/Map;

    move-object/from16 v24, v0

    new-instance v25, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-object/from16 v0, v25

    move-object/from16 v1, v17

    move-object/from16 v2, v16

    invoke-direct {v0, v15, v1, v2}, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;-><init>(Lcom/cerience/reader/cpdf/ParseObject$ParseString;Lcom/cerience/reader/cpdf/ParseObject$ParseStream;Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;)V

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    invoke-interface {v0, v12, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    .end local v14    # "obj3":Ljava/lang/Object;
    .end local v15    # "packetName":Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    .end local v16    # "packetRef":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    .end local v17    # "packetStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 106
    :cond_4
    instance-of v0, v13, Lcom/cerience/reader/pdf/PDFString;

    move/from16 v24, v0

    if-eqz v24, :cond_2

    .line 107
    check-cast v13, Lcom/cerience/reader/pdf/PDFString;

    .end local v13    # "obj2":Ljava/lang/Object;
    invoke-virtual {v13}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v12

    goto :goto_2

    .line 125
    .end local v4    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .end local v9    # "i":I
    .end local v12    # "name":Ljava/lang/String;
    :cond_5
    move-object/from16 v0, p2

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFStream;

    move/from16 v24, v0

    if-eqz v24, :cond_0

    .line 129
    :try_start_0
    invoke-static/range {p2 .. p2}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v17

    check-cast v17, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    .line 130
    .restart local v17    # "packetStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v5

    .line 131
    .local v5, "db":Ljavax/xml/parsers/DocumentBuilder;
    new-instance v24, Ljava/io/ByteArrayInputStream;

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->getData()[B

    move-result-object v25

    invoke-direct/range {v24 .. v25}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v0, v24

    invoke-virtual {v5, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v7

    .line 132
    .local v7, "doc":Lorg/w3c/dom/Document;
    invoke-interface {v7}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v21

    .line 133
    .local v21, "xdp":Lorg/w3c/dom/Element;
    invoke-interface/range {v21 .. v21}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v11

    .line 134
    .local v11, "kids":Lorg/w3c/dom/NodeList;
    const/4 v9, 0x0

    .restart local v9    # "i":I
    :goto_3
    invoke-interface {v11}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v24

    move/from16 v0, v24

    if-ge v9, v0, :cond_0

    .line 135
    invoke-interface {v11, v9}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v10

    .line 136
    .local v10, "kid":Lorg/w3c/dom/Node;
    instance-of v0, v10, Lorg/w3c/dom/Element;

    move/from16 v24, v0

    if-eqz v24, :cond_6

    .line 137
    move-object v0, v10

    check-cast v0, Lorg/w3c/dom/Element;

    move-object v8, v0

    .line 138
    .local v8, "el":Lorg/w3c/dom/Element;
    invoke-interface {v8}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v20

    .line 139
    .local v20, "tagName":Ljava/lang/String;
    if-eqz v20, :cond_6

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->length()I

    move-result v24

    if-lez v24, :cond_6

    .line 140
    new-instance v15, Lcom/cerience/reader/cpdf/ParseObject$ParseString;

    move-object/from16 v0, v20

    invoke-direct {v15, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;-><init>(Ljava/lang/Object;)V

    .line 141
    .restart local v15    # "packetName":Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    new-instance v23, Ljava/io/ByteArrayOutputStream;

    invoke-direct/range {v23 .. v23}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 142
    .local v23, "xmlBytes":Ljava/io/ByteArrayOutputStream;
    move-object/from16 v0, v23

    invoke-static {v8, v0}, Lcom/cerience/reader/cpdf/XfaForm;->writeNodeXml(Lorg/w3c/dom/Node;Ljava/io/OutputStream;)V

    .line 143
    new-instance v6, Lcom/cerience/reader/pdf/PDFDict;

    const/16 v24, 0x0

    move-object/from16 v0, v24

    invoke-direct {v6, v0}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 144
    .local v6, "dict":Lcom/cerience/reader/pdf/PDFDict;
    invoke-virtual/range {v23 .. v23}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v22

    .line 145
    .local v22, "xml":[B
    const-string v24, "/Length"

    new-instance v25, Ljava/lang/Integer;

    move-object/from16 v0, v22

    array-length v0, v0

    move/from16 v26, v0

    invoke-direct/range {v25 .. v26}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    invoke-virtual {v6, v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    new-instance v19, Lcom/cerience/reader/pdf/MemStream;

    const/16 v24, 0x0

    move-object/from16 v0, v22

    array-length v0, v0

    move/from16 v25, v0

    move-object/from16 v0, v19

    move-object/from16 v1, v22

    move/from16 v2, v24

    move/from16 v3, v25

    invoke-direct {v0, v1, v2, v3, v6}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    .line 147
    .local v19, "stream":Lcom/cerience/reader/pdf/MemStream;
    new-instance v18, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    invoke-direct/range {v18 .. v19}, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;-><init>(Ljava/lang/Object;)V

    .line 148
    .local v18, "pktStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/XfaForm;->packets:Ljava/util/Map;

    move-object/from16 v24, v0

    new-instance v25, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    const/16 v26, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, v18

    move-object/from16 v2, v26

    invoke-direct {v0, v15, v1, v2}, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;-><init>(Lcom/cerience/reader/cpdf/ParseObject$ParseString;Lcom/cerience/reader/cpdf/ParseObject$ParseStream;Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;)V

    move-object/from16 v0, v24

    move-object/from16 v1, v20

    move-object/from16 v2, v25

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    .end local v6    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v8    # "el":Lorg/w3c/dom/Element;
    .end local v15    # "packetName":Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    .end local v18    # "pktStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    .end local v19    # "stream":Lcom/cerience/reader/pdf/MemStream;
    .end local v20    # "tagName":Ljava/lang/String;
    .end local v22    # "xml":[B
    .end local v23    # "xmlBytes":Ljava/io/ByteArrayOutputStream;
    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_3

    .line 152
    .end local v5    # "db":Ljavax/xml/parsers/DocumentBuilder;
    .end local v7    # "doc":Lorg/w3c/dom/Document;
    .end local v9    # "i":I
    .end local v10    # "kid":Lorg/w3c/dom/Node;
    .end local v11    # "kids":Lorg/w3c/dom/NodeList;
    .end local v17    # "packetStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    .end local v21    # "xdp":Lorg/w3c/dom/Element;
    :catch_0
    move-exception v24

    goto/16 :goto_1
.end method

.method private assembleDatasetDocument()Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 481
    new-instance v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3}, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;-><init>(Lcom/cerience/reader/cpdf/XfaForm;Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;)V

    .line 482
    .local v1, "result":Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/cerience/reader/cpdf/XfaForm;->renameHeaderFooter:Z

    .line 483
    const-string v3, "preamble"

    invoke-direct {p0, v3}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v3

    iput-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->header:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    .line 484
    iget-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->header:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    if-eqz v3, :cond_2

    .line 485
    const-string v3, "postamble"

    invoke-direct {p0, v3}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v3

    iput-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->footer:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    .line 486
    iget-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->footer:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    if-eqz v3, :cond_0

    .line 487
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/cerience/reader/cpdf/XfaForm;->renameHeaderFooter:Z

    .line 494
    :cond_0
    :goto_0
    iget-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->header:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    if-eqz v3, :cond_1

    iget-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->footer:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    if-nez v3, :cond_3

    .line 495
    :cond_1
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "no XDP header or footer"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 489
    :cond_2
    const-string v3, "xdp:xdp"

    invoke-direct {p0, v3}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v3

    iput-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->header:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    .line 490
    iget-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->header:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    if-eqz v3, :cond_0

    .line 491
    const-string v3, "</xdp:xdp>"

    invoke-direct {p0, v3}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v3

    iput-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->footer:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    goto :goto_0

    .line 497
    :cond_3
    const-string v3, "datasets"

    invoke-direct {p0, v3}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v3

    iput-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->dataset:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    .line 498
    iget-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->dataset:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    if-nez v3, :cond_4

    .line 499
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "no XDP datasets"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 500
    :cond_4
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v3

    invoke-virtual {v3}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    .line 501
    .local v0, "db":Ljavax/xml/parsers/DocumentBuilder;
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    .line 502
    .local v2, "vis":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/io/InputStream;>;"
    new-instance v3, Ljava/io/ByteArrayInputStream;

    iget-object v4, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->header:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    iget-object v4, v4, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    iget-object v4, v4, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 503
    new-instance v3, Ljava/io/ByteArrayInputStream;

    iget-object v4, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->dataset:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    iget-object v4, v4, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    iget-object v4, v4, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 504
    new-instance v3, Ljava/io/ByteArrayInputStream;

    iget-object v4, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->footer:Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    iget-object v4, v4, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    iget-object v4, v4, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 505
    new-instance v3, Ljava/io/SequenceInputStream;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/SequenceInputStream;-><init>(Ljava/util/Enumeration;)V

    invoke-virtual {v0, v3}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v3

    iput-object v3, v1, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->doc:Lorg/w3c/dom/Document;

    .line 506
    return-object v1
.end method

.method private static createDataFromTemplate(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Lorg/w3c/dom/Element;)V
    .locals 8
    .param p0, "doc"    # Lorg/w3c/dom/Document;
    .param p1, "data"    # Lorg/w3c/dom/Element;
    .param p2, "template"    # Lorg/w3c/dom/Element;

    .prologue
    .line 436
    invoke-interface {p2}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v4

    .line 437
    .local v4, "kids":Lorg/w3c/dom/NodeList;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v4}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v7

    if-lt v2, v7, :cond_0

    .line 456
    return-void

    .line 438
    :cond_0
    invoke-interface {v4, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    .line 439
    .local v3, "kid":Lorg/w3c/dom/Node;
    instance-of v7, v3, Lorg/w3c/dom/Element;

    if-eqz v7, :cond_3

    move-object v1, v3

    .line 440
    check-cast v1, Lorg/w3c/dom/Element;

    .line 441
    .local v1, "el":Lorg/w3c/dom/Element;
    invoke-interface {v1}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v6

    .line 442
    .local v6, "tagName":Ljava/lang/String;
    const-string v7, "field"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "subform"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 443
    :cond_1
    const-string v7, "name"

    invoke-interface {v1, v7}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 445
    .local v5, "name":Ljava/lang/String;
    move-object v0, p1

    .line 446
    .local v0, "dataEl":Lorg/w3c/dom/Element;
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_2

    .line 447
    invoke-interface {p0, v5}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 448
    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 450
    :cond_2
    const-string v7, "subform"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 451
    invoke-static {p0, v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->createDataFromTemplate(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Lorg/w3c/dom/Element;)V

    .line 437
    .end local v0    # "dataEl":Lorg/w3c/dom/Element;
    .end local v1    # "el":Lorg/w3c/dom/Element;
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "tagName":Ljava/lang/String;
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private createDataset(Ljava/io/DataOutputStream;Ljava/util/List;Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 23
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p3, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/DataOutputStream;",
            "Ljava/util/List",
            "<",
            "Landroid/util/Pair",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;>;",
            "Lcom/cerience/reader/pdf/PDFRef;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 376
    .local p2, "fields":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Lcom/cerience/reader/cpdf/PdfField;>;>;"
    const/16 v18, 0x0

    move/from16 v0, v18

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/cpdf/XfaForm;->renameHeaderFooter:Z

    .line 377
    const/4 v9, 0x0

    .line 378
    .local v9, "footer":Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    const-string v18, "preamble"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v10

    .line 379
    .local v10, "header":Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    if-eqz v10, :cond_2

    .line 380
    const-string v18, "postamble"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v9

    .line 381
    if-eqz v9, :cond_0

    .line 382
    const/16 v18, 0x1

    move/from16 v0, v18

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/cpdf/XfaForm;->renameHeaderFooter:Z

    .line 389
    :cond_0
    :goto_0
    if-eqz v10, :cond_1

    if-nez v9, :cond_3

    .line 390
    :cond_1
    new-instance v18, Ljava/lang/Exception;

    const-string v19, "no XDP header or footer"

    invoke-direct/range {v18 .. v19}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v18

    .line 384
    :cond_2
    const-string v18, "xdp:xdp"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v10

    .line 385
    if-eqz v10, :cond_0

    .line 386
    const-string v18, "</xdp:xdp>"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v9

    goto :goto_0

    .line 392
    :cond_3
    const-string v18, "template"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v11

    .line 393
    .local v11, "template":Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    if-nez v11, :cond_4

    .line 394
    new-instance v18, Ljava/lang/Exception;

    const-string v19, "no XDP template"

    invoke-direct/range {v18 .. v19}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v18

    .line 396
    :cond_4
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v6

    .line 397
    .local v6, "db":Ljavax/xml/parsers/DocumentBuilder;
    new-instance v14, Ljava/util/Vector;

    invoke-direct {v14}, Ljava/util/Vector;-><init>()V

    .line 398
    .local v14, "vis":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/io/InputStream;>;"
    new-instance v18, Ljava/io/ByteArrayInputStream;

    iget-object v0, v10, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 399
    new-instance v18, Ljava/io/ByteArrayInputStream;

    iget-object v0, v11, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 400
    new-instance v18, Ljava/io/ByteArrayInputStream;

    iget-object v0, v9, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 401
    new-instance v18, Ljava/io/SequenceInputStream;

    invoke-virtual {v14}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Ljava/io/SequenceInputStream;-><init>(Ljava/util/Enumeration;)V

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v7

    .line 402
    .local v7, "doc":Lorg/w3c/dom/Document;
    invoke-interface {v7}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v15

    .line 403
    .local v15, "xdp":Lorg/w3c/dom/Element;
    const/4 v12, 0x0

    .line 404
    .local v12, "templateEl":Lorg/w3c/dom/Element;
    const-string v18, "template"

    move-object/from16 v0, v18

    invoke-interface {v15, v0}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v13

    .line 405
    .local v13, "templates":Lorg/w3c/dom/NodeList;
    if-eqz v13, :cond_5

    invoke-interface {v13}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v18

    if-lez v18, :cond_5

    .line 406
    const/16 v18, 0x0

    move/from16 v0, v18

    invoke-interface {v13, v0}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v12

    .end local v12    # "templateEl":Lorg/w3c/dom/Element;
    check-cast v12, Lorg/w3c/dom/Element;

    .line 407
    .restart local v12    # "templateEl":Lorg/w3c/dom/Element;
    :cond_5
    if-nez v12, :cond_6

    .line 408
    new-instance v18, Ljava/lang/Exception;

    const-string v19, "did not find XDB template"

    invoke-direct/range {v18 .. v19}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v18

    .line 410
    :cond_6
    const-string v18, "http://www.xfa.org/schema/xfa-data/1.0/"

    const-string v19, "xfa:datasets"

    move-object/from16 v0, v18

    move-object/from16 v1, v19

    invoke-interface {v7, v0, v1}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v5

    .line 413
    .local v5, "datasetsEl":Lorg/w3c/dom/Element;
    invoke-interface {v15, v5}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 414
    const-string v18, "xfa:data"

    move-object/from16 v0, v18

    invoke-interface {v7, v0}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 415
    .local v3, "dataEl":Lorg/w3c/dom/Element;
    invoke-interface {v5, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 417
    invoke-static {v7, v3, v12}, Lcom/cerience/reader/cpdf/XfaForm;->createDataFromTemplate(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Lorg/w3c/dom/Element;)V

    .line 419
    move-object/from16 v0, p2

    invoke-static {v7, v3, v0}, Lcom/cerience/reader/cpdf/XfaForm;->updateFieldValues(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/util/List;)V

    .line 422
    new-instance v16, Ljava/io/ByteArrayOutputStream;

    invoke-direct/range {v16 .. v16}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 423
    .local v16, "xfrmBytes":Ljava/io/ByteArrayOutputStream;
    move-object/from16 v0, v16

    invoke-static {v5, v0}, Lcom/cerience/reader/cpdf/XfaForm;->writeNodeXml(Lorg/w3c/dom/Node;Ljava/io/OutputStream;)V

    .line 424
    invoke-virtual/range {v16 .. v16}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v17

    .line 425
    .local v17, "xfrmBytesArray":[B
    invoke-static/range {v17 .. v17}, Lcom/cerience/reader/cpdf/PdfUtils;->deflate([B)[B

    move-result-object v17

    .line 427
    new-instance v4, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    const/16 v18, 0x0

    move-object/from16 v0, v18

    invoke-direct {v4, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;-><init>(Ljava/lang/Object;)V

    .line 428
    .local v4, "datasetStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    iget-object v0, v4, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    move-object/from16 v18, v0

    const-string v19, "/Length"

    new-instance v20, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;

    move-object/from16 v0, v17

    array-length v0, v0

    move/from16 v21, v0

    move/from16 v0, v21

    int-to-long v0, v0

    move-wide/from16 v21, v0

    invoke-direct/range {v20 .. v22}, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;-><init>(J)V

    invoke-virtual/range {v18 .. v20}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 429
    iget-object v0, v4, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    move-object/from16 v18, v0

    const-string v19, "/Filter"

    new-instance v20, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v21, "/FlateDecode"

    invoke-direct/range {v20 .. v21}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    invoke-virtual/range {v18 .. v20}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 430
    move-object/from16 v0, v17

    iput-object v0, v4, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    .line 431
    new-instance v8, Lcom/cerience/reader/cpdf/EncryptionContext;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/XfaForm;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/cpdf/PdfForm;->getAcroFormDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v18

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v19

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v20

    move-object/from16 v0, v18

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-direct {v8, v0, v1, v2}, Lcom/cerience/reader/cpdf/EncryptionContext;-><init>(Lcom/cerience/reader/pdf/XRef;II)V

    .line 432
    .local v8, "ec":Lcom/cerience/reader/cpdf/EncryptionContext;
    new-instance v18, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    move-object/from16 v0, v18

    move-object/from16 v1, p3

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;-><init>(Ljava/lang/Object;)V

    move-object/from16 v0, v18

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v8, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->writePdfDefine(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 433
    return-void
.end method

.method private static extractBasename(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x1

    .line 332
    const/4 v4, 0x0

    .line 333
    .local v4, "result":Ljava/lang/String;
    const-string v5, "\\."

    invoke-virtual {p0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 334
    .local v3, "parts":[Ljava/lang/String;
    const/4 v0, 0x0

    .line 335
    .local v0, "lastName":Ljava/lang/String;
    array-length v5, v3

    if-le v5, v6, :cond_0

    .line 336
    array-length v5, v3

    add-int/lit8 v5, v5, -0x1

    aget-object v0, v3, v5

    .line 339
    :goto_0
    const-string v5, "(.+)\\[[0-9]+\\]$"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 340
    .local v2, "p":Ljava/util/regex/Pattern;
    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 341
    .local v1, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 342
    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    .line 345
    :goto_1
    return-object v4

    .line 338
    .end local v1    # "m":Ljava/util/regex/Matcher;
    .end local v2    # "p":Ljava/util/regex/Pattern;
    :cond_0
    move-object v0, p0

    goto :goto_0

    .line 344
    .restart local v1    # "m":Ljava/util/regex/Matcher;
    .restart local v2    # "p":Ljava/util/regex/Pattern;
    :cond_1
    move-object v4, v0

    goto :goto_1
.end method

.method private static fillNodeMap(Lorg/w3c/dom/Node;Ljava/lang/String;Ljava/util/Map;)V
    .locals 6
    .param p0, "node"    # Lorg/w3c/dom/Node;
    .param p1, "curName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/w3c/dom/Node;",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lorg/w3c/dom/Node;",
            ">;>;)V"
        }
    .end annotation

    .prologue
    .line 307
    .local p2, "nodeMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Lorg/w3c/dom/Node;>;>;"
    if-nez p0, :cond_1

    .line 329
    :cond_0
    return-void

    .line 309
    :cond_1
    invoke-interface {p0}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v3

    .line 310
    .local v3, "kids":Lorg/w3c/dom/NodeList;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-interface {v3}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v5

    if-ge v1, v5, :cond_0

    .line 311
    invoke-interface {v3, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    .line 312
    .local v2, "kid":Lorg/w3c/dom/Node;
    instance-of v5, v2, Lorg/w3c/dom/Element;

    if-eqz v5, :cond_4

    .line 314
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 315
    .local v0, "buf":Ljava/lang/StringBuffer;
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 316
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    .line 317
    const-string v5, "."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    move-object v5, v2

    .line 318
    check-cast v5, Lorg/w3c/dom/Element;

    invoke-interface {v5}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 320
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 321
    .local v4, "nodeList":Ljava/util/List;, "Ljava/util/List<Lorg/w3c/dom/Node;>;"
    if-nez v4, :cond_3

    .line 322
    new-instance v4, Ljava/util/ArrayList;

    .end local v4    # "nodeList":Ljava/util/List;, "Ljava/util/List<Lorg/w3c/dom/Node;>;"
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 323
    .restart local v4    # "nodeList":Ljava/util/List;, "Ljava/util/List<Lorg/w3c/dom/Node;>;"
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    :cond_3
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 326
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5, p2}, Lcom/cerience/reader/cpdf/XfaForm;->fillNodeMap(Lorg/w3c/dom/Node;Ljava/lang/String;Ljava/util/Map;)V

    .line 310
    .end local v0    # "buf":Ljava/lang/StringBuffer;
    .end local v4    # "nodeList":Ljava/util/List;, "Ljava/util/List<Lorg/w3c/dom/Node;>;"
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private static findChildElementNamed(Lorg/w3c/dom/Element;Ljava/lang/String;I)Lorg/w3c/dom/Element;
    .locals 6
    .param p0, "el"    # Lorg/w3c/dom/Element;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "maxDepth"    # I

    .prologue
    .line 537
    invoke-interface {p0}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v3

    .line 538
    .local v3, "kids":Lorg/w3c/dom/NodeList;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {v3}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v5

    if-lt v0, v5, :cond_1

    .line 549
    const/4 v2, 0x0

    :cond_0
    :goto_1
    return-object v2

    .line 539
    :cond_1
    invoke-interface {v3, v0}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v1

    .line 540
    .local v1, "kid":Lorg/w3c/dom/Node;
    instance-of v5, v1, Lorg/w3c/dom/Element;

    if-eqz v5, :cond_3

    move-object v2, v1

    .line 541
    check-cast v2, Lorg/w3c/dom/Element;

    .line 542
    .local v2, "kidEl":Lorg/w3c/dom/Element;
    invoke-interface {p0}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v4

    .line 543
    .local v4, "tagName":Ljava/lang/String;
    if-eqz v4, :cond_2

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 545
    :cond_2
    const/4 v5, 0x1

    if-le p2, v5, :cond_3

    .line 546
    add-int/lit8 p2, p2, -0x1

    invoke-static {v2, p1, p2}, Lcom/cerience/reader/cpdf/XfaForm;->findChildElementNamed(Lorg/w3c/dom/Element;Ljava/lang/String;I)Lorg/w3c/dom/Element;

    move-result-object v2

    goto :goto_1

    .line 538
    .end local v2    # "kidEl":Lorg/w3c/dom/Element;
    .end local v4    # "tagName":Ljava/lang/String;
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static findElementWithFieldAttr(Lorg/w3c/dom/Node;Ljava/lang/String;)Lorg/w3c/dom/Node;
    .locals 6
    .param p0, "node"    # Lorg/w3c/dom/Node;
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 357
    invoke-interface {p0}, Lorg/w3c/dom/Node;->hasAttributes()Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v0, p0

    .line 358
    check-cast v0, Lorg/w3c/dom/Element;

    .line 359
    .local v0, "el":Lorg/w3c/dom/Element;
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->hasAttribute(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 371
    .end local v0    # "el":Lorg/w3c/dom/Element;
    .end local p0    # "node":Lorg/w3c/dom/Node;
    :goto_0
    return-object p0

    .line 362
    .restart local p0    # "node":Lorg/w3c/dom/Node;
    :cond_0
    invoke-interface {p0}, Lorg/w3c/dom/Node;->hasChildNodes()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 363
    invoke-interface {p0}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v4

    .line 364
    .local v4, "kids":Lorg/w3c/dom/NodeList;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    invoke-interface {v4}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v5

    if-lt v2, v5, :cond_2

    .line 371
    .end local v2    # "i":I
    .end local v4    # "kids":Lorg/w3c/dom/NodeList;
    :cond_1
    const/4 p0, 0x0

    goto :goto_0

    .line 365
    .restart local v2    # "i":I
    .restart local v4    # "kids":Lorg/w3c/dom/NodeList;
    :cond_2
    invoke-interface {v4, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    .line 366
    .local v3, "kid":Lorg/w3c/dom/Node;
    invoke-static {v3, p1}, Lcom/cerience/reader/cpdf/XfaForm;->findElementWithFieldAttr(Lorg/w3c/dom/Node;Ljava/lang/String;)Lorg/w3c/dom/Node;

    move-result-object v1

    .line 367
    .local v1, "found":Lorg/w3c/dom/Node;
    if-eqz v1, :cond_3

    move-object p0, v1

    .line 368
    goto :goto_0

    .line 364
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method private findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 168
    iget-object v1, p0, Lcom/cerience/reader/cpdf/XfaForm;->packets:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    .line 169
    .local v0, "result":Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    return-object v0
.end method

.method private static getFieldIndex(Lcom/cerience/reader/cpdf/PdfField;)I
    .locals 3
    .param p0, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 350
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getPartialName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\[|\\]"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 351
    .local v0, "parts":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 352
    const/4 v1, 0x1

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 353
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private static makeFakeXmlStream(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/PDFStream;
    .locals 22
    .param p0, "array"    # Lcom/cerience/reader/pdf/PDFArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 553
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v5

    .line 554
    .local v5, "db":Ljavax/xml/parsers/DocumentBuilder;
    new-instance v16, Ljava/util/Vector;

    invoke-direct/range {v16 .. v16}, Ljava/util/Vector;-><init>()V

    .line 555
    .local v16, "vis":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/io/InputStream;>;"
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v19

    move/from16 v0, v19

    if-lt v7, v0, :cond_0

    .line 572
    new-instance v18, Ljava/io/SequenceInputStream;

    invoke-virtual/range {v16 .. v16}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Ljava/io/SequenceInputStream;-><init>(Ljava/util/Enumeration;)V

    .line 573
    .local v18, "xmlIn":Ljava/io/InputStream;
    new-instance v17, Ljava/io/ByteArrayOutputStream;

    invoke-direct/range {v17 .. v17}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 574
    .local v17, "xmlBytes":Ljava/io/ByteArrayOutputStream;
    const/16 v19, 0x400

    move/from16 v0, v19

    new-array v3, v0, [B

    .line 575
    .local v3, "buf":[B
    const/4 v4, 0x0

    .local v4, "c":I
    :goto_1
    const/16 v19, 0x0

    array-length v0, v3

    move/from16 v20, v0

    move-object/from16 v0, v18

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-virtual {v0, v3, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    if-gtz v4, :cond_4

    .line 576
    new-instance v6, Lcom/cerience/reader/pdf/PDFDict;

    const/16 v19, 0x0

    move-object/from16 v0, v19

    invoke-direct {v6, v0}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 577
    .local v6, "dict":Lcom/cerience/reader/pdf/PDFDict;
    invoke-virtual/range {v17 .. v17}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v14

    .line 578
    .local v14, "result":[B
    const-string v19, "/Length"

    new-instance v20, Ljava/lang/Integer;

    array-length v0, v14

    move/from16 v21, v0

    invoke-direct/range {v20 .. v21}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v6, v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 579
    new-instance v15, Lcom/cerience/reader/pdf/MemStream;

    const/16 v19, 0x0

    array-length v0, v14

    move/from16 v20, v0

    move/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v15, v14, v0, v1, v6}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    .line 580
    .local v15, "stream":Lcom/cerience/reader/pdf/MemStream;
    return-object v15

    .line 556
    .end local v3    # "buf":[B
    .end local v4    # "c":I
    .end local v6    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v14    # "result":[B
    .end local v15    # "stream":Lcom/cerience/reader/pdf/MemStream;
    .end local v17    # "xmlBytes":Ljava/io/ByteArrayOutputStream;
    .end local v18    # "xmlIn":Ljava/io/InputStream;
    :cond_0
    mul-int/lit8 v19, v7, 0x2

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 557
    .local v9, "obj2":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 558
    .local v8, "name":Ljava/lang/String;
    instance-of v0, v9, Ljava/lang/String;

    move/from16 v19, v0

    if-eqz v19, :cond_3

    move-object v8, v9

    .line 559
    check-cast v8, Ljava/lang/String;

    .line 562
    .end local v9    # "obj2":Ljava/lang/Object;
    :cond_1
    :goto_2
    mul-int/lit8 v19, v7, 0x2

    add-int/lit8 v19, v19, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v9

    .restart local v9    # "obj2":Ljava/lang/Object;
    instance-of v0, v9, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v19, v0

    if-eqz v19, :cond_2

    .line 563
    mul-int/lit8 v19, v7, 0x2

    add-int/lit8 v19, v19, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 564
    .local v10, "obj3":Ljava/lang/Object;
    instance-of v0, v10, Lcom/cerience/reader/pdf/PDFStream;

    move/from16 v19, v0

    if-eqz v19, :cond_2

    .line 565
    new-instance v11, Lcom/cerience/reader/cpdf/ParseObject$ParseString;

    invoke-direct {v11, v8}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;-><init>(Ljava/lang/Object;)V

    .line 566
    .local v11, "packetName":Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    invoke-static {v10}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v13

    check-cast v13, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    .line 567
    .local v13, "packetStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    new-instance v12, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    invoke-direct {v12, v9}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;-><init>(Ljava/lang/Object;)V

    .line 568
    .local v12, "packetRef":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    new-instance v19, Ljava/io/ByteArrayInputStream;

    iget-object v0, v13, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    move-object/from16 v20, v0

    invoke-direct/range {v19 .. v20}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 555
    .end local v10    # "obj3":Ljava/lang/Object;
    .end local v11    # "packetName":Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    .end local v12    # "packetRef":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    .end local v13    # "packetStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 560
    :cond_3
    instance-of v0, v9, Lcom/cerience/reader/pdf/PDFString;

    move/from16 v19, v0

    if-eqz v19, :cond_1

    .line 561
    check-cast v9, Lcom/cerience/reader/pdf/PDFString;

    .end local v9    # "obj2":Ljava/lang/Object;
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    .line 575
    .end local v8    # "name":Ljava/lang/String;
    .restart local v3    # "buf":[B
    .restart local v4    # "c":I
    .restart local v17    # "xmlBytes":Ljava/io/ByteArrayOutputStream;
    .restart local v18    # "xmlIn":Ljava/io/InputStream;
    :cond_4
    const/16 v19, 0x0

    move-object/from16 v0, v17

    move/from16 v1, v19

    invoke-virtual {v0, v3, v1, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto/16 :goto_1
.end method

.method private rewriteDataset(Ljava/io/DataOutputStream;Ljava/util/List;)V
    .locals 24
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/DataOutputStream;",
            "Ljava/util/List",
            "<",
            "Landroid/util/Pair",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 195
    .local p2, "dirtyFields":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Lcom/cerience/reader/cpdf/PdfField;>;>;"
    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/cpdf/XfaForm;->renameHeaderFooter:Z

    .line 196
    const/4 v13, 0x0

    .line 197
    .local v13, "footer":Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    const-string v19, "preamble"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v14

    .line 198
    .local v14, "header":Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    if-eqz v14, :cond_2

    .line 199
    const-string v19, "postamble"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v13

    .line 200
    if-eqz v13, :cond_0

    .line 201
    const/16 v19, 0x1

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/cpdf/XfaForm;->renameHeaderFooter:Z

    .line 208
    :cond_0
    :goto_0
    if-eqz v14, :cond_1

    if-nez v13, :cond_3

    .line 209
    :cond_1
    new-instance v19, Ljava/lang/Exception;

    const-string v20, "no XDP header or footer"

    invoke-direct/range {v19 .. v20}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v19

    .line 203
    :cond_2
    const-string v19, "xdp:xdp"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v14

    .line 204
    if-eqz v14, :cond_0

    .line 205
    const-string v19, "</xdp:xdp>"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v13

    goto :goto_0

    .line 211
    :cond_3
    const-string v19, "datasets"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v6

    .line 212
    .local v6, "datasetPacket":Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    if-nez v6, :cond_4

    .line 213
    new-instance v19, Ljava/lang/Exception;

    const-string v20, "no XDP datasets"

    invoke-direct/range {v19 .. v20}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v19

    .line 215
    :cond_4
    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v9

    .line 216
    .local v9, "db":Ljavax/xml/parsers/DocumentBuilder;
    new-instance v15, Ljava/util/Vector;

    invoke-direct {v15}, Ljava/util/Vector;-><init>()V

    .line 217
    .local v15, "vis":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/io/InputStream;>;"
    new-instance v19, Ljava/io/ByteArrayInputStream;

    iget-object v0, v14, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    move-object/from16 v20, v0

    invoke-direct/range {v19 .. v20}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 218
    new-instance v19, Ljava/io/ByteArrayInputStream;

    iget-object v0, v6, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    move-object/from16 v20, v0

    invoke-direct/range {v19 .. v20}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 219
    new-instance v19, Ljava/io/ByteArrayInputStream;

    iget-object v0, v13, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->stream:Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    move-object/from16 v20, v0

    invoke-direct/range {v19 .. v20}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 220
    new-instance v19, Ljava/io/SequenceInputStream;

    invoke-virtual {v15}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v20

    invoke-direct/range {v19 .. v20}, Ljava/io/SequenceInputStream;-><init>(Ljava/util/Enumeration;)V

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v10

    .line 221
    .local v10, "doc":Lorg/w3c/dom/Document;
    invoke-interface {v10}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v16

    .line 222
    .local v16, "xdp":Lorg/w3c/dom/Element;
    const/4 v5, 0x0

    .line 223
    .local v5, "datasetNode":Lorg/w3c/dom/Node;
    const-string v19, "xfa:datasets"

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v8

    .line 224
    .local v8, "datasets":Lorg/w3c/dom/NodeList;
    if-eqz v8, :cond_5

    invoke-interface {v8}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v19

    if-lez v19, :cond_5

    .line 225
    const/16 v19, 0x0

    move/from16 v0, v19

    invoke-interface {v8, v0}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    .line 226
    move-object v0, v5

    check-cast v0, Lorg/w3c/dom/Element;

    move-object/from16 v19, v0

    const-string v20, "xfa:data"

    invoke-interface/range {v19 .. v20}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v4

    .line 227
    .local v4, "dataNodes":Lorg/w3c/dom/NodeList;
    if-eqz v4, :cond_5

    invoke-interface {v4}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v19

    if-lez v19, :cond_5

    .line 228
    const/16 v19, 0x0

    move/from16 v0, v19

    invoke-interface {v4, v0}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    .line 229
    .local v3, "data":Lorg/w3c/dom/Node;
    if-eqz v3, :cond_5

    .line 231
    check-cast v3, Lorg/w3c/dom/Element;

    .end local v3    # "data":Lorg/w3c/dom/Node;
    move-object/from16 v0, p2

    invoke-static {v10, v3, v0}, Lcom/cerience/reader/cpdf/XfaForm;->updateFieldValues(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/util/List;)V

    .line 237
    .end local v4    # "dataNodes":Lorg/w3c/dom/NodeList;
    :cond_5
    new-instance v17, Ljava/io/ByteArrayOutputStream;

    invoke-direct/range {v17 .. v17}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 238
    .local v17, "xfrmBytes":Ljava/io/ByteArrayOutputStream;
    move-object/from16 v0, v17

    invoke-static {v5, v0}, Lcom/cerience/reader/cpdf/XfaForm;->writeNodeXml(Lorg/w3c/dom/Node;Ljava/io/OutputStream;)V

    .line 239
    invoke-virtual/range {v17 .. v17}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v18

    .line 240
    .local v18, "xfrmBytesArray":[B
    invoke-static/range {v18 .. v18}, Lcom/cerience/reader/cpdf/PdfUtils;->deflate([B)[B

    move-result-object v18

    .line 242
    new-instance v11, Lcom/cerience/reader/cpdf/EncryptionContext;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/XfaForm;->pdfForm:Lcom/cerience/reader/cpdf/PdfForm;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfForm;->getAcroFormDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v19

    .line 243
    iget-object v0, v6, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->streamRef:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->getNum()I

    move-result v20

    iget-object v0, v6, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->streamRef:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->getGen()I

    move-result v21

    .line 242
    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-direct {v11, v0, v1, v2}, Lcom/cerience/reader/cpdf/EncryptionContext;-><init>(Lcom/cerience/reader/pdf/XRef;II)V

    .line 244
    .local v11, "ec":Lcom/cerience/reader/cpdf/EncryptionContext;
    new-instance v7, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    const/16 v19, 0x0

    move-object/from16 v0, v19

    invoke-direct {v7, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;-><init>(Ljava/lang/Object;)V

    .line 245
    .local v7, "datasetStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    iget-object v0, v7, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    move-object/from16 v19, v0

    const-string v20, "/Length"

    new-instance v21, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;

    move-object/from16 v0, v18

    array-length v0, v0

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-long v0, v0

    move-wide/from16 v22, v0

    invoke-direct/range {v21 .. v23}, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;-><init>(J)V

    invoke-virtual/range {v19 .. v21}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 246
    iget-object v0, v7, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    move-object/from16 v19, v0

    const-string v20, "/Filter"

    new-instance v21, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v22, "/FlateDecode"

    invoke-direct/range {v21 .. v22}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    invoke-virtual/range {v19 .. v21}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 247
    move-object/from16 v0, v18

    iput-object v0, v7, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    .line 248
    iget-object v0, v6, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->streamRef:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v11, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->writePdfDefine(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;Lcom/cerience/reader/cpdf/ParseObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 254
    return-void

    .line 250
    .end local v5    # "datasetNode":Lorg/w3c/dom/Node;
    .end local v7    # "datasetStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    .end local v8    # "datasets":Lorg/w3c/dom/NodeList;
    .end local v9    # "db":Ljavax/xml/parsers/DocumentBuilder;
    .end local v10    # "doc":Lorg/w3c/dom/Document;
    .end local v11    # "ec":Lcom/cerience/reader/cpdf/EncryptionContext;
    .end local v15    # "vis":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/io/InputStream;>;"
    .end local v16    # "xdp":Lorg/w3c/dom/Element;
    .end local v17    # "xfrmBytes":Ljava/io/ByteArrayOutputStream;
    .end local v18    # "xfrmBytesArray":[B
    :catch_0
    move-exception v12

    .line 252
    .local v12, "ex":Ljava/lang/Exception;
    throw v12
.end method

.method private static translateFieldNames(Ljava/lang/Iterable;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;)",
            "Ljava/util/List",
            "<",
            "Landroid/util/Pair",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 185
    .local p0, "fields":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Lcom/cerience/reader/cpdf/PdfField;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 186
    .local v2, "result":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Lcom/cerience/reader/cpdf/PdfField;>;>;"
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    .line 190
    return-object v2

    .line 186
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField;

    .line 187
    .local v0, "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->fullyQualifiedName()Ljava/lang/String;

    move-result-object v1

    .line 188
    .local v1, "fieldName":Ljava/lang/String;
    new-instance v4, Landroid/util/Pair;

    invoke-direct {v4, v1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method private static updateFieldValues(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/util/List;)V
    .locals 13
    .param p0, "doc"    # Lorg/w3c/dom/Document;
    .param p1, "data"    # Lorg/w3c/dom/Element;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/w3c/dom/Document;",
            "Lorg/w3c/dom/Element;",
            "Ljava/util/List",
            "<",
            "Landroid/util/Pair",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;>;)V"
        }
    .end annotation

    .prologue
    .local p2, "dirtyFields":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Lcom/cerience/reader/cpdf/PdfField;>;>;"
    const/4 v12, 0x1

    const/4 v11, 0x0

    .line 272
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 273
    .local v7, "nodeMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Lorg/w3c/dom/Node;>;>;"
    const-string v8, ""

    invoke-static {p1, v8, v7}, Lcom/cerience/reader/cpdf/XfaForm;->fillNodeMap(Lorg/w3c/dom/Node;Ljava/lang/String;Ljava/util/Map;)V

    .line 275
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_0
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_1

    .line 304
    return-void

    .line 275
    :cond_1
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 276
    .local v3, "entry":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Lcom/cerience/reader/cpdf/PdfField;>;"
    const/4 v4, 0x0

    .line 277
    .local v4, "findNode":Lorg/w3c/dom/Node;
    iget-object v8, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 278
    .local v2, "dataNodes":Ljava/util/List;, "Ljava/util/List<Lorg/w3c/dom/Node;>;"
    if-eqz v2, :cond_2

    .line 279
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ne v8, v12, :cond_4

    .line 280
    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .end local v4    # "findNode":Lorg/w3c/dom/Node;
    check-cast v4, Lorg/w3c/dom/Node;

    .line 287
    .restart local v4    # "findNode":Lorg/w3c/dom/Node;
    :cond_2
    :goto_1
    if-nez v4, :cond_3

    .line 289
    iget-object v8, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lcom/cerience/reader/cpdf/XfaForm;->extractBasename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 290
    .local v1, "baseName":Ljava/lang/String;
    invoke-interface {p1, v1}, Lorg/w3c/dom/Element;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v6

    .line 291
    .local v6, "nodeList":Lorg/w3c/dom/NodeList;
    if-eqz v6, :cond_3

    invoke-interface {v6}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v8

    if-ne v8, v12, :cond_3

    .line 292
    invoke-interface {v6, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    .line 295
    .end local v1    # "baseName":Ljava/lang/String;
    .end local v6    # "nodeList":Lorg/w3c/dom/NodeList;
    :cond_3
    if-eqz v4, :cond_5

    .line 296
    iget-object v8, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v8, p0, v4}, Lcom/cerience/reader/cpdf/PdfField;->updateXfaNode(Lorg/w3c/dom/Document;Lorg/w3c/dom/Node;)V

    goto :goto_0

    .line 282
    :cond_4
    iget-object v8, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Lcom/cerience/reader/cpdf/PdfField;

    invoke-static {v8}, Lcom/cerience/reader/cpdf/XfaForm;->getFieldIndex(Lcom/cerience/reader/cpdf/PdfField;)I

    move-result v5

    .line 283
    .local v5, "index":I
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_2

    .line 284
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .end local v4    # "findNode":Lorg/w3c/dom/Node;
    check-cast v4, Lorg/w3c/dom/Node;

    .restart local v4    # "findNode":Lorg/w3c/dom/Node;
    goto :goto_1

    .line 299
    .end local v5    # "index":I
    :cond_5
    iget-object v8, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    invoke-static {p1, v8}, Lcom/cerience/reader/cpdf/XfaForm;->findElementWithFieldAttr(Lorg/w3c/dom/Node;Ljava/lang/String;)Lorg/w3c/dom/Node;

    move-result-object v0

    .line 300
    .local v0, "attrNode":Lorg/w3c/dom/Node;
    if-eqz v0, :cond_0

    .line 301
    iget-object v8, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Lcom/cerience/reader/cpdf/PdfField;

    check-cast v0, Lorg/w3c/dom/Element;

    .end local v0    # "attrNode":Lorg/w3c/dom/Node;
    iget-object v9, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, p0, v0, v9}, Lcom/cerience/reader/cpdf/PdfField;->updateXfaAttribute(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/lang/String;)V

    goto :goto_0
.end method

.method private walkFieldNames(Lorg/w3c/dom/Element;Ljava/lang/String;Ljava/util/Set;Ljava/util/Map;)V
    .locals 8
    .param p1, "el"    # Lorg/w3c/dom/Element;
    .param p2, "curName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/w3c/dom/Element;",
            "Ljava/lang/String;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 510
    .local p3, "names":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p4, "nameCounts":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {p1}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v5

    .line 511
    .local v5, "tagName":Ljava/lang/String;
    const/4 v4, 0x0

    .line 512
    .local v4, "nextName":Ljava/lang/String;
    if-eqz v5, :cond_0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    .line 515
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_1

    .line 516
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 522
    :cond_0
    :goto_0
    invoke-interface {p3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 524
    invoke-interface {p4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 525
    .local v0, "count":Ljava/lang/Integer;
    if-nez v0, :cond_2

    const/4 v6, 0x1

    :goto_1
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    invoke-interface {p1}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v3

    .line 528
    .local v3, "kids":Lorg/w3c/dom/NodeList;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    invoke-interface {v3}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v6

    if-lt v1, v6, :cond_3

    .line 534
    return-void

    .line 518
    .end local v0    # "count":Ljava/lang/Integer;
    .end local v1    # "i":I
    .end local v3    # "kids":Lorg/w3c/dom/NodeList;
    :cond_1
    move-object v4, v5

    goto :goto_0

    .line 525
    .restart local v0    # "count":Ljava/lang/Integer;
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 529
    .restart local v1    # "i":I
    .restart local v3    # "kids":Lorg/w3c/dom/NodeList;
    :cond_3
    invoke-interface {v3, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    .line 530
    .local v2, "kid":Lorg/w3c/dom/Node;
    instance-of v6, v2, Lorg/w3c/dom/Element;

    if-eqz v6, :cond_4

    .line 531
    check-cast v2, Lorg/w3c/dom/Element;

    .end local v2    # "kid":Lorg/w3c/dom/Node;
    invoke-direct {p0, v2, v4, p3, p4}, Lcom/cerience/reader/cpdf/XfaForm;->walkFieldNames(Lorg/w3c/dom/Element;Ljava/lang/String;Ljava/util/Set;Ljava/util/Map;)V

    .line 528
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static writeNodeXml(Lorg/w3c/dom/Node;Ljava/io/OutputStream;)V
    .locals 6
    .param p0, "node"    # Lorg/w3c/dom/Node;
    .param p1, "outStream"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 257
    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object v1

    .line 258
    .local v1, "factory":Ljavax/xml/transform/TransformerFactory;
    invoke-virtual {v1}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object v3

    .line 259
    .local v3, "transformer":Ljavax/xml/transform/Transformer;
    new-instance v2, Ljava/util/Properties;

    invoke-direct {v2}, Ljava/util/Properties;-><init>()V

    .line 260
    .local v2, "outFormat":Ljava/util/Properties;
    const-string v4, "indent"

    const-string v5, "yes"

    invoke-virtual {v2, v4, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 261
    const-string v4, "method"

    const-string v5, "xml"

    invoke-virtual {v2, v4, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 262
    const-string v4, "omit-xml-declaration"

    const-string v5, "yes"

    invoke-virtual {v2, v4, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 263
    const-string v4, "version"

    const-string v5, "1.0"

    invoke-virtual {v2, v4, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 264
    const-string v4, "encoding"

    const-string v5, "UTF-8"

    invoke-virtual {v2, v4, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 265
    invoke-virtual {v3, v2}, Ljavax/xml/transform/Transformer;->setOutputProperties(Ljava/util/Properties;)V

    .line 266
    new-instance v0, Ljavax/xml/transform/dom/DOMSource;

    invoke-direct {v0, p0}, Ljavax/xml/transform/dom/DOMSource;-><init>(Lorg/w3c/dom/Node;)V

    .line 267
    .local v0, "domSource":Ljavax/xml/transform/dom/DOMSource;
    new-instance v4, Ljavax/xml/transform/stream/StreamResult;

    invoke-direct {v4, p1}, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v3, v0, v4}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V

    .line 268
    return-void
.end method


# virtual methods
.method public getPacketRef(Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFRef;
    .locals 2
    .param p1, "string"    # Ljava/lang/String;

    .prologue
    .line 163
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v0

    .line 164
    .local v0, "packet":Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    :goto_0
    return-object v1

    :cond_0
    iget-object v1, v0, Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;->streamRef:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->getXpdfObj()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/PDFRef;

    goto :goto_0
.end method

.method public getRenameHeaderFooter()Z
    .locals 1

    .prologue
    .line 159
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/XfaForm;->renameHeaderFooter:Z

    return v0
.end method

.method makeXfaNames(Ljava/util/Set;Ljava/util/Set;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p1, "names":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p2, "uniqueNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v9, 0x1

    .line 460
    :try_start_0
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 461
    .local v4, "nameCounts":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/XfaForm;->assembleDatasetDocument()Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;

    move-result-object v6

    .line 462
    .local v6, "xfaDoc":Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;
    iget-object v7, v6, Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v7}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v5

    .line 463
    .local v5, "xdp":Lorg/w3c/dom/Element;
    const-string v7, "xfa:datasets"

    const/4 v8, 0x2

    invoke-static {v5, v7, v8}, Lcom/cerience/reader/cpdf/XfaForm;->findChildElementNamed(Lorg/w3c/dom/Element;Ljava/lang/String;I)Lorg/w3c/dom/Element;

    move-result-object v2

    .line 464
    .local v2, "datasetNode":Lorg/w3c/dom/Element;
    if-eqz v2, :cond_1

    .line 465
    const-string v7, "xfa:data"

    const/4 v8, 0x1

    invoke-static {v2, v7, v8}, Lcom/cerience/reader/cpdf/XfaForm;->findChildElementNamed(Lorg/w3c/dom/Element;Ljava/lang/String;I)Lorg/w3c/dom/Element;

    move-result-object v1

    .line 466
    .local v1, "dataNode":Lorg/w3c/dom/Element;
    if-eqz v1, :cond_1

    .line 467
    const-string v7, ""

    invoke-direct {p0, v1, v7, p1, v4}, Lcom/cerience/reader/cpdf/XfaForm;->walkFieldNames(Lorg/w3c/dom/Element;Ljava/lang/String;Ljava/util/Set;Ljava/util/Map;)V

    .line 468
    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_2

    .line 478
    .end local v1    # "dataNode":Lorg/w3c/dom/Element;
    .end local v2    # "datasetNode":Lorg/w3c/dom/Element;
    .end local v4    # "nameCounts":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v5    # "xdp":Lorg/w3c/dom/Element;
    .end local v6    # "xfaDoc":Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;
    :cond_1
    :goto_1
    return-void

    .line 468
    .restart local v1    # "dataNode":Lorg/w3c/dom/Element;
    .restart local v2    # "datasetNode":Lorg/w3c/dom/Element;
    .restart local v4    # "nameCounts":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v5    # "xdp":Lorg/w3c/dom/Element;
    .restart local v6    # "xfaDoc":Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;
    :cond_2
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 469
    .local v3, "key":Ljava/lang/String;
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 470
    .local v0, "count":I
    if-ne v0, v9, :cond_0

    .line 471
    invoke-interface {p2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 475
    .end local v0    # "count":I
    .end local v1    # "dataNode":Lorg/w3c/dom/Element;
    .end local v2    # "datasetNode":Lorg/w3c/dom/Element;
    .end local v3    # "key":Ljava/lang/String;
    .end local v4    # "nameCounts":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v5    # "xdp":Lorg/w3c/dom/Element;
    .end local v6    # "xfaDoc":Lcom/cerience/reader/cpdf/XfaForm$XfaDocument;
    :catch_0
    move-exception v7

    goto :goto_1
.end method

.method public write(Ljava/io/DataOutputStream;Ljava/lang/Iterable;Ljava/util/List;Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 2
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p4, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/DataOutputStream;",
            "Ljava/lang/Iterable",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;",
            "Lcom/cerience/reader/pdf/PDFRef;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 175
    .local p2, "fieldIterable":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Lcom/cerience/reader/cpdf/PdfField;>;"
    .local p3, "dirtyFields":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfField;>;"
    const-string v1, "datasets"

    invoke-direct {p0, v1}, Lcom/cerience/reader/cpdf/XfaForm;->findPacketNamed(Ljava/lang/String;)Lcom/cerience/reader/cpdf/XfaForm$XfaPacket;

    move-result-object v1

    if-nez v1, :cond_0

    .line 177
    invoke-static {p2}, Lcom/cerience/reader/cpdf/XfaForm;->translateFieldNames(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, p1, v1, p4}, Lcom/cerience/reader/cpdf/XfaForm;->createDataset(Ljava/io/DataOutputStream;Ljava/util/List;Lcom/cerience/reader/pdf/PDFRef;)V

    .line 182
    :goto_0
    return-void

    .line 179
    :cond_0
    invoke-static {p3}, Lcom/cerience/reader/cpdf/XfaForm;->translateFieldNames(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 180
    .local v0, "dirtyFieldNames":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Lcom/cerience/reader/cpdf/PdfField;>;>;"
    invoke-direct {p0, p1, v0}, Lcom/cerience/reader/cpdf/XfaForm;->rewriteDataset(Ljava/io/DataOutputStream;Ljava/util/List;)V

    goto :goto_0
.end method
