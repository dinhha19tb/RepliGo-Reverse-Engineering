.class Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;
.super Ljava/lang/Object;
.source "JPXStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JPXStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JPXColorSpecEnumerated"
.end annotation


# instance fields
.field cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

.field type:I


# direct methods
.method constructor <init>()V
    .locals 2

    .prologue
    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 231
    new-instance v0, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;-><init>(Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecEnumerated;->cieLab:Lcom/cerience/reader/pdf/JPXStream$JPXColorSpecCIELab;

    .line 232
    return-void
.end method
