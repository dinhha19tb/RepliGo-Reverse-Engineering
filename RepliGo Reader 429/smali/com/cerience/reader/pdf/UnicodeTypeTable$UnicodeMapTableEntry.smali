.class Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;
.super Ljava/lang/Object;
.source "UnicodeTypeTable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/UnicodeTypeTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UnicodeMapTableEntry"
.end annotation


# instance fields
.field type:C

.field vector:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;C)V
    .locals 0
    .param p1, "vectorA"    # Ljava/lang/String;
    .param p2, "typeA"    # C

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;->vector:Ljava/lang/String;

    .line 20
    iput-char p2, p0, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;->type:C

    .line 21
    return-void
.end method
