.class public Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;
.super Lcom/cerience/reader/cpdf/ParseObject;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseInteger"
.end annotation


# instance fields
.field value:J


# direct methods
.method constructor <init>(J)V
    .locals 1
    .param p1, "v"    # J

    .prologue
    .line 126
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/ParseObject;-><init>(Ljava/lang/Object;)V

    .line 127
    iput-wide p1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;->value:J

    .line 128
    return-void
.end method

.method constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 118
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject;-><init>(Ljava/lang/Object;)V

    .line 119
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 120
    check-cast p1, Ljava/lang/Integer;

    .end local p1    # "obj":Ljava/lang/Object;
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;->value:J

    .line 123
    :cond_0
    :goto_0
    return-void

    .line 121
    .restart local p1    # "obj":Ljava/lang/Object;
    :cond_1
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 122
    check-cast p1, Ljava/lang/Long;

    .end local p1    # "obj":Ljava/lang/Object;
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;->value:J

    goto :goto_0
.end method


# virtual methods
.method getInt()J
    .locals 2

    .prologue
    .line 131
    iget-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;->value:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 135
    iget-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;->value:J

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .locals 2
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 139
    iget-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;->value:J

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 140
    return-void
.end method
