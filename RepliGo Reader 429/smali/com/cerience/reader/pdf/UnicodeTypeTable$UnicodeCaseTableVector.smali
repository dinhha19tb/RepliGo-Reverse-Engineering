.class Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;
.super Ljava/lang/Object;
.source "UnicodeTypeTable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/UnicodeTypeTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UnicodeCaseTableVector"
.end annotation


# instance fields
.field codes:[I


# direct methods
.method constructor <init>([I)V
    .locals 0
    .param p1, "codesA"    # [I

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;->codes:[I

    .line 29
    return-void
.end method
