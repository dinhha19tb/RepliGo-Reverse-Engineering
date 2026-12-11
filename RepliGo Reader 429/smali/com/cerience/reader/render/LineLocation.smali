.class public Lcom/cerience/reader/render/LineLocation;
.super Ljava/lang/Object;
.source "LineLocation.java"


# static fields
.field public static final LOCTYPEGRAPHIC:I = 0x1

.field public static final LOCTYPETABLE:I = 0x2

.field public static final LOCTYPETEXTLINE:I


# instance fields
.field public blockNumber:I

.field public lineNumber:I

.field public type:I

.field public xBegin:I

.field public xEnd:I

.field public yBegin:I

.field public yEnd:I


# direct methods
.method constructor <init>(IIIIIII)V
    .locals 0
    .param p1, "xBeginA"    # I
    .param p2, "yBeginA"    # I
    .param p3, "xEndA"    # I
    .param p4, "yEndA"    # I
    .param p5, "typeA"    # I
    .param p6, "blockNumberA"    # I
    .param p7, "lineNumberA"    # I

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/cerience/reader/render/LineLocation;->xBegin:I

    .line 30
    iput p2, p0, Lcom/cerience/reader/render/LineLocation;->yBegin:I

    .line 31
    iput p3, p0, Lcom/cerience/reader/render/LineLocation;->xEnd:I

    .line 32
    iput p4, p0, Lcom/cerience/reader/render/LineLocation;->yEnd:I

    .line 33
    iput p5, p0, Lcom/cerience/reader/render/LineLocation;->type:I

    .line 34
    iput p6, p0, Lcom/cerience/reader/render/LineLocation;->blockNumber:I

    .line 35
    iput p7, p0, Lcom/cerience/reader/render/LineLocation;->lineNumber:I

    .line 36
    return-void
.end method
