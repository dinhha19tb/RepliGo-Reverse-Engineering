.class Lcom/cerience/reader/pdf/PSFontParam;
.super Ljava/lang/Object;
.source "PSFontParam.java"


# instance fields
.field encoding:Ljava/lang/String;

.field pdfFontName:Ljava/lang/String;

.field psFontName:Ljava/lang/String;

.field wMode:I


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "pdfFontNameA"    # Ljava/lang/String;
    .param p2, "wModeA"    # I
    .param p3, "psFontNameA"    # Ljava/lang/String;
    .param p4, "encodingA"    # Ljava/lang/String;

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/cerience/reader/pdf/PSFontParam;->pdfFontName:Ljava/lang/String;

    .line 35
    iput p2, p0, Lcom/cerience/reader/pdf/PSFontParam;->wMode:I

    .line 36
    iput-object p3, p0, Lcom/cerience/reader/pdf/PSFontParam;->psFontName:Ljava/lang/String;

    .line 37
    iput-object p4, p0, Lcom/cerience/reader/pdf/PSFontParam;->encoding:Ljava/lang/String;

    .line 38
    return-void
.end method
