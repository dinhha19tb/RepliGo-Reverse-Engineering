.class Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;
.super Ljava/lang/Object;
.source "GfxState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/GfxState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GfxBlendModeInfo"
.end annotation


# instance fields
.field mode:I

.field name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .param p1, "nameA"    # Ljava/lang/String;
    .param p2, "modeA"    # I

    .prologue
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;->name:Ljava/lang/String;

    .line 50
    iput p2, p0, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;->mode:I

    .line 51
    return-void
.end method
