.class Lcom/cerience/reader/pdf/Annot$NextLineParams;
.super Ljava/lang/Object;
.source "Annot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/Annot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NextLineParams"
.end annotation


# instance fields
.field end:I

.field next:I

.field width:D


# direct methods
.method constructor <init>(IDI)V
    .locals 0
    .param p1, "endA"    # I
    .param p2, "widthA"    # D
    .param p4, "nextA"    # I

    .prologue
    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput p1, p0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->end:I

    .line 67
    iput-wide p2, p0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->width:D

    .line 68
    iput p4, p0, Lcom/cerience/reader/pdf/Annot$NextLineParams;->next:I

    .line 69
    return-void
.end method
