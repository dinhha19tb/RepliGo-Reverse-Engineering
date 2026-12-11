.class Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;
.super Ljava/lang/Object;
.source "Gfx8BitFont.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/Gfx8BitFont;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StdFontMapEntry"
.end annotation


# instance fields
.field altName:Ljava/lang/String;

.field properName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "altNameA"    # Ljava/lang/String;
    .param p2, "properNameA"    # Ljava/lang/String;

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;->altName:Ljava/lang/String;

    .line 52
    iput-object p2, p0, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;->properName:Ljava/lang/String;

    .line 53
    return-void
.end method
