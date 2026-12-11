.class public Lcom/cerience/reader/cpdf/PdfForm;
.super Ljava/lang/Object;
.source "PdfForm.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;
    }
.end annotation


# instance fields
.field private acroForm:Lcom/cerience/reader/pdf/PDFDict;

.field private acroFormDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

.field private acroFormRef:Lcom/cerience/reader/pdf/PDFRef;

.field private ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

.field private freshDatasetsRef:Lcom/cerience/reader/pdf/PDFRef;

.field private matchedHierarchy:Z

.field private rootField:Lcom/cerience/reader/cpdf/PdfField;

.field private widgetLookup:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;",
            ">;"
        }
    .end annotation
.end field

.field private xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

.field private xfaRef:Lcom/cerience/reader/pdf/PDFRef;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 6
    .param p1, "acroFormA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroForm:Lcom/cerience/reader/pdf/PDFDict;

    .line 89
    const-string v1, "AcroFormRef"

    .line 90
    .local v1, "refKey":Ljava/lang/String;
    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 91
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormRef:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_0

    .line 92
    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/PDFDict;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    new-instance v2, Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroForm:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormRef:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v4

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormRef:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v5

    invoke-direct {v2, v3, v4, v5}, Lcom/cerience/reader/cpdf/EncryptionContext;-><init>(Lcom/cerience/reader/pdf/XRef;II)V

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    .line 95
    :cond_0
    invoke-static {p1}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    .line 96
    const-string v2, "/XFA"

    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 97
    .local v0, "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_1

    .line 98
    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 99
    :cond_1
    const-string v2, "/XFA"

    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 100
    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v2, :cond_2

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v2, :cond_3

    .line 101
    :cond_2
    new-instance v2, Lcom/cerience/reader/cpdf/XfaForm;

    invoke-direct {v2, p0, v0}, Lcom/cerience/reader/cpdf/XfaForm;-><init>(Lcom/cerience/reader/cpdf/PdfForm;Ljava/lang/Object;)V

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

    .line 103
    :cond_3
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/cpdf/PdfForm;)Lcom/cerience/reader/cpdf/PdfField;
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->rootField:Lcom/cerience/reader/cpdf/PdfField;

    return-object v0
.end method

