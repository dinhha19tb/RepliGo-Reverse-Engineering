.class Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;
.super Ljava/lang/Object;
.source "JPXStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JPXStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JPXColorSpec"
.end annotation


# instance fields
.field enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

.field meth:I

.field prec:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    new-instance v0, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpec;->enumerated:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;

    .line 247
    return-void
.end method
