.class Lcom/cerience/reader/pdf/AnnotObjWriter$2;
.super Ljava/lang/Object;
.source "AnnotObjWriter.java"

# interfaces
.implements Lcom/cerience/reader/pdf/AnnotObjWriter$AllocRefCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/pdf/AnnotObjWriter;->writePDF(Ljava/io/File;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;

.field private final synthetic val$allocRefXref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/AnnotObjWriter;Lcom/cerience/reader/pdf/XRef;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$2;->this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;

    iput-object p2, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$2;->val$allocRefXref:Lcom/cerience/reader/pdf/XRef;

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public allocRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 3

    .prologue
    .line 234
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$2;->val$allocRefXref:Lcom/cerience/reader/pdf/XRef;

    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$2;->val$allocRefXref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/XRef;->getNextFreeRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v1

    iget-object v2, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$2;->this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;

    invoke-static {v2}, Lcom/cerience/reader/pdf/AnnotObjWriter;->access$0(Lcom/cerience/reader/pdf/AnnotObjWriter;)Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefEntryList;->getNumNewObjects()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->getRef(I)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    return-object v0
.end method
