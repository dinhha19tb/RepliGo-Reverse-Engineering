.class Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;
.super Ljava/lang/Object;
.source "RenderOutputDev.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/RenderOutputDev;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RenderTransparencyGroup"
.end annotation


# instance fields
.field groupObj:Lcom/cerience/reader/render/GroupObj;

.field inTransparency:Z

.field next:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

.field objs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field

.field originalObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 1538
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1539
    return-void
.end method
