.class public Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;
.super Ljava/lang/Object;
.source "TableUnicodeMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/TableUnicodeMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnicodeMapExt"
.end annotation


# instance fields
.field code:[B

.field u:I


# direct methods
.method constructor <init>(I[B)V
    .locals 0
    .param p1, "uA"    # I
    .param p2, "codeA"    # [B

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;->u:I

    .line 45
    iput-object p2, p0, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapExt;->code:[B

    .line 46
    return-void
.end method
