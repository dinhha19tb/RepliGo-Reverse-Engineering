.class public Lcom/cerience/reader/pdf/BadCatalogException;
.super Lcom/cerience/reader/pdf/PDFException;
.source "BadCatalogException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 30
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/PDFException;-><init>(Ljava/lang/String;)V

    .line 31
    return-void
.end method
