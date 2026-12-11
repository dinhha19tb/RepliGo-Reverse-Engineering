.class public Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;
.super Ljava/lang/Object;
.source "CharCodeToUnicode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/CharCodeToUnicode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CharCodeToUnicodeString"
.end annotation


# instance fields
.field c:I

.field len:I

.field u:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/16 v0, 0x8

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/CharCodeToUnicode$CharCodeToUnicodeString;->u:[I

    .line 28
    return-void
.end method
