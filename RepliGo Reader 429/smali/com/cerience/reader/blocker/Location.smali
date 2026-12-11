.class public Lcom/cerience/reader/blocker/Location;
.super Ljava/lang/Object;
.source "Location.java"


# static fields
.field public static final OPT_CENTER:I = 0x1

.field public static final OPT_NONE:I = 0x0

.field public static final TYPE_IMAGE_RECT:I = 0x1

.field public static final TYPE_NONE:I = 0x0

.field public static final TYPE_PAGE_BOTTOM:I = 0x6

.field public static final TYPE_PAGE_OFFSET:I = 0x7

.field public static final TYPE_PAGE_RECT:I = 0x8

.field public static final TYPE_PAGE_TOP:I = 0x9

.field public static final TYPE_PDF_POINT:I = 0xa

.field public static final TYPE_TEXT_RANGE:I = 0x4

.field public static final TYPE_TEXT_RECT:I = 0x5

.field public static final TYPE_TEXT_SEARCH:I = 0x2

.field public static final TYPE_TEXT_TTS:I = 0x3


# instance fields
.field private object:Ljava/lang/Object;

.field private opt:I

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-virtual {p0}, Lcom/cerience/reader/blocker/Location;->reset()V

    .line 40
    return-void
.end method


# virtual methods
.method public getOptions()I
    .locals 1

    .prologue
    .line 47
    iget v0, p0, Lcom/cerience/reader/blocker/Location;->opt:I

    return v0
.end method

.method public getPoint()Lcom/cerience/reader/render/XYPoint;
    .locals 1

    .prologue
    .line 51
    iget-object v0, p0, Lcom/cerience/reader/blocker/Location;->object:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/render/XYPoint;

    return-object v0
.end method

.method public getRange()Lcom/cerience/reader/blocker/ObjRange;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/cerience/reader/blocker/Location;->object:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/blocker/ObjRange;

    return-object v0
.end method

.method public getRect()Lcom/cerience/reader/render/XYRect;
    .locals 1

    .prologue
    .line 59
    iget-object v0, p0, Lcom/cerience/reader/blocker/Location;->object:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/render/XYRect;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lcom/cerience/reader/blocker/Location;->object:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 43
    iget v0, p0, Lcom/cerience/reader/blocker/Location;->type:I

    return v0
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 67
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/blocker/Location;->type:I

    .line 68
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/blocker/Location;->object:Ljava/lang/Object;

    .line 69
    return-void
.end method

.method public set(ILjava/lang/Object;I)V
    .locals 0
    .param p1, "typeA"    # I
    .param p2, "objectA"    # Ljava/lang/Object;
    .param p3, "optA"    # I

    .prologue
    .line 72
    iput p1, p0, Lcom/cerience/reader/blocker/Location;->type:I

    .line 73
    iput-object p2, p0, Lcom/cerience/reader/blocker/Location;->object:Ljava/lang/Object;

    .line 74
    iput p3, p0, Lcom/cerience/reader/blocker/Location;->opt:I

    .line 75
    return-void
.end method
