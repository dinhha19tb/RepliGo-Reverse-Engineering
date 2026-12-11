.class public Lcom/cerience/reader/cpdf/PdfField$FieldValue;
.super Ljava/lang/Object;
.source "PdfField.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FieldValue"
.end annotation


# instance fields
.field private apName:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

.field private dirty:Z

.field private strArray:[Ljava/lang/String;

.field private strValue:Ljava/lang/String;

.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfField;


# direct methods
.method protected constructor <init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V
    .locals 1
    .param p2, "name"    # Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .prologue
    .line 155
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->this$0:Lcom/cerience/reader/cpdf/PdfField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->apName:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .line 157
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    .line 158
    return-void
.end method

.method protected constructor <init>(Lcom/cerience/reader/cpdf/PdfField;Ljava/lang/String;)V
    .locals 1
    .param p2, "str"    # Ljava/lang/String;

    .prologue
    .line 143
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->this$0:Lcom/cerience/reader/cpdf/PdfField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    if-eqz p2, :cond_0

    .line 145
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    .line 146
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    .line 147
    return-void
.end method

.method protected constructor <init>(Lcom/cerience/reader/cpdf/PdfField;[Ljava/lang/String;)V
    .locals 3
    .param p2, "array"    # [Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 148
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->this$0:Lcom/cerience/reader/cpdf/PdfField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    if-eqz p2, :cond_0

    .line 150
    array-length v0, p2

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    .line 151
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    array-length v1, p2

    invoke-static {p2, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 153
    :cond_0
    iput-boolean v2, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    .line 154
    return-void
.end method

.method private clearValue()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 291
    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    .line 292
    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    .line 293
    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->apName:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .line 294
    return-void
.end method


# virtual methods
.method public getArray()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 179
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    return-object v0
.end method

.method public getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    .locals 1

    .prologue
    .line 182
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->apName:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 176
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    return-object v0
.end method

.method public isArray()Z
    .locals 1

    .prologue
    .line 170
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDirty()Z
    .locals 1

    .prologue
    .line 161
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    return v0
.end method

.method public isName()Z
    .locals 1

    .prologue
    .line 173
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->apName:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isString()Z
    .locals 1

    .prologue
    .line 167
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setArray([Ljava/lang/String;)V
    .locals 6
    .param p1, "val"    # [Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 193
    const/4 v1, 0x0

    .line 194
    .local v1, "prev":[Ljava/lang/String;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 195
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    array-length v2, v2

    new-array v1, v2, [Ljava/lang/String;

    .line 196
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    array-length v3, v3

    invoke-static {v1, v5, v2, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 198
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->clearValue()V

    .line 199
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    .line 200
    if-eqz v1, :cond_4

    .line 201
    array-length v2, v1

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    array-length v3, v3

    if-eq v2, v3, :cond_2

    .line 202
    iput-boolean v4, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    .line 214
    :cond_1
    :goto_0
    return-void

    .line 204
    :cond_2
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 205
    aget-object v2, v1, v0

    if-eqz v2, :cond_3

    aget-object v2, v1, v0

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 206
    iput-boolean v4, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    goto :goto_0

    .line 204
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 211
    .end local v0    # "i":I
    :cond_4
    if-eqz p1, :cond_1

    .line 212
    iput-boolean v4, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    goto :goto_0
.end method

.method public setDirty(Z)V
    .locals 0
    .param p1, "flag"    # Z

    .prologue
    .line 164
    iput-boolean p1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    .line 165
    return-void
.end method

.method public setName(Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V
    .locals 2
    .param p1, "name"    # Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .prologue
    .line 217
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->apName:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .line 218
    .local v0, "prev":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->clearValue()V

    .line 219
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->apName:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .line 220
    if-eqz v0, :cond_0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->apName:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->equals(Lcom/cerience/reader/cpdf/ParseObject$ParseName;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 221
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    .line 222
    :cond_1
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 225
    new-instance v0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->setName(Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V

    .line 226
    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 1
    .param p1, "val"    # Ljava/lang/String;

    .prologue
    .line 186
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 187
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->dirty:Z

    .line 188
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->clearValue()V

    .line 189
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    .line 190
    return-void
.end method

.method public updateXfaAttribute(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/lang/String;Lcom/cerience/reader/cpdf/PdfField;)V
    .locals 5
    .param p1, "doc"    # Lorg/w3c/dom/Document;
    .param p2, "el"    # Lorg/w3c/dom/Element;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 280
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 281
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, p3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    :cond_0
    :goto_0
    return-void

    .line 282
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 283
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v0

    .line 284
    .local v0, "n":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, p3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 285
    .end local v0    # "n":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isArray()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getArray()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_0

    .line 286
    const-string v1, ""

    const-string v2, ""

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getArray()[Ljava/lang/String;

    move-result-object v3

    const-string v4, " "

    invoke-static {v1, v2, v3, v4}, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->wrap(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, p3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public updateXfaNode(Lorg/w3c/dom/Document;Lorg/w3c/dom/Node;Lcom/cerience/reader/cpdf/PdfField;)V
    .locals 9
    .param p1, "doc"    # Lorg/w3c/dom/Document;
    .param p2, "node"    # Lorg/w3c/dom/Node;
    .param p3, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 250
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 251
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Lorg/w3c/dom/Node;->setTextContent(Ljava/lang/String;)V

    .line 273
    :cond_0
    :goto_0
    return-void

    .line 252
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 253
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v2

    .line 254
    .local v2, "n":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    invoke-virtual {p3}, Lcom/cerience/reader/cpdf/PdfField;->isRadioButton()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {p3}, Lcom/cerience/reader/cpdf/PdfField;->isMerged()Z

    move-result v5

    if-nez v5, :cond_2

    .line 256
    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getString()Ljava/lang/String;

    move-result-object v4

    .line 257
    .local v4, "strVal":Ljava/lang/String;
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 258
    .local v1, "intVal":I
    add-int/lit8 v5, v1, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Lorg/w3c/dom/Node;->setTextContent(Ljava/lang/String;)V

    goto :goto_0

    .line 260
    .end local v1    # "intVal":I
    .end local v4    # "strVal":Ljava/lang/String;
    :cond_2
    const-string v5, "/Off"

    invoke-virtual {v2, v5}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->equals(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 261
    const-string v5, "0"

    invoke-interface {p2, v5}, Lorg/w3c/dom/Node;->setTextContent(Ljava/lang/String;)V

    goto :goto_0

    .line 263
    :cond_3
    const-string v5, "1"

    invoke-interface {p2, v5}, Lorg/w3c/dom/Node;->setTextContent(Ljava/lang/String;)V

    goto :goto_0

    .line 265
    .end local v2    # "n":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    :cond_4
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isArray()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getArray()[Ljava/lang/String;

    move-result-object v5

    array-length v5, v5

    if-lez v5, :cond_0

    .line 266
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getArray()[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v7, :cond_0

    aget-object v3, v6, v5

    .line 268
    .local v3, "str":Ljava/lang/String;
    const-string v8, "value"

    invoke-interface {p1, v8}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 269
    .local v0, "el":Lorg/w3c/dom/Element;
    invoke-interface {v0, v3}, Lorg/w3c/dom/Element;->setTextContent(Ljava/lang/String;)V

    .line 270
    invoke-interface {p2, v0}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 266
    add-int/lit8 v5, v5, 0x1

    goto :goto_1
.end method

.method public writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .locals 10
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v9, 0x0

    const/4 v5, 0x0

    .line 229
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 230
    if-eqz p2, :cond_1

    .line 231
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    invoke-virtual {p2, v4, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 247
    :cond_0
    :goto_0
    return-void

    .line 233
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strValue:Ljava/lang/String;

    invoke-static {v4, v9, v5}, Lcom/cerience/reader/cpdf/PdfUtils;->encodeText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    goto :goto_0

    .line 234
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 235
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->apName:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-virtual {v4, p1, v9}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    goto :goto_0

    .line 236
    :cond_3
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isArray()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 237
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    array-length v4, v4

    if-lez v4, :cond_5

    .line 238
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    array-length v4, v4

    new-array v0, v4, [Ljava/lang/String;

    .line 239
    .local v0, "array":[Ljava/lang/String;
    const/4 v1, 0x0

    .line 240
    .local v1, "i":I
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->strArray:[Ljava/lang/String;

    array-length v7, v6

    move v4, v5

    move v2, v1

    .end local v1    # "i":I
    .local v2, "i":I
    :goto_1
    if-lt v4, v7, :cond_4

    .line 242
    const-string v4, "["

    const-string v5, "]"

    const-string v6, " "

    invoke-static {v4, v5, v0, v6}, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->wrap(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    goto :goto_0

    .line 240
    :cond_4
    aget-object v3, v6, v4

    .line 241
    .local v3, "s":Ljava/lang/String;
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "i":I
    .restart local v1    # "i":I
    invoke-static {v3, v9, v5}, Lcom/cerience/reader/cpdf/PdfUtils;->encodeText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v2

    .line 240
    add-int/lit8 v4, v4, 0x1

    move v2, v1

    .end local v1    # "i":I
    .restart local v2    # "i":I
    goto :goto_1

    .line 244
    .end local v0    # "array":[Ljava/lang/String;
    .end local v2    # "i":I
    .end local v3    # "s":Ljava/lang/String;
    :cond_5
    const-string v4, "[]"

    invoke-interface {p1, v4}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    goto :goto_0
.end method
