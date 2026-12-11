.class public Lcom/cerience/reader/render/Fixed32;
.super Ljava/lang/Object;
.source "Fixed32.java"


# static fields
.field public static final ONE:I = 0x2710


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static tenThouToFP(I)I
    .locals 0
    .param p0, "tenThou"    # I

    .prologue
    .line 19
    return p0
.end method
