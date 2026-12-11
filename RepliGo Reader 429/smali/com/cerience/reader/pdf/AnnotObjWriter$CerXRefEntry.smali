.class Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;
.super Ljava/lang/Object;
.source "AnnotObjWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/AnnotObjWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CerXRefEntry"
.end annotation


# static fields
.field static final ALLOCATED:I = 0x2

.field static final FREE:I = 0x1


# instance fields
.field gen:I

.field num:I

.field offset:I

.field type:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0
    .param p1, "typeA"    # I
    .param p2, "numA"    # I
    .param p3, "genA"    # I
    .param p4, "offsetA"    # I

    .prologue
    .line 1123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1124
    iput p1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->type:I

    .line 1125
    iput p2, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->num:I

    .line 1126
    iput p3, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->gen:I

    .line 1127
    iput p4, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$CerXRefEntry;->offset:I

    .line 1128
    return-void
.end method
