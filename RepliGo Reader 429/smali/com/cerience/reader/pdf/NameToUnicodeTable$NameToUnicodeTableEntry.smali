.class Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;
.super Ljava/lang/Object;
.source "NameToUnicodeTable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/NameToUnicodeTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NameToUnicodeTableEntry"
.end annotation


# instance fields
.field name:Ljava/lang/String;

.field u:I


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0
    .param p1, "uA"    # I
    .param p2, "nameA"    # Ljava/lang/String;

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput p1, p0, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;->u:I

    .line 25
    iput-object p2, p0, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;->name:Ljava/lang/String;

    .line 26
    return-void
.end method
