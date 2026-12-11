.class public Lcom/cerience/reader/blocker/PageRect;
.super Ljava/lang/Object;
.source "PageRect.java"


# static fields
.field public static final GOTO:I = 0x3

.field public static final NONE:I = 0x0

.field public static final SEARCH:I = 0x2

.field public static final SELECTION:I = 0x1

.field public static final URL:I = 0x4


# instance fields
.field public baselines:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public charEnd:I

.field public charStart:I

.field public link:Lcom/cerience/reader/pdf/LinkAction;

.field public rects:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation
.end field

.field public str:Ljava/lang/String;

.field public type:I

.field public wModes:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    .line 37
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/blocker/PageRect;->type:I

    .line 38
    return-void
.end method

.method public constructor <init>(Ljava/util/Vector;I)V
    .locals 0
    .param p2, "typeA"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 40
    .local p1, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    .line 42
    iput p2, p0, Lcom/cerience/reader/blocker/PageRect;->type:I

    .line 43
    return-void
.end method

.method public constructor <init>(Ljava/util/Vector;Lcom/cerience/reader/pdf/LinkAction;III)V
    .locals 0
    .param p2, "linkA"    # Lcom/cerience/reader/pdf/LinkAction;
    .param p3, "typeA"    # I
    .param p4, "charStartA"    # I
    .param p5, "charEndA"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;",
            "Lcom/cerience/reader/pdf/LinkAction;",
            "III)V"
        }
    .end annotation

    .prologue
    .line 46
    .local p1, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    .line 48
    iput-object p2, p0, Lcom/cerience/reader/blocker/PageRect;->link:Lcom/cerience/reader/pdf/LinkAction;

    .line 49
    iput p3, p0, Lcom/cerience/reader/blocker/PageRect;->type:I

    .line 50
    iput p4, p0, Lcom/cerience/reader/blocker/PageRect;->charStart:I

    .line 51
    iput p5, p0, Lcom/cerience/reader/blocker/PageRect;->charEnd:I

    .line 52
    return-void
.end method

.method public constructor <init>(Ljava/util/Vector;Ljava/lang/String;III)V
    .locals 0
    .param p2, "uriA"    # Ljava/lang/String;
    .param p3, "typeA"    # I
    .param p4, "charStartA"    # I
    .param p5, "charEndA"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;",
            "Ljava/lang/String;",
            "III)V"
        }
    .end annotation

    .prologue
    .line 55
    .local p1, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    .line 57
    iput-object p2, p0, Lcom/cerience/reader/blocker/PageRect;->str:Ljava/lang/String;

    .line 58
    iput p3, p0, Lcom/cerience/reader/blocker/PageRect;->type:I

    .line 59
    iput p4, p0, Lcom/cerience/reader/blocker/PageRect;->charStart:I

    .line 60
    iput p5, p0, Lcom/cerience/reader/blocker/PageRect;->charEnd:I

    .line 61
    return-void
.end method

.method public constructor <init>(Ljava/util/Vector;Ljava/util/Vector;Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 0
    .param p4, "strA"    # Ljava/lang/String;
    .param p5, "typeA"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 63
    .local p1, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .local p2, "baselinesA":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    .local p3, "wModesA":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    .line 65
    iput-object p2, p0, Lcom/cerience/reader/blocker/PageRect;->baselines:Ljava/util/Vector;

    .line 66
    iput-object p3, p0, Lcom/cerience/reader/blocker/PageRect;->wModes:Ljava/util/Vector;

    .line 67
    iput-object p4, p0, Lcom/cerience/reader/blocker/PageRect;->str:Ljava/lang/String;

    .line 68
    iput p5, p0, Lcom/cerience/reader/blocker/PageRect;->type:I

    .line 69
    return-void
.end method
