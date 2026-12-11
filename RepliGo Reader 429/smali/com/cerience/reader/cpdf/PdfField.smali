.class public Lcom/cerience/reader/cpdf/PdfField;
.super Ljava/lang/Object;
.source "PdfField.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;,
        Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;,
        Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;,
        Lcom/cerience/reader/cpdf/PdfField$FieldValue;,
        Lcom/cerience/reader/cpdf/PdfField$Passthru;,
        Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator;
    }
.end annotation


# static fields
.field public static final FLAG_COMB:I = 0x1000000

.field public static final FLAG_COMBO:I = 0x20000

.field public static final FLAG_COMMITONSELCHANGE:I = 0x800000

.field public static final FLAG_DONOTSCROLL:I = 0x800000

.field public static final FLAG_DONOTSPELLCHECK:I = 0x400000

.field public static final FLAG_EDIT:I = 0x40000

.field public static final FLAG_FILESELECT:I = 0x100000

.field public static final FLAG_MULTILINE:I = 0x1000

.field public static final FLAG_MULTISELECT:I = 0x200000

.field public static final FLAG_NOEXPORT:I = 0x4

.field public static final FLAG_PASSWORD:I = 0x2000

.field public static final FLAG_PUSHBUTTON:I = 0x10000

.field public static final FLAG_RADIOBUTTON:I = 0x8000

.field public static final FLAG_RADIOSINUNISON:I = 0x2000000

.field public static final FLAG_READONLY:I = 0x1

.field public static final FLAG_REQUIRED:I = 0x2

.field public static final FLAG_RICHTEXT:I = 0x400000

.field public static final FLAG_SORT:I = 0x100000

.field public static final FLAG_UNINITIALIZED:I = 0x0

.field public static final FORMAT_DATE:I = 0x3

.field public static final FORMAT_DEFAULT:I = 0x0

.field public static final FORMAT_NONE:I = -0x1

.field public static final FORMAT_NUMBER:I = 0x1

.field public static final FORMAT_PERCENT:I = 0x2

.field public static final FORMAT_PHONE:I = 0x7

.field public static final FORMAT_SSN:I = 0x8

.field public static final FORMAT_TIME:I = 0x4

.field public static final FORMAT_ZIP:I = 0x5

.field public static final FORMAT_ZIP4:I = 0x6

.field public static final TYPE_BUTTON:I = 0x1

.field public static final TYPE_CHOICE:I = 0x3

.field public static final TYPE_SIGNATURE:I = 0x4

.field public static final TYPE_TEXT:I = 0x2

.field public static final TYPE_UNINITIALIZED:I


# instance fields
.field aaDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

.field private alternateName:Ljava/lang/String;

.field private calcAction:Z

.field private combFlag:Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;

.field private defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

.field private defaultValue:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

.field private ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

.field private fieldDictionary:Lcom/cerience/reader/pdf/PDFDict;

.field private fieldFlags:I

.field private fieldType:I

.field private formDefaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

.field private formResourceDictionary:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

.field private formatType:I

.field private kids:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;",
            ">;"
        }
    .end annotation
.end field

.field private mappingName:Ljava/lang/String;

.field private maxLength:Ljava/lang/Integer;