.method private checkFieldHierarchy()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 297
    iput-boolean v8, p0, Lcom/cerience/reader/cpdf/PdfForm;->matchedHierarchy:Z

    .line 299
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 300
    .local v2, "fieldNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v5, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;

    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfForm;->rootField:Lcom/cerience/reader/cpdf/PdfField;

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    .line 304
    invoke-interface {v2, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 306
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 307
    .local v3, "xfaNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 308
    .local v4, "xfaUniqueNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

    invoke-virtual {v5, v3, v4}, Lcom/cerience/reader/cpdf/XfaForm;->makeXfaNames(Ljava/util/Set;Ljava/util/Set;)V

    .line 310
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_3

    .line 320
    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/cerience/reader/cpdf/PdfForm;->matchedHierarchy:Z

    .line 321
    :goto_1
    return-void

    .line 300
    .end local v3    # "xfaNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v4    # "xfaUniqueNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/PdfField;

    .line 301
    .local v1, "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->isPushButton()Z

    move-result v6

    if-nez v6, :cond_0

    .line 302
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->fullyQualifiedName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 310
    .end local v1    # "field":Lcom/cerience/reader/cpdf/PdfField;
    .restart local v3    # "xfaNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v4    # "xfaUniqueNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 311
    .local v0, "acroName":Ljava/lang/String;
    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfForm;->extractBasename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1
.end method

.method public static createInstance(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/cpdf/PdfForm;
    .locals 6
    .param p0, "acroFormA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v5, 0x0

    .line 71
    const/4 v2, 0x0

    .line 72
    .local v2, "result":Lcom/cerience/reader/cpdf/PdfForm;
    if-eqz p0, :cond_1

    .line 73
    const-string v3, "/Fields"

    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 74
    .local v1, "obj":Ljava/lang/Object;
    instance-of v3, v1, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_1

    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-lez v3, :cond_1

    .line 75
    new-instance v0, Lcom/cerience/reader/cpdf/PdfForm;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/PdfForm;-><init>(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 76
    .local v0, "form":Lcom/cerience/reader/cpdf/PdfForm;
    new-instance v3, Lcom/cerience/reader/cpdf/PdfField;

    const/4 v4, 0x0

    invoke-direct {v3, v5, v4, v5}, Lcom/cerience/reader/cpdf/PdfField;-><init>(Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/cpdf/PdfField;)V

    iput-object v3, v0, Lcom/cerience/reader/cpdf/PdfForm;->rootField:Lcom/cerience/reader/cpdf/PdfField;

    .line 77
    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfForm;->rootField:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v3, p0}, Lcom/cerience/reader/cpdf/PdfField;->parseFormDictionary(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 78
    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfForm;->rootField:Lcom/cerience/reader/cpdf/PdfField;

    if-eqz v3, :cond_0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfForm;->xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

    if-eqz v3, :cond_0

    .line 79
    invoke-direct {v0}, Lcom/cerience/reader/cpdf/PdfForm;->checkFieldHierarchy()V

    .line 80
    :cond_0
    move-object v2, v0

    .line 83
    .end local v0    # "form":Lcom/cerience/reader/cpdf/PdfForm;
    :cond_1
    return-object v2
.end method

.method private static extractBasename(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x1

    .line 324
    const/4 v4, 0x0

    .line 325
    .local v4, "result":Ljava/lang/String;
    const-string v5, "\\."

    invoke-virtual {p0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 326
    .local v3, "parts":[Ljava/lang/String;
    const/4 v0, 0x0

    .line 327
    .local v0, "lastName":Ljava/lang/String;
    array-length v5, v3

    if-le v5, v6, :cond_0

    .line 328
    array-length v5, v3

    add-int/lit8 v5, v5, -0x1

    aget-object v0, v3, v5

    .line 331
    :goto_0
    const-string v5, "(.+)\\[[0-9]+\\]$"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 332
    .local v2, "p":Ljava/util/regex/Pattern;
    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 333
    .local v1, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 334
    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    .line 337
    :goto_1
    return-object v4

    .line 330
    .end local v1    # "m":Ljava/util/regex/Matcher;
    .end local v2    # "p":Ljava/util/regex/Pattern;
    :cond_0
    move-object v0, p0

    goto :goto_0

    .line 336
    .restart local v1    # "m":Ljava/util/regex/Matcher;
    .restart local v2    # "p":Ljava/util/regex/Pattern;
    :cond_1
    move-object v4, v0

    goto :goto_1
.end method

.method private updateXfaDictionary()V
    .locals 9

    .prologue
    .line 268
    const/4 v2, 0x0

    .line 269
    .local v2, "index":I
    const/4 v1, -0x1

    .line 270
    .local v1, "formPacketIndex":I
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    const-string v7, "/XFA"

    invoke-virtual {v6, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->getValue(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;

    .line 271
    .local v3, "xfaArray":Lcom/cerience/reader/cpdf/ParseObject$ParseArray;
    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_1

    .line 289
    const/4 v6, -0x1

    if-eq v1, v6, :cond_0

    .line 291
    invoke-virtual {v3, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->remove(I)V

    .line 292
    invoke-virtual {v3, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->remove(I)V

    .line 294
    :cond_0
    return-void

    .line 271
    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/cpdf/ParseObject;

    .line 272
    .local v4, "xfaEntry":Lcom/cerience/reader/cpdf/ParseObject;
    instance-of v7, v4, Lcom/cerience/reader/cpdf/ParseObject$ParseString;

    if-eqz v7, :cond_2

    move-object v5, v4

    .line 273
    check-cast v5, Lcom/cerience/reader/cpdf/ParseObject$ParseString;

    .line 274
    .local v5, "xfaStr":Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    const-string v7, "preamble"

    invoke-virtual {v5, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 275
    const-string v7, "xdp:xdp"

    invoke-virtual {v5, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->setString(Ljava/lang/String;)V

    .line 287
    .end local v5    # "xfaStr":Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 276
    .restart local v5    # "xfaStr":Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    :cond_3
    const-string v7, "postamble"

    invoke-virtual {v5, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 277
    const-string v7, "</xdp:xdp>"

    invoke-virtual {v5, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->setString(Ljava/lang/String;)V

    goto :goto_1

    .line 278
    :cond_4
    const-string v7, "form"

    invoke-virtual {v5, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 279
    move v1, v2

    .line 280
    goto :goto_1

    :cond_5
    const-string v7, "datasets"

    invoke-virtual {v5, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 281
    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfForm;->freshDatasetsRef:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v7, :cond_2

    .line 282
    add-int/lit8 v7, v2, 0x1

    invoke-virtual {v3, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->get(I)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    .line 283
    .local v0, "datasetsRef":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfForm;->freshDatasetsRef:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v7

    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfForm;->freshDatasetsRef:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v8

    invoke-virtual {v0, v7, v8}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->set(II)V

    goto :goto_1
.end method


# virtual methods
.method public depthIterator(Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)Ljava/lang/Iterable;
    .locals 3
    .param p1, "filter"    # Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;",
            ")",
            "Ljava/lang/Iterable",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;"
        }
    .end annotation

    .prologue
    .line 108
    new-instance v0, Lcom/cerience/reader/cpdf/PdfForm$1;

    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/cpdf/PdfForm$1;-><init>(Lcom/cerience/reader/cpdf/PdfForm;Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V

    .line 111
    .local v0, "rootFilter":Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;
    new-instance v1, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->rootField:Lcom/cerience/reader/cpdf/PdfField;

    invoke-direct {v1, v2, v0}, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V

    return-object v1
.end method

.method public finishPageRegistration()V
    .locals 3

    .prologue
    .line 132
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfForm;->rootField:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->kids()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 135
    return-void

    .line 132
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;

    .line 133
    .local v0, "formRootField":Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/cerience/reader/cpdf/PdfField;->connectPageWidgets(Lcom/cerience/reader/cpdf/PdfForm;)Z

    goto :goto_0
.end method

.method public getAcroFormDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 217
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroForm:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method public getRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 221
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getXfaObjRef(Lcom/cerience/reader/pdf/AnnotObjWriter$AllocRefCallback;)Lcom/cerience/reader/pdf/PDFRef;
    .locals 3
    .param p1, "allocCallback"    # Lcom/cerience/reader/pdf/AnnotObjWriter$AllocRefCallback;

    .prologue
    .line 150
    const/4 v0, 0x0

    .line 151
    .local v0, "result":Lcom/cerience/reader/pdf/PDFRef;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfForm;->freshDatasetsRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 152
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

    if-eqz v1, :cond_0

    .line 153
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

    const-string v2, "datasets"

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/XfaForm;->getPacketRef(Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    .line 154
    if-nez v0, :cond_0

    .line 156
    invoke-interface {p1}, Lcom/cerience/reader/pdf/AnnotObjWriter$AllocRefCallback;->allocRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    .line 157
    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->freshDatasetsRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 160
    :cond_0
    return-object v0
.end method

.method public hasXfa()Z
    .locals 1

    .prologue
    .line 185
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isIndirect()Z
    .locals 1

    .prologue
    .line 181
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormRef:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isXfaIndirect()Z
    .locals 1

    .prologue
    .line 203
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaRef:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method lookupWidget(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;
    .locals 4
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    const/4 v1, 0x0

    .line 139
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->widgetLookup:Ljava/util/Map;

    if-nez v2, :cond_0

    .line 143
    :goto_0
    return-object v1

    .line 141
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->widgetLookup:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;

    .line 143
    .local v0, "rw":Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    move-object v0, v1

    .end local v0    # "rw":Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;
    :cond_2
    move-object v1, v0

    goto :goto_0
.end method

.method public needsRewrite()Z
    .locals 1

    .prologue
    .line 213
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfForm;->hasXfa()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfForm;->isXfaIndirect()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfForm;->isIndirect()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/XfaForm;->getRenameHeaderFooter()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfForm;->omitXfa()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public omitXfa()Z
    .locals 1

    .prologue
    .line 197
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->rootField:Lcom/cerience/reader/cpdf/PdfField;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfForm;->hasXfa()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->matchedHierarchy:Z

    if-nez v0, :cond_0

    .line 198
    const/4 v0, 0x1

    .line 199
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public registerWidget(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 3
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "annot"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 124
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->widgetLookup:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 125
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->widgetLookup:Ljava/util/Map;

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm;->widgetLookup:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;

    invoke-direct {v2, p0, p2}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;-><init>(Lcom/cerience/reader/cpdf/PdfForm;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    return-void
.end method

.method public requiredUnfilledFields()Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;"
        }
    .end annotation

    .prologue
    .line 116
    new-instance v0, Lcom/cerience/reader/cpdf/PdfForm$2;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/PdfForm$2;-><init>(Lcom/cerience/reader/cpdf/PdfForm;)V

    .line 119
    .local v0, "rootFilter":Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;
    new-instance v1, Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->rootField:Lcom/cerience/reader/cpdf/PdfField;

    invoke-direct {v1, v2, v0}, Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V

    return-object v1
.end method

.method public writeDocCatalog(Lcom/cerience/reader/pdf/PDFRef;)[B
    .locals 8
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 244
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 245
    .local v3, "formStream":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 247
    .local v1, "dos":Ljava/io/DataOutputStream;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroForm:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v5

    invoke-virtual {v5, p1}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/PDFDict;

    .line 248
    .local v4, "rootDict":Lcom/cerience/reader/pdf/PDFDict;
    invoke-static {v4}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    .line 250
    .local v0, "catalog":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfForm;->omitXfa()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 251
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    const-string v6, "/XFA"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->removeValue(Ljava/lang/String;)V

    .line 257
    :goto_0
    const-string v5, "/AcroForm"

    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    invoke-virtual {v0, v5, v6}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 258
    new-instance v2, Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroForm:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v5

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v6

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v7

    invoke-direct {v2, v5, v6, v7}, Lcom/cerience/reader/cpdf/EncryptionContext;-><init>(Lcom/cerience/reader/pdf/XRef;II)V

    .line 259
    .local v2, "ec":Lcom/cerience/reader/cpdf/EncryptionContext;
    new-instance v5, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    invoke-direct {v5, p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v5, v1, v2, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->writePdfDefine(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 260
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 261
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    return-object v5

    .line 254
    .end local v2    # "ec":Lcom/cerience/reader/cpdf/EncryptionContext;
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfForm;->updateXfaDictionary()V

    goto :goto_0
.end method

.method public writeFormDictionary()[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 225
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 226
    .local v1, "formStream":Ljava/io/ByteArrayOutputStream;
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 228
    .local v0, "dos":Ljava/io/DataOutputStream;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfForm;->omitXfa()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 229
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    const-string v3, "/XFA"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->removeValue(Ljava/lang/String;)V

    .line 234
    :goto_0
    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormRef:Lcom/cerience/reader/pdf/PDFRef;

    invoke-direct {v2, v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;-><init>(Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfForm;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfForm;->acroFormDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    invoke-virtual {v2, v0, v3, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->writePdfDefine(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 235
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    .line 236
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 232
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfForm;->updateXfaDictionary()V

    goto :goto_0
.end method

.method public writeXfaObj(Lcom/cerience/reader/pdf/PDFRef;Ljava/util/List;)[B
    .locals 5
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/pdf/PDFRef;",
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 165
    .local p2, "dirtyFields":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfField;>;"
    const/4 v2, 0x0

    .line 167
    .local v2, "result":[B
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 168
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 169
    .local v1, "dos":Ljava/io/DataOutputStream;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

    if-eqz v3, :cond_0

    .line 170
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfForm;->xfaForm:Lcom/cerience/reader/cpdf/XfaForm;

    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Lcom/cerience/reader/cpdf/PdfForm;->depthIterator(Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)Ljava/lang/Iterable;

    move-result-object v4

    invoke-virtual {v3, v1, v4, p2, p1}, Lcom/cerience/reader/cpdf/XfaForm;->write(Ljava/io/DataOutputStream;Ljava/lang/Iterable;Ljava/util/List;Lcom/cerience/reader/pdf/PDFRef;)V

    .line 172
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 177
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "dos":Ljava/io/DataOutputStream;
    :goto_0
    return-object v2

    .line 173
    :catch_0
    move-exception v3

    goto :goto_0
.end method
