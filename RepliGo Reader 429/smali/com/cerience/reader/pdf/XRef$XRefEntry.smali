.class Lcom/cerience/reader/pdf/XRef$XRefEntry;
.super Ljava/lang/Object;
.source "XRef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/XRef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "XRefEntry"
.end annotation


# static fields
.field static final compressed:I = 0x2

.field static final free:I = 0x0

.field static final uncompressed:I = 0x1


# instance fields
.field gen:S

.field offset:I

.field type:B


# direct methods
.method constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/XRef$XRefEntry;->offset:I

    .line 47
    iput-short v1, p0, Lcom/cerience/reader/pdf/XRef$XRefEntry;->gen:S

    .line 48
    iput-byte v1, p0, Lcom/cerience/reader/pdf/XRef$XRefEntry;->type:B

    .line 49
    return-void
.end method
