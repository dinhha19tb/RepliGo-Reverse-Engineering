.class Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;
.super Ljava/util/Vector;
.source "AnnotObjWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/AnnotObjWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "XRefEntryList"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private numNewObjects:I

.field private numXRefEntries:I

.field final synthetic this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/AnnotObjWriter;I)V
    .locals 0
    .param p2, "numXRefEntriesA"    # I

    .prologue
    .line 1084
    iput-object p1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;

    .line 1085
    invoke-direct {p0}, Ljava/util/Vector;-><init>()V

    .line 1086
    iput p2, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->numXRefEntries:I

    .line 1087
    return-void
.end method


# virtual methods
.method public addElement(Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;)V
    .locals 2
    .param p1, "xre"    # Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .prologue
    .line 1090
    invoke-super {p0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1092
    iget v0, p1, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    iget v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->numXRefEntries:I

    if-lt v0, v1, :cond_0

    .line 1093
    iget v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->numNewObjects:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->numNewObjects:I

    .line 1095
    :cond_0
    return-void
.end method

.method findElementNumbered(I)Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    .locals 3
    .param p1, "num"    # I

    .prologue
    .line 1098
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "e":Ljava/util/Enumeration;
    :cond_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1103
    const/4 v1, 0x0

    :goto_0
    return-object v1

    .line 1099
    :cond_1
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .line 1100
    .local v1, "entry":Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
    iget v2, v1, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    if-ne v2, p1, :cond_0

    goto :goto_0
.end method

.method getNumNewObjects()I
    .locals 1

    .prologue
    .line 1107
    iget v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->numNewObjects:I

    return v0
.end method
