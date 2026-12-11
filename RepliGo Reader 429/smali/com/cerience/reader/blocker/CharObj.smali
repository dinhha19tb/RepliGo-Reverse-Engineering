.class public Lcom/cerience/reader/blocker/CharObj;
.super Ljava/lang/Object;
.source "CharObj.java"


# static fields
.field public static final CHARFLAG_ENDUNDERLINE:I = 0x20

.field public static final CHARFLAG_HYPEN:I = 0x40

.field public static final CHARFLAG_STARTUNDERLINE:I = 0x1


# instance fields
.field public baseline:I

.field public flags:I

.field public fontSize:I

.field public glyphValue:C

.field public index:I

.field public nextChar:Lcom/cerience/reader/blocker/CharObj;

.field public prevChar:Lcom/cerience/reader/blocker/CharObj;

.field public reflowXBegin:I

.field public reflowXEnd:I

.field public reflowYBegin:I

.field public reflowYEnd:I

.field public textObj:Lcom/cerience/reader/render/TextObj;

.field public unicodeValue:C

.field public xBegin:I

.field public xEnd:I

.field public yBegin:I

.field public yEnd:I


# direct methods
.method public constructor <init>(IIIIICCLcom/cerience/reader/render/TextObj;)V
    .locals 1
    .param p1, "xBeginA"    # I
    .param p2, "yBeginA"    # I
    .param p3, "xEndA"    # I
    .param p4, "yEndA"    # I
    .param p5, "baselineA"    # I
    .param p6, "unicodeValueA"    # C
    .param p7, "glyphValueA"    # C
    .param p8, "textObjA"    # Lcom/cerience/reader/render/TextObj;

    .prologue
    const/4 v0, 0x0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object v0, p0, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 33
    iput-object v0, p0, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    .line 41
    iput p1, p0, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    .line 42
    iput p2, p0, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    .line 43
    iput p3, p0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    .line 44
    iput p4, p0, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    .line 45
    iput p5, p0, Lcom/cerience/reader/blocker/CharObj;->baseline:I

    .line 46
    iput-char p6, p0, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    .line 47
    iput-char p7, p0, Lcom/cerience/reader/blocker/CharObj;->glyphValue:C

    .line 48
    iput-object p8, p0, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    .line 49
    invoke-virtual {p8}, Lcom/cerience/reader/render/TextObj;->getFontSize()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/blocker/CharObj;->fontSize:I

    .line 50
    return-void
.end method
