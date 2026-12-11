.class Lcom/cerience/reader/pdf/AnnotObjWriter$XRefComparator;
.super Ljava/lang/Object;
.source "AnnotObjWriter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/AnnotObjWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "XRefComparator"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;


# direct methods
.method private constructor <init>(Lcom/cerience/reader/pdf/AnnotObjWriter;)V
    .locals 0

    .prologue
    .line 1134
    iput-object p1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefComparator;->this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/pdf/AnnotObjWriter;Lcom/cerience/reader/pdf/AnnotObjWriter$XRefComparator;)V
    .locals 0

    .prologue
    .line 1134
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/AnnotObjWriter$XRefComparator;-><init>(Lcom/cerience/reader/pdf/AnnotObjWriter;)V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2
    .param p1, "o1"    # Ljava/lang/Object;
    .param p2, "o2"    # Ljava/lang/Object;

    .prologue
    .line 1136
    check-cast p1, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .end local p1    # "o1":Ljava/lang/Object;
    iget v0, p1, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    check-cast p2, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;

    .end local p2    # "o2":Ljava/lang/Object;
    iget v1, p2, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    sub-int/2addr v0, v1

    return v0
.end method
