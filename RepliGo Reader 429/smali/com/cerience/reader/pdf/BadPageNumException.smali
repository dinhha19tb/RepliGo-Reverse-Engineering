.class public Lcom/cerience/reader/pdf/BadPageNumException;
.super Lcom/cerience/reader/pdf/PDFException;
.source "BadPageNumException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 30
    const-string v0, "Invalid page number"

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/PDFException;-><init>(Ljava/lang/String;)V

    .line 31
    return-void
.end method
