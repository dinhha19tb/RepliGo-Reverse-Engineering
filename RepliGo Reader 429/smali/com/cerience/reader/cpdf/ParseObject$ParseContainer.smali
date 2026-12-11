.class public abstract Lcom/cerience/reader/cpdf/ParseObject$ParseContainer;
.super Lcom/cerience/reader/cpdf/ParseObject;
.source "ParseObject.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ParseContainer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/cerience/reader/cpdf/ParseObject;",
        "Ljava/lang/Iterable",
        "<",
        "Lcom/cerience/reader/cpdf/ParseObject;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 257
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject;-><init>(Ljava/lang/Object;)V

    .line 258
    return-void
.end method

.method public static createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;
    .locals 1
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    .line 261
    instance-of v0, p0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v0, :cond_0

    .line 262
    new-instance v0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;-><init>(Ljava/lang/Object;)V

    .line 265
    :goto_0
    return-object v0

    .line 263
    :cond_0
    instance-of v0, p0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_1

    .line 264
    new-instance v0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    goto :goto_0

    .line 265
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method abstract addChild(Lcom/cerience/reader/cpdf/ParseObject$ParseName;Lcom/cerience/reader/cpdf/ParseObject;)V
.end method

.method abstract size()I
.end method
