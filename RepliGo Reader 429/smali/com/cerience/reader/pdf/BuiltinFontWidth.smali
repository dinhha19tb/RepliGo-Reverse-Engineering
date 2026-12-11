.class Lcom/cerience/reader/pdf/BuiltinFontWidth;
.super Ljava/lang/Object;
.source "BuiltinFontWidth.java"


# instance fields
.field private name:Ljava/lang/String;

.field width:S


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1
    .param p1, "nameA"    # Ljava/lang/String;
    .param p2, "widthA"    # I

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/cerience/reader/pdf/BuiltinFontWidth;->name:Ljava/lang/String;

    .line 25
    int-to-short v0, p2

    iput-short v0, p0, Lcom/cerience/reader/pdf/BuiltinFontWidth;->width:S

    .line 26
    return-void
.end method


# virtual methods
.method getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/cerience/reader/pdf/BuiltinFontWidth;->name:Ljava/lang/String;

    return-object v0
.end method
