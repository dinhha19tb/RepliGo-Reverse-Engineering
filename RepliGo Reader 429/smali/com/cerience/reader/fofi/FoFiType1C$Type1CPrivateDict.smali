.class Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;
.super Ljava/lang/Object;
.source "FoFiType1C.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/fofi/FoFiType1C;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Type1CPrivateDict"
.end annotation


# instance fields
.field fontMatrix:[D

.field subrsOffset:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    const/4 v0, 0x6

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;->fontMatrix:[D

    .line 74
    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;)V
    .locals 0

    .prologue
    .line 74
    invoke-direct {p0}, Lcom/cerience/reader/fofi/FoFiType1C$Type1CPrivateDict;-><init>()V

    return-void
.end method
