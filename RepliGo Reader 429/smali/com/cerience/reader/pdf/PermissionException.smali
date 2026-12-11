.class public Lcom/cerience/reader/pdf/PermissionException;
.super Lcom/cerience/reader/pdf/PDFException;
.source "PermissionException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 31
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/PDFException;-><init>(Ljava/lang/String;)V

    .line 32
    return-void
.end method
