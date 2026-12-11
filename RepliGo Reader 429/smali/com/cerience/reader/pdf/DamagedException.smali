.class public Lcom/cerience/reader/pdf/DamagedException;
.super Lcom/cerience/reader/pdf/PDFException;
.source "DamagedException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 31
    const-string v0, "PDF file is damaged and couldn\'t be repaired"

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/PDFException;-><init>(Ljava/lang/String;)V

    .line 32
    return-void
.end method