.field private optArray:[Ljava/lang/Object;

.field private optExport:[Ljava/lang/String;

.field private parent:Lcom/cerience/reader/cpdf/PdfField;

.field private partialName:Ljava/lang/String;

.field private passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

.field private quadding:I

.field private ref:Lcom/cerience/reader/pdf/PDFRef;

.field private value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/cpdf/PdfField;)V
    .locals 2
    .param p1, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "type"    # I
    .param p3, "parentA"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 327
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 328
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField;->ref:Lcom/cerience/reader/pdf/PDFRef;

    .line 329
    iput p2, p0, Lcom/cerience/reader/cpdf/PdfField;->fieldType:I

    .line 330
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfField;->quadding:I

    .line 331
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfField;->fieldFlags:I

    .line 332
    iput-object p3, p0, Lcom/cerience/reader/cpdf/PdfField;->parent:Lcom/cerience/reader/cpdf/PdfField;

    .line 333
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->kids:Ljava/util/Map;

    .line 334
    new-instance v0, Lcom/cerience/reader/cpdf/PdfField$Passthru;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/cerience/reader/cpdf/PdfField$Passthru;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField$Passthru;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    .line 335
    return-void
.end method

.method public static createInstance(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/cpdf/PdfField;)Lcom/cerience/reader/cpdf/PdfField;
    .locals 4
    .param p0, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p1, "fieldDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "parentA"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 305
    const/4 v2, 0x0

    .line 306
    .local v2, "type":I
    const/4 v1, 0x0

    .line 307
    .local v1, "obj":Ljava/lang/Object;
    if-eqz p1, :cond_0

    const-string v3, "/FT"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Ljava/lang/String;

    if-eqz v3, :cond_0

    move-object v3, v1

    .line 308
    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/cerience/reader/cpdf/PdfField;->parseFieldType(Ljava/lang/String;)I

    move-result v2

    .line 310
    .end local v1    # "obj":Ljava/lang/Object;
    :cond_0
    const/4 v0, 0x0

    .line 311
    .local v0, "field":Lcom/cerience/reader/cpdf/PdfField;
    packed-switch v2, :pswitch_data_0

    .line 319
    :pswitch_0
    new-instance v0, Lcom/cerience/reader/cpdf/PdfField;

    .end local v0    # "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-direct {v0, p0, v2, p2}, Lcom/cerience/reader/cpdf/PdfField;-><init>(Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/cpdf/PdfField;)V

    .line 322
    .restart local v0    # "field":Lcom/cerience/reader/cpdf/PdfField;
    :goto_0
    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    check-cast v1, Ljava/lang/String;

    invoke-static {v3, v1}, Lcom/cerience/reader/cpdf/PdfField$Passthru;->access$0(Lcom/cerience/reader/cpdf/PdfField$Passthru;Ljava/lang/String;)V

    .line 323
    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/PdfField;->parseFieldDictionary(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 324
    return-object v0

    .line 313
    :pswitch_1
    new-instance v0, Lcom/cerience/reader/cpdf/PdfFieldCh;

    .end local v0    # "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-direct {v0, p0, v2, p2}, Lcom/cerience/reader/cpdf/PdfFieldCh;-><init>(Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/cpdf/PdfField;)V

    .line 314
    .restart local v0    # "field":Lcom/cerience/reader/cpdf/PdfField;
    goto :goto_0

    .line 316
    :pswitch_2
    new-instance v0, Lcom/cerience/reader/cpdf/PdfFieldBtn;

    .end local v0    # "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-direct {v0, p0, v2, p2}, Lcom/cerience/reader/cpdf/PdfFieldBtn;-><init>(Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/cpdf/PdfField;)V

    .line 317
    .restart local v0    # "field":Lcom/cerience/reader/cpdf/PdfField;
    goto :goto_0

    .line 311
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static parseCalculateAction(Lcom/cerience/reader/pdf/PDFDict;)Ljava/lang/String;
    .locals 4
    .param p0, "eventsDict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 696
    const/4 v2, 0x0

    .line 697
    .local v2, "result":Ljava/lang/String;
    const/4 v1, 0x0

    .line 698
    .local v1, "obj":Ljava/lang/Object;
    const-string v3, "/C"

    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_0

    move-object v0, v1

    .line 699
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 700
    .local v0, "fmtDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v3, "/JS"

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 702
    instance-of v3, v1, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_0

    move-object v3, v1

    .line 703
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v2

    .line 706
    .end local v0    # "fmtDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_0
    return-object v2
.end method

.method public static parseCalculation(Ljava/lang/String;)Z
    .locals 3
    .param p0, "jsFunc"    # Ljava/lang/String;

    .prologue
    .line 748
    const-string v2, "AFSimple_Calculate\\(.*\\);"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 749
    .local v1, "p":Ljava/util/regex/Pattern;
    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 750
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    return v2
.end method

.method private parseFieldDictionary(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 12
    .param p1, "fieldDict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 610
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField;->fieldDictionary:Lcom/cerience/reader/pdf/PDFDict;

    .line 611
    new-instance v8, Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v9, p0, Lcom/cerience/reader/cpdf/PdfField;->fieldDictionary:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v9

    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfField;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v10

    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfField;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v11

    invoke-direct {v8, v9, v10, v11}, Lcom/cerience/reader/cpdf/EncryptionContext;-><init>(Lcom/cerience/reader/pdf/XRef;II)V

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    .line 612
    const/4 v7, 0x0

    .line 614
    .local v7, "obj":Ljava/lang/Object;
    const-string v8, "/Parent"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v8, :cond_0

    .line 615
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-static {v8, v7}, Lcom/cerience/reader/cpdf/PdfField$Passthru;->access$2(Lcom/cerience/reader/cpdf/PdfField$Passthru;Lcom/cerience/reader/pdf/PDFRef;)V

    .line 617
    :cond_0
    const-string v8, "/T"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v8, v7, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v8, :cond_1

    .line 618
    check-cast v7, Lcom/cerience/reader/pdf/PDFString;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/cerience/reader/cpdf/PdfField;->decodeFieldName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->partialName:Ljava/lang/String;

    .line 620
    :cond_1
    const-string v8, "/TU"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v8, v7, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v8, :cond_2

    .line 621
    check-cast v7, Lcom/cerience/reader/pdf/PDFString;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->alternateName:Ljava/lang/String;

    .line 623
    :cond_2
    const-string v8, "/TM"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v8, v7, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v8, :cond_3

    .line 624
    check-cast v7, Lcom/cerience/reader/pdf/PDFString;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->mappingName:Ljava/lang/String;

    .line 626
    :cond_3
    const-string v8, "/V"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    if-eqz v7, :cond_4

    .line 627
    invoke-virtual {p0, v7}, Lcom/cerience/reader/cpdf/PdfField;->parseDictionaryValue(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    .line 629
    :cond_4
    const-string v8, "/DV"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 630
    invoke-virtual {p0, v7}, Lcom/cerience/reader/cpdf/PdfField;->parseDictionaryValue(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->defaultValue:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    .line 632
    :cond_5
    const-string v8, "/AA"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v8, :cond_7

    .line 633
    invoke-static {v7}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->aaDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    move-object v8, v7

    .line 634
    check-cast v8, Lcom/cerience/reader/pdf/PDFDict;

    invoke-static {v8}, Lcom/cerience/reader/cpdf/PdfField;->parseFormatAction(Lcom/cerience/reader/pdf/PDFDict;)Ljava/lang/String;

    move-result-object v6

    .line 635
    .local v6, "jsFunc":Ljava/lang/String;
    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_6

    .line 636
    invoke-static {v6}, Lcom/cerience/reader/cpdf/PdfField;->parseFormatType(Ljava/lang/String;)I

    move-result v8

    iput v8, p0, Lcom/cerience/reader/cpdf/PdfField;->formatType:I

    .line 638
    :cond_6
    check-cast v7, Lcom/cerience/reader/pdf/PDFDict;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-static {v7}, Lcom/cerience/reader/cpdf/PdfField;->parseCalculateAction(Lcom/cerience/reader/pdf/PDFDict;)Ljava/lang/String;

    move-result-object v6

    .line 639
    if-eqz v6, :cond_7

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_7

    .line 640
    invoke-static {v6}, Lcom/cerience/reader/cpdf/PdfField;->parseCalculation(Ljava/lang/String;)Z

    move-result v8

    iput-boolean v8, p0, Lcom/cerience/reader/cpdf/PdfField;->calcAction:Z

    .line 643
    .end local v6    # "jsFunc":Ljava/lang/String;
    :cond_7
    const-string v8, "/Ff"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v8, v7, Ljava/lang/Integer;

    if-eqz v8, :cond_8

    .line 644
    check-cast v7, Ljava/lang/Integer;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iput v8, p0, Lcom/cerience/reader/cpdf/PdfField;->fieldFlags:I

    .line 646
    :cond_8
    const-string v8, "/Opt"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v8, v7, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v8, :cond_9

    move-object v8, v7

    .line 647
    check-cast v8, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {p0, v8}, Lcom/cerience/reader/cpdf/PdfField;->parseOptArray(Lcom/cerience/reader/pdf/PDFArray;)[Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->optArray:[Ljava/lang/Object;

    .line 648
    check-cast v7, Lcom/cerience/reader/pdf/PDFArray;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-virtual {p0, v7}, Lcom/cerience/reader/cpdf/PdfField;->parseOptExport(Lcom/cerience/reader/pdf/PDFArray;)[Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->optExport:[Ljava/lang/String;

    .line 650
    :cond_9
    const-string v8, "/DA"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v8, v7, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v8, :cond_a

    .line 651
    new-instance v8, Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-direct {v8}, Lcom/cerience/reader/cpdf/DefaultAppearance;-><init>()V

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    .line 652
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    check-cast v7, Lcom/cerience/reader/pdf/PDFString;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/cerience/reader/cpdf/DefaultAppearance;->parse(Ljava/lang/String;)V

    .line 654
    :cond_a
    const-string v8, "/Q"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v8, v7, Ljava/lang/Integer;

    if-eqz v8, :cond_b

    .line 655
    check-cast v7, Ljava/lang/Integer;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iput v8, p0, Lcom/cerience/reader/cpdf/PdfField;->quadding:I

    .line 657
    :cond_b
    const-string v8, "/MaxLen"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v8, v7, Ljava/lang/Integer;

    if-eqz v8, :cond_c

    .line 658
    new-instance v8, Ljava/lang/Integer;

    check-cast v7, Ljava/lang/Integer;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-direct {v8, v9}, Ljava/lang/Integer;-><init>(I)V

    iput-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->maxLength:Ljava/lang/Integer;

    .line 660
    :cond_c
    const-string v8, "/comb"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v8, v7, Ljava/lang/Boolean;

    if-eqz v8, :cond_d

    .line 661
    new-instance v9, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;

    move-object v8, v7

    check-cast v8, Ljava/lang/Boolean;

    invoke-direct {v9, v8}, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;-><init>(Ljava/lang/Object;)V

    iput-object v9, p0, Lcom/cerience/reader/cpdf/PdfField;->combFlag:Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;

    .line 663
    :cond_d
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->kids:Ljava/util/Map;

    if-eqz v8, :cond_e

    const-string v8, "/Kids"

    invoke-virtual {p1, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v8, :cond_e

    move-object v0, v7

    .line 664
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 665
    .local v0, "array":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v2, 0x0

    .line 666
    .local v2, "dict":Ljava/lang/Object;
    const/4 v5, 0x0

    .end local v2    # "dict":Ljava/lang/Object;
    .local v5, "i":I
    :goto_0
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v8

    if-lt v5, v8, :cond_f

    .line 678
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    invoke-static {v8, v0}, Lcom/cerience/reader/cpdf/PdfField$Passthru;->access$3(Lcom/cerience/reader/cpdf/PdfField$Passthru;Lcom/cerience/reader/pdf/PDFArray;)V

    .line 680
    .end local v0    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .end local v5    # "i":I
    :cond_e
    return-void

    .line 667
    .restart local v0    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v5    # "i":I
    :cond_f
    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v8, :cond_11

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "dict":Ljava/lang/Object;
    instance-of v8, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v8, :cond_11

    move-object v8, v2

    .line 668
    check-cast v8, Lcom/cerience/reader/pdf/PDFDict;

    const-string v9, "/Subtype"

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    instance-of v4, v8, Ljava/lang/String;

    .local v4, "dictIsWidget":Z
    move-object v8, v2

    .line 669
    check-cast v8, Lcom/cerience/reader/pdf/PDFDict;

    const-string v9, "/FT"

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    instance-of v3, v8, Ljava/lang/String;

    .line 671
    .local v3, "dictIsField":Z
    if-eqz v4, :cond_10

    if-eqz v4, :cond_11

    if-eqz v3, :cond_11

    :cond_10
    move-object v8, v7

    .line 673
    check-cast v8, Lcom/cerience/reader/pdf/PDFRef;

    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "dict":Ljava/lang/Object;
    invoke-static {v8, v2, p0}, Lcom/cerience/reader/cpdf/PdfField;->createInstance(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/cpdf/PdfField;)Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v1

    .line 674
    .local v1, "child":Lcom/cerience/reader/cpdf/PdfField;
    iget-object v9, p0, Lcom/cerience/reader/cpdf/PdfField;->kids:Ljava/util/Map;

    move-object v8, v7

    check-cast v8, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;

    invoke-direct {v10, p0, v1}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;-><init>(Lcom/cerience/reader/cpdf/PdfField;Ljava/lang/Object;)V

    invoke-interface {v9, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    .end local v1    # "child":Lcom/cerience/reader/cpdf/PdfField;
    .end local v3    # "dictIsField":Z
    .end local v4    # "dictIsWidget":Z
    :cond_11
    add-int/lit8 v5, v5, 0x1

    goto :goto_0
.end method

.method private static parseFieldType(Ljava/lang/String;)I
    .locals 1
    .param p0, "s"    # Ljava/lang/String;

    .prologue
    .line 1027
    const-string v0, "/Btn"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1028
    const/4 v0, 0x1

    .line 1035
    :goto_0
    return v0

    .line 1029
    :cond_0
    const-string v0, "/Tx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1030
    const/4 v0, 0x2

    goto :goto_0

    .line 1031
    :cond_1
    const-string v0, "/Ch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1032
    const/4 v0, 0x3

    goto :goto_0

    .line 1033
    :cond_2
    const-string v0, "/Sig"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1034
    const/4 v0, 0x4

    goto :goto_0

    .line 1035
    :cond_3
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static parseFormatAction(Lcom/cerience/reader/pdf/PDFDict;)Ljava/lang/String;
    .locals 5
    .param p0, "eventsDict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 683
    const/4 v3, 0x0

    .line 684
    .local v3, "result":Ljava/lang/String;
    const/4 v2, 0x0

    .line 685
    .local v2, "obj":Ljava/lang/Object;
    const-string v4, "/F"

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_0

    move-object v0, v2

    .line 686
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 687
    .local v0, "fmtDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v4, "/JS"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/PDFString;

    .line 688
    .local v1, "jsStr":Lcom/cerience/reader/pdf/PDFString;
    if-eqz v1, :cond_0

    .line 689
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    .line 692
    .end local v0    # "fmtDict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v1    # "jsStr":Lcom/cerience/reader/pdf/PDFString;
    :cond_0
    return-object v3
.end method

.method public static parseFormatType(Ljava/lang/String;)I
    .locals 6
    .param p0, "jsFunc"    # Ljava/lang/String;

    .prologue
    const/4 v5, -0x1

    .line 710
    const/4 v3, 0x0

    .line 711
    .local v3, "type":I
    const-string v4, "AFNumber"

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v5, :cond_1

    .line 712
    const/4 v3, 0x1

    .line 744
    :cond_0
    :goto_0
    return v3

    .line 713
    :cond_1
    const-string v4, "AFPercent"

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v5, :cond_2

    .line 714
    const/4 v3, 0x2

    goto :goto_0

    .line 715
    :cond_2
    const-string v4, "AFDate"

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v5, :cond_3

    .line 716
    const/4 v3, 0x3

    goto :goto_0

    .line 717
    :cond_3
    const-string v4, "AFTime"

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v5, :cond_4

    .line 718
    const/4 v3, 0x4

    goto :goto_0

    .line 719
    :cond_4
    const-string v4, "AFPercent"

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v5, :cond_5

    .line 720
    const/4 v3, 0x2

    goto :goto_0

    .line 722
    :cond_5
    const/4 v0, 0x0

    .line 723
    .local v0, "arg":Ljava/lang/String;
    const-string v4, "AFSpecial_Format\\(([0-3])\\);"

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 724
    .local v2, "p":Ljava/util/regex/Pattern;
    invoke-virtual {v2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 725
    .local v1, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 726
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 727
    :cond_6
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 728
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    packed-switch v4, :pswitch_data_0

    goto :goto_0

    .line 730
    :pswitch_0
    const/4 v3, 0x5

    .line 731
    goto :goto_0

    .line 733
    :pswitch_1
    const/4 v3, 0x6

    .line 734
    goto :goto_0

    .line 736
    :pswitch_2
    const/4 v3, 0x7

    .line 737
    goto :goto_0

    .line 739
    :pswitch_3
    const/16 v3, 0x8

    goto :goto_0

    .line 728
    :pswitch_data_0
    .packed-switch 0x30
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method ancestors()Ljava/lang/Iterable;
    .locals 1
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
    .line 1039
    new-instance v0, Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;

    invoke-direct {v0, p0, p0}, Lcom/cerience/reader/cpdf/PdfField$AncestorIterator;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField;)V

    return-object v0
.end method

.method connectPageWidgets(Lcom/cerience/reader/cpdf/PdfForm;)Z
    .locals 13
    .param p1, "pdfForm"    # Lcom/cerience/reader/cpdf/PdfForm;

    .prologue
    const/4 v9, 0x1

    .line 934
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {p1, v8}, Lcom/cerience/reader/cpdf/PdfForm;->lookupWidget(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;

    move-result-object v7

    .line 935
    .local v7, "rw":Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;
    if-eqz v7, :cond_0

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->isConnected()Z

    move-result v8

    if-nez v8, :cond_0

    .line 939
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->kids:Ljava/util/Map;

    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfField;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->widget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v12

    invoke-direct {v11, p0, v12}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;-><init>(Lcom/cerience/reader/cpdf/PdfField;Ljava/lang/Object;)V

    invoke-interface {v8, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 940
    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->widget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v8

    invoke-virtual {v8, p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->setField(Lcom/cerience/reader/cpdf/PdfField;)V

    .line 941
    invoke-virtual {v7, v9}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->setConnected(Z)V

    move v8, v9

    .line 970
    :goto_0
    return v8

    .line 944
    :cond_0
    const/4 v1, 0x0

    .line 945
    .local v1, "fieldsArray":Z
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->kids()Ljava/lang/Iterable;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_3

    .line 951
    if-nez v1, :cond_2

    .line 953
    const/4 v5, 0x0

    .local v5, "obj":Ljava/lang/Object;
    const/4 v6, 0x0

    .local v6, "obj2":Ljava/lang/Object;
    const/4 v0, 0x0

    .line 954
    .local v0, "dict":Ljava/lang/Object;
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->fieldDictionary:Lcom/cerience/reader/pdf/PDFDict;

    const-string v10, "/Kids"

    invoke-virtual {v8, v10}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    instance-of v8, v5, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v8, :cond_2

    move-object v4, v5

    .line 955
    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    .line 956
    .local v4, "kidArray":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v2, 0x0

    .end local v0    # "dict":Ljava/lang/Object;
    .end local v6    # "obj2":Ljava/lang/Object;
    .local v2, "i":I
    :goto_2
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v8

    if-lt v2, v8, :cond_4

    .line 970
    .end local v2    # "i":I
    .end local v4    # "kidArray":Lcom/cerience/reader/pdf/PDFArray;
    .end local v5    # "obj":Ljava/lang/Object;
    :cond_2
    const/4 v8, 0x0

    goto :goto_0

    .line 945
    :cond_3
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;

    .line 946
    .local v3, "kid":Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;
    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->isField()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 947
    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v10

    invoke-virtual {v10, p1}, Lcom/cerience/reader/cpdf/PdfField;->connectPageWidgets(Lcom/cerience/reader/cpdf/PdfForm;)Z

    .line 948
    const/4 v1, 0x1

    goto :goto_1

    .line 957
    .end local v3    # "kid":Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;
    .restart local v2    # "i":I
    .restart local v4    # "kidArray":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v5    # "obj":Ljava/lang/Object;
    :cond_4
    invoke-virtual {v4, v2}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v8, v5, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v8, :cond_5

    invoke-virtual {v4, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "dict":Ljava/lang/Object;
    instance-of v8, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v8, :cond_5

    .line 958
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "dict":Ljava/lang/Object;
    const-string v8, "/Subtype"

    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .restart local v6    # "obj2":Ljava/lang/Object;
    if-eqz v6, :cond_5

    instance-of v8, v6, Ljava/lang/String;

    if-eqz v8, :cond_5

    check-cast v6, Ljava/lang/String;

    .end local v6    # "obj2":Ljava/lang/Object;
    const-string v8, "/Widget"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    move-object v8, v5

    .line 959
    check-cast v8, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {p1, v8}, Lcom/cerience/reader/cpdf/PdfForm;->lookupWidget(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;

    move-result-object v7

    .line 960
    if-eqz v7, :cond_5

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->isConnected()Z

    move-result v8

    if-nez v8, :cond_5

    .line 961
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfField;->kids:Ljava/util/Map;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->widget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v10

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v10

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->widget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v12

    invoke-direct {v11, p0, v12}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;-><init>(Lcom/cerience/reader/cpdf/PdfField;Ljava/lang/Object;)V

    invoke-interface {v8, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 962
    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->widget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v8

    invoke-virtual {v8, p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->setField(Lcom/cerience/reader/cpdf/PdfField;)V

    .line 963
    invoke-virtual {v7, v9}, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->setConnected(Z)V

    .line 956
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method decodeFieldName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 978
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 979
    .local v1, "sBuf":Ljava/lang/StringBuffer;
    const-string v2, "\u00fe\u00ff"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 980
    const/4 v0, 0x2

    .local v0, "i":I
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-lt v0, v2, :cond_1

    .line 989
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 981
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    .line 982
    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    int-to-char v2, v2

    .line 981
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 980
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    .line 985
    .end local v0    # "i":I
    :cond_2
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 986
    sget-object v2, Lcom/cerience/reader/pdf/PDFDocEncoding;->enc:[I

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    and-int/lit16 v3, v3, 0xff

    aget v2, v2, v3

    int-to-char v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 985
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public flagIsClear(I)Z
    .locals 1
    .param p1, "mask"    # I

    .prologue
    .line 544
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getFlags()I

    move-result v0

    and-int/2addr v0, p1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public flagIsSet(I)Z
    .locals 1
    .param p1, "mask"    # I

    .prologue
    .line 540
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getFlags()I

    move-result v0

    and-int/2addr v0, p1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public fullyQualifiedName()Ljava/lang/String;
    .locals 8

    .prologue
    .line 515
    const/4 v4, 0x0

    .line 516
    .local v4, "result":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->ancestors()Ljava/lang/Iterable;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 536
    return-object v4

    .line 516
    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/PdfField;

    .line 519
    .local v1, "fieldOrAncestor":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->getPartialName()Ljava/lang/String;

    move-result-object v0

    .line 522
    .local v0, "fieldName":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    .line 523
    const-string v6, "(.+)\\[[0-9]+\\]$"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 524
    .local v3, "p":Ljava/util/regex/Pattern;
    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 525
    .local v2, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 526
    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 527
    :cond_2
    if-nez v4, :cond_3

    .line 528
    const-string v6, "#subform"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 529
    move-object v4, v0

    .line 530
    goto :goto_0

    .line 531
    :cond_3
    const-string v6, "#subform"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 532
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0
.end method

.method public getActions()Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .locals 1

    .prologue
    .line 355
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->aaDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    return-object v0
.end method

.method public getAlternateName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 389
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->alternateName:Ljava/lang/String;

    return-object v0
.end method

.method public getDefaultAppearance()Lcom/cerience/reader/cpdf/DefaultAppearance;
    .locals 3

    .prologue
    .line 368
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->ancestors()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 372
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->formDefaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    :goto_0
    return-object v1

    .line 368
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField;

    .line 369
    .local v0, "fieldOrAncestor":Lcom/cerience/reader/cpdf/PdfField;
    iget-object v2, v0, Lcom/cerience/reader/cpdf/PdfField;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    if-eqz v2, :cond_0

    .line 370
    iget-object v1, v0, Lcom/cerience/reader/cpdf/PdfField;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    goto :goto_0
.end method

.method public getDefaultValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .locals 3

    .prologue
    .line 483
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->ancestors()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 488
    const/4 v1, 0x0

    :goto_0
    return-object v1

    .line 483
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField;

    .line 485
    .local v0, "fieldOrAncestor":Lcom/cerience/reader/cpdf/PdfField;
    iget-object v2, v0, Lcom/cerience/reader/cpdf/PdfField;->defaultValue:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-eqz v2, :cond_0

    .line 486
    iget-object v1, v0, Lcom/cerience/reader/cpdf/PdfField;->defaultValue:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    goto :goto_0
.end method

.method public getFlags()I
    .locals 3

    .prologue
    .line 397
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->ancestors()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 401
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 397
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField;

    .line 398
    .local v0, "fieldOrAncestor":Lcom/cerience/reader/cpdf/PdfField;
    iget v2, v0, Lcom/cerience/reader/cpdf/PdfField;->fieldFlags:I

    if-eqz v2, :cond_0

    .line 399
    iget v1, v0, Lcom/cerience/reader/cpdf/PdfField;->fieldFlags:I

    goto :goto_0
.end method

.method public getFormResources()Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .locals 3

    .prologue
    .line 360
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->ancestors()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 364
    const/4 v1, 0x0

    :goto_0
    return-object v1

    .line 360
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField;

    .line 361
    .local v0, "fieldOrAncestor":Lcom/cerience/reader/cpdf/PdfField;
    iget-object v2, v0, Lcom/cerience/reader/cpdf/PdfField;->formResourceDictionary:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    if-eqz v2, :cond_0

    .line 362
    iget-object v1, v0, Lcom/cerience/reader/cpdf/PdfField;->formResourceDictionary:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    goto :goto_0
.end method

.method public getFormatType()I
    .locals 1

    .prologue
    .line 351
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfField;->formatType:I

    return v0
.end method

.method public getMappingName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 393
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->mappingName:Ljava/lang/String;

    return-object v0
.end method

.method public getMaxLength()I
    .locals 1

    .prologue
    .line 405
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->maxLength:Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 406
    const/4 v0, 0x0

    .line 407
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->maxLength:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0
.end method

.method public getOptArray()[Ljava/lang/Object;
    .locals 1

    .prologue
    .line 492
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->optArray:[Ljava/lang/Object;

    return-object v0
.end method

.method public getOptExport()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 499
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->optExport:[Ljava/lang/String;

    return-object v0
.end method

.method public getParent()Lcom/cerience/reader/cpdf/PdfField;
    .locals 1

    .prologue
    .line 503
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->parent:Lcom/cerience/reader/cpdf/PdfField;

    return-object v0
.end method

.method public getPartialName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 385
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->partialName:Ljava/lang/String;

    return-object v0
.end method

.method public getQuadding()I
    .locals 4

    .prologue
    const/4 v1, -0x1

    .line 376
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->ancestors()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 381
    :goto_0
    return v1

    .line 376
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField;

    .line 378
    .local v0, "fieldOrAncestor":Lcom/cerience/reader/cpdf/PdfField;
    iget v3, v0, Lcom/cerience/reader/cpdf/PdfField;->quadding:I

    if-eq v3, v1, :cond_0

    .line 379
    iget v1, v0, Lcom/cerience/reader/cpdf/PdfField;->quadding:I

    goto :goto_0
.end method

.method public getRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 338
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->ref:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getType()I
    .locals 3

    .prologue
    .line 342
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->ancestors()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 347
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 342
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField;

    .line 344
    .local v0, "fieldOrAncestor":Lcom/cerience/reader/cpdf/PdfField;
    iget v2, v0, Lcom/cerience/reader/cpdf/PdfField;->fieldType:I

    if-eqz v2, :cond_0

    .line 345
    iget v1, v0, Lcom/cerience/reader/cpdf/PdfField;->fieldType:I

    goto :goto_0
.end method

.method public getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .locals 3

    .prologue
    .line 411
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->ancestors()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 416
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getDefaultValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v1

    :goto_0
    return-object v1

    .line 411
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField;

    .line 413
    .local v0, "fieldOrAncestor":Lcom/cerience/reader/cpdf/PdfField;
    iget-object v2, v0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-eqz v2, :cond_0

    .line 414
    iget-object v1, v0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    goto :goto_0
.end method

.method public hasDropDown()Z
    .locals 1

    .prologue
    .line 552
    const/4 v0, 0x0

    return v0
.end method

.method public hasHighlight()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 548
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v1

    if-ne v1, v0, :cond_0

    const/high16 v1, 0x10000

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    return v0
.end method

.method public isCalculatedField()Z
    .locals 1

    .prologue
    .line 606
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfField;->calcAction:Z

    return v0
.end method

.method public isCheckBox()Z
    .locals 1

    .prologue
    .line 594
    const/4 v0, 0x0

    return v0
.end method

.method public isCombField()Z
    .locals 1

    .prologue
    .line 602
    const/high16 v0, 0x1000000

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->combFlag:Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->combFlag:Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;->isSet()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isDirty()Z
    .locals 1

    .prologue
    .line 556
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isDirty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 557
    const/4 v0, 0x1

    .line 558
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isMerged()Z
    .locals 4

    .prologue
    .line 562
    const/4 v1, 0x0

    .line 563
    .local v1, "result":Z
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->kids:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 564
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->kids()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;

    .line 565
    .local v0, "fow":Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->isWidget()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 566
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->getWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v2

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfField;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFRef;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 567
    const/4 v1, 0x1

    .line 570
    .end local v0    # "fow":Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;
    :cond_0
    return v1
.end method

.method public isMultiSelect()Z
    .locals 1

    .prologue
    .line 582
    const/4 v0, 0x0

    return v0
.end method

.method public isPushButton()Z
    .locals 1

    .prologue
    .line 590
    const/4 v0, 0x0

    return v0
.end method

.method public isRadioButton()Z
    .locals 1

    .prologue
    .line 598
    const/4 v0, 0x0

    return v0
.end method

.method public isRadiosInUnison()Z
    .locals 1

    .prologue
    .line 586
    const/4 v0, 0x0

    return v0
.end method

.method public isReadOnly()Z
    .locals 1

    .prologue
    .line 574
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v0

    return v0
.end method

.method public isRequired()Z
    .locals 1

    .prologue
    .line 578
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v0

    return v0
.end method

.method public kids()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;",
            ">;"
        }
    .end annotation

    .prologue
    .line 511
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->kids:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method optArrayToStrings(Lcom/cerience/reader/pdf/PDFArray;)[Ljava/lang/String;
    .locals 3
    .param p1, "optValue"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    .line 1018
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-nez v2, :cond_2

    .line 1019
    :cond_0
    const/4 v0, 0x0

    .line 1023
    :cond_1
    return-object v0

    .line 1020
    :cond_2
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    new-array v0, v2, [Ljava/lang/String;

    .line 1021
    .local v0, "array":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1022
    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 1021
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method parseDictionaryValue(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .locals 4
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    const/16 v3, 0x2f

    const/4 v2, 0x0

    .line 756
    const/4 v0, 0x0

    .line 757
    .local v0, "str":Ljava/lang/String;
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_1

    move-object v0, p1

    .line 758
    check-cast v0, Ljava/lang/String;

    .line 759
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_0

    .line 760
    new-instance v1, Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfUtils;->decodeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    invoke-direct {v1, p0, v2}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V

    .line 770
    .end local p1    # "obj":Ljava/lang/Object;
    :goto_0
    return-object v1

    .line 762
    .restart local p1    # "obj":Ljava/lang/Object;
    :cond_0
    new-instance v1, Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    check-cast p1, Ljava/lang/String;

    .end local p1    # "obj":Ljava/lang/Object;
    invoke-direct {v1, p0, p1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;-><init>(Lcom/cerience/reader/cpdf/PdfField;Ljava/lang/String;)V

    goto :goto_0

    .line 763
    .restart local p1    # "obj":Ljava/lang/Object;
    :cond_1
    instance-of v1, p1, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v1, :cond_4

    .line 764
    check-cast p1, Lcom/cerience/reader/pdf/PDFString;

    .end local p1    # "obj":Ljava/lang/Object;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v0

    .line 765
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, v3, :cond_3

    .line 766
    :cond_2
    new-instance v1, Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfUtils;->decodeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;-><init>(Lcom/cerience/reader/cpdf/PdfField;Ljava/lang/String;)V

    goto :goto_0

    .line 768
    :cond_3
    new-instance v1, Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfUtils;->decodeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    invoke-direct {v1, p0, v2}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V

    goto :goto_0

    .line 770
    .restart local p1    # "obj":Ljava/lang/Object;
    :cond_4
    const/4 v1, 0x0

    goto :goto_0
.end method

.method parseFormDictionary(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 8
    .param p1, "acroForm"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 907
    const/4 v2, 0x0

    .line 908
    .local v2, "fields":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v0, 0x0

    .line 909
    .local v0, "dict":Ljava/lang/Object;
    const-string v5, "/Fields"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 910
    .local v4, "obj":Ljava/lang/Object;
    if-eqz v4, :cond_0

    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_0

    move-object v2, v4

    .line 911
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    .line 912
    const/4 v3, 0x0

    .end local v0    # "dict":Ljava/lang/Object;
    .local v3, "i":I
    :goto_0
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    if-lt v3, v5, :cond_3

    .line 919
    .end local v3    # "i":I
    :cond_0
    const-string v5, "/DA"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v5, :cond_1

    .line 920
    new-instance v5, Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-direct {v5}, Lcom/cerience/reader/cpdf/DefaultAppearance;-><init>()V

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfField;->formDefaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    .line 921
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfField;->formDefaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    check-cast v4, Lcom/cerience/reader/pdf/PDFString;

    .end local v4    # "obj":Ljava/lang/Object;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/cpdf/DefaultAppearance;->parse(Ljava/lang/String;)V

    .line 923
    :cond_1
    const-string v5, "/DR"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj":Ljava/lang/Object;
    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_2

    .line 924
    new-instance v5, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    invoke-direct {v5, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfField;->formResourceDictionary:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    .line 926
    :cond_2
    return-void

    .line 913
    .restart local v3    # "i":I
    :cond_3
    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v5, :cond_4

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "dict":Ljava/lang/Object;
    instance-of v5, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_4

    move-object v5, v4

    .line 914
    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "dict":Ljava/lang/Object;
    invoke-static {v5, v0, p0}, Lcom/cerience/reader/cpdf/PdfField;->createInstance(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/cpdf/PdfField;)Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v1

    .line 915
    .local v1, "field":Lcom/cerience/reader/cpdf/PdfField;
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfField;->kids:Ljava/util/Map;

    move-object v5, v4

    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;

    invoke-direct {v7, p0, v1}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;-><init>(Lcom/cerience/reader/cpdf/PdfField;Ljava/lang/Object;)V

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 912
    .end local v1    # "field":Lcom/cerience/reader/cpdf/PdfField;
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method parseOptArray(Lcom/cerience/reader/pdf/PDFArray;)[Ljava/lang/String;
    .locals 1
    .param p1, "optValue"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    .line 996
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfField;->optArrayToStrings(Lcom/cerience/reader/pdf/PDFArray;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method parseOptExport(Lcom/cerience/reader/pdf/PDFArray;)[Ljava/lang/String;
    .locals 4
    .param p1, "optValue"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    .line 1003
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-nez v3, :cond_2

    .line 1004
    :cond_0
    const/4 v0, 0x0

    .line 1011
    :cond_1
    return-object v0

    .line 1005
    :cond_2
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    new-array v0, v3, [Ljava/lang/String;

    .line 1006
    .local v0, "array":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 1007
    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 1008
    .local v2, "optVal":Ljava/lang/Object;
    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_3

    .line 1009
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    .end local v2    # "optVal":Ljava/lang/Object;
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    .line 1006
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public setArrayValue([Ljava/lang/String;)V
    .locals 4
    .param p1, "array"    # [Ljava/lang/String;

    .prologue
    .line 468
    const/4 v0, 0x0

    .line 469
    .local v0, "dirty":Z
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v1

    .line 470
    .local v1, "prev":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-nez p1, :cond_0

    if-nez v1, :cond_1

    :cond_0
    if-eqz p1, :cond_4

    if-nez v1, :cond_4

    .line 471
    :cond_1
    const/4 v0, 0x1

    .line 474
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-nez v2, :cond_6

    .line 475
    new-instance v2, Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;-><init>(Lcom/cerience/reader/cpdf/PdfField;[Ljava/lang/String;)V

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    .line 478
    :goto_1
    if-eqz v0, :cond_3

    .line 479
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->setDirty(Z)V

    .line 480
    :cond_3
    return-void

    .line 472
    :cond_4
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isArray()Z

    move-result v2

    if-eqz v2, :cond_5

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getArray()[Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ljava/util/Arrays;->deepEquals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 473
    :cond_5
    const/4 v0, 0x1

    goto :goto_0

    .line 477
    :cond_6
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->setArray([Ljava/lang/String;)V

    goto :goto_1
.end method

.method public setNameValue(Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V
    .locals 4
    .param p1, "name"    # Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .prologue
    .line 447
    const/4 v0, 0x0

    .line 448
    .local v0, "dirty":Z
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v1

    .line 449
    .local v1, "prev":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-nez p1, :cond_0

    if-nez v1, :cond_1

    :cond_0
    if-eqz p1, :cond_4

    if-nez v1, :cond_4

    .line 450
    :cond_1
    const/4 v0, 0x1

    .line 453
    :cond_2
    :goto_0
    if-nez p1, :cond_6

    .line 454
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    .line 459
    :goto_1
    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-eqz v2, :cond_3

    .line 460
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->setDirty(Z)V

    .line 461
    :cond_3
    return-void

    .line 451
    :cond_4
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 452
    :cond_5
    const/4 v0, 0x1

    goto :goto_0

    .line 455
    :cond_6
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-nez v2, :cond_7

    .line 456
    new-instance v2, Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    goto :goto_1

    .line 458
    :cond_7
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->setName(Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V

    goto :goto_1
.end method

.method public setNameValue(Ljava/lang/String;)V
    .locals 1
    .param p1, "nameStr"    # Ljava/lang/String;

    .prologue
    .line 464
    new-instance v0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfField;->setNameValue(Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V

    .line 465
    return-void
.end method

.method public setStringValue(Ljava/lang/String;)V
    .locals 4
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 432
    const/4 v0, 0x0

    .line 433
    .local v0, "dirty":Z
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v1

    .line 434
    .local v1, "prev":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 435
    const/4 v0, 0x1

    .line 436
    :cond_0
    if-nez p1, :cond_2

    .line 437
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    .line 442
    :goto_0
    if-eqz v0, :cond_1

    .line 443
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->setDirty(Z)V

    .line 444
    :cond_1
    return-void

    .line 438
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-nez v2, :cond_3

    .line 439
    new-instance v2, Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;-><init>(Lcom/cerience/reader/cpdf/PdfField;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    goto :goto_0

    .line 441
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->setString(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public updateXfaAttribute(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/lang/String;)V
    .locals 1
    .param p1, "doc"    # Lorg/w3c/dom/Document;
    .param p2, "el"    # Lorg/w3c/dom/Element;
    .param p3, "key"    # Ljava/lang/String;

    .prologue
    .line 426
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-nez v0, :cond_0

    .line 429
    :goto_0
    return-void

    .line 428
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-virtual {v0, p1, p2, p3, p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->updateXfaAttribute(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/lang/String;Lcom/cerience/reader/cpdf/PdfField;)V

    goto :goto_0
.end method

.method public updateXfaNode(Lorg/w3c/dom/Document;Lorg/w3c/dom/Node;)V
    .locals 1
    .param p1, "doc"    # Lorg/w3c/dom/Document;
    .param p2, "node"    # Lorg/w3c/dom/Node;

    .prologue
    .line 420
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-nez v0, :cond_0

    .line 423
    :goto_0
    return-void

    .line 422
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-virtual {v0, p1, p2, p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->updateXfaNode(Lorg/w3c/dom/Document;Lorg/w3c/dom/Node;Lcom/cerience/reader/cpdf/PdfField;)V

    goto :goto_0
.end method

.method public write()[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 775
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 776
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 778
    .local v1, "dos":Ljava/io/DataOutputStream;
    const-string v2, "%d %d obj\n"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfField;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfField;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v5

    invoke-static {v5}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 779
    const-string v2, "<<"

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 780
    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfField;->writeFieldDictionary(Ljava/io/DataOutput;)V

    .line 781
    const-string v2, ">>\n"

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 782
    const-string v2, "endobj\n"

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 783
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 785
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2
.end method

.method public writeFieldDictionary(Ljava/io/DataOutput;)V
    .locals 5
    .param p1, "out"    # Ljava/io/DataOutput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 793
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfField$Passthru;->access$4(Lcom/cerience/reader/cpdf/PdfField$Passthru;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 794
    const-string v0, "/FT %s "

    new-array v1, v4, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    invoke-static {v2}, Lcom/cerience/reader/cpdf/PdfField$Passthru;->access$4(Lcom/cerience/reader/cpdf/PdfField$Passthru;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 796
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfField$Passthru;->access$5(Lcom/cerience/reader/cpdf/PdfField$Passthru;)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 797
    const-string v0, "/Parent %s "

    new-array v1, v4, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    invoke-static {v2}, Lcom/cerience/reader/cpdf/PdfField$Passthru;->access$5(Lcom/cerience/reader/cpdf/PdfField$Passthru;)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 799
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfField$Passthru;->access$6(Lcom/cerience/reader/cpdf/PdfField$Passthru;)Lcom/cerience/reader/pdf/PDFArray;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->kids:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 800
    const-string v0, "/Kids %s "

    new-array v1, v4, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->passthru:Lcom/cerience/reader/cpdf/PdfField$Passthru;

    invoke-static {v2}, Lcom/cerience/reader/cpdf/PdfField$Passthru;->access$6(Lcom/cerience/reader/cpdf/PdfField$Passthru;)Lcom/cerience/reader/pdf/PDFArray;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFArray;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 802
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    if-eqz v0, :cond_3

    .line 803
    const-string v0, "/DA "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 804
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getParsedString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 807
    :cond_3
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfField;->quadding:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    iget v0, p0, Lcom/cerience/reader/cpdf/PdfField;->quadding:I

    if-eqz v0, :cond_4

    .line 808
    const-string v0, "/Q %d "

    new-array v1, v4, [Ljava/lang/Object;

    iget v2, p0, Lcom/cerience/reader/cpdf/PdfField;->quadding:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 810
    :cond_4
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->partialName:Ljava/lang/String;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->partialName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5

    .line 811
    const-string v0, "/T "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 812
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->partialName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 815
    :cond_5
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->alternateName:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->alternateName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6

    .line 816
    const-string v0, "/TU "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 817
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->alternateName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 821
    :cond_6
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->mappingName:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->mappingName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_7

    .line 822
    const-string v0, "/TM "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 823
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->mappingName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 826
    :cond_7
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfField;->fieldFlags:I

    if-eqz v0, :cond_8

    .line 827
    const-string v0, "/Ff %d "

    new-array v1, v4, [Ljava/lang/Object;

    iget v2, p0, Lcom/cerience/reader/cpdf/PdfField;->fieldFlags:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 829
    :cond_8
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-eqz v0, :cond_9

    .line 830
    const-string v0, "/V "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 831
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    invoke-virtual {v0, p1, v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 834
    :cond_9
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->defaultValue:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-eqz v0, :cond_a

    .line 835
    const-string v0, "/DV "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 836
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->defaultValue:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    invoke-virtual {v0, p1, v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 839
    :cond_a
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfField;->formatType:I

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->aaDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    if-eqz v0, :cond_b

    .line 840
    const-string v0, "/AA"

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 841
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->aaDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 844
    :cond_b
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->optArray:[Ljava/lang/Object;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->optArray:[Ljava/lang/Object;

    array-length v0, v0

    if-lez v0, :cond_c

    .line 845
    const-string v0, "/Opt["

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 846
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->optArray:[Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->optExport:[Ljava/lang/String;

    invoke-virtual {p0, p1, v0, v1}, Lcom/cerience/reader/cpdf/PdfField;->writeFieldOptArray(Ljava/io/DataOutput;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 847
    const-string v0, "] "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 848
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isArray()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 849
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->optArray:[Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->optExport:[Ljava/lang/String;

    invoke-virtual {p0, p1, v0, v1}, Lcom/cerience/reader/cpdf/PdfField;->writeFieldOptIArray(Ljava/io/DataOutput;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 852
    :cond_c
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->maxLength:Ljava/lang/Integer;

    if-eqz v0, :cond_d

    .line 853
    const-string v0, "/MaxLen "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 854
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->maxLength:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 857
    :cond_d
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->combFlag:Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;

    if-eqz v0, :cond_e

    .line 858
    const-string v0, "/comb "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 859
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField;->combFlag:Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    invoke-virtual {v0, p1, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 861
    :cond_e
    return-void
.end method

.method protected writeFieldOptArray(Ljava/io/DataOutput;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 4
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "array"    # [Ljava/lang/String;
    .param p3, "export"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 864
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p2

    if-lt v1, v2, :cond_0

    .line 875
    return-void

    .line 865
    :cond_0
    if-eqz p3, :cond_3

    array-length v2, p3

    if-le v2, v1, :cond_3

    aget-object v2, p3, v1

    if-eqz v2, :cond_3

    aget-object v2, p3, v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    const/4 v0, 0x1

    .line 866
    .local v0, "exp":Z
    :goto_1
    if-eqz v0, :cond_1

    .line 867
    const-string v2, "["

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 868
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    aget-object v3, p3, v1

    invoke-virtual {v2, v3, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 870
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    aget-object v3, p2, v1

    invoke-virtual {v2, v3, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 871
    if-eqz v0, :cond_2

    .line 872
    const/16 v2, 0x5d

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->writeByte(I)V

    .line 864
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 865
    .end local v0    # "exp":Z
    :cond_3
    const/4 v0, 0x0

    goto :goto_1
.end method

.method protected writeFieldOptIArray(Ljava/io/DataOutput;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 9
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "array"    # [Ljava/lang/String;
    .param p3, "export"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 878
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 879
    .local v1, "iNums":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfField;->value:Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getArray()[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v5, 0x0

    :goto_0
    if-lt v5, v7, :cond_1

    .line 887
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lez v5, :cond_0

    .line 888
    const-string v5, "/I ["

    invoke-interface {p1, v5}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 889
    new-instance v3, Lcom/cerience/reader/cpdf/PdfUtils$Separator;

    const/16 v5, 0x20

    invoke-direct {v3, v5}, Lcom/cerience/reader/cpdf/PdfUtils$Separator;-><init>(C)V

    .line 890
    .local v3, "sep":Lcom/cerience/reader/cpdf/PdfUtils$Separator;
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_4

    .line 892
    const-string v5, "]"

    invoke-interface {p1, v5}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 894
    .end local v3    # "sep":Lcom/cerience/reader/cpdf/PdfUtils$Separator;
    :cond_0
    return-void

    .line 879
    :cond_1
    aget-object v4, v6, v5

    .line 880
    .local v4, "val":Ljava/lang/String;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    array-length v8, p2

    if-lt v0, v8, :cond_2

    .line 879
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 881
    :cond_2
    aget-object v8, p2, v0

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 882
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 880
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 890
    .end local v0    # "i":I
    .end local v4    # "val":Ljava/lang/String;
    .restart local v3    # "sep":Lcom/cerience/reader/cpdf/PdfUtils$Separator;
    :cond_4
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 891
    .local v2, "index":Ljava/lang/Integer;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1, v6}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    goto :goto_1
.end method
