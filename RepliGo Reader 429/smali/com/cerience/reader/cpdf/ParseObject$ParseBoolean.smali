.class public Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;
.super Lcom/cerience/reader/cpdf/ParseObject;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseBoolean"
.end annotation


# instance fields
.field flag:Z


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 91
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject;-><init>(Ljava/lang/Object;)V

    .line 92
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 93
    check-cast p1, Ljava/lang/Boolean;

    .end local p1    # "obj":Ljava/lang/Object;
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;->flag:Z

    .line 94
    :cond_0
    return-void
.end method


# virtual methods
.method isClear()Z
    .locals 1

    .prologue
    .line 101
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;->flag:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method isSet()Z
    .locals 1

    .prologue
    .line 97
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;->flag:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 105
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;->flag:Z

    if-eqz v0, :cond_0

    const-string v0, "true"

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "false"

    goto :goto_0
.end method

.method public writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .locals 1
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 109
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;->flag:Z

    if-eqz v0, :cond_0

    const-string v0, "true"

    :goto_0
    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 110
    return-void

    .line 109
    :cond_0
    const-string v0, "false"

    goto :goto_0
.end method
