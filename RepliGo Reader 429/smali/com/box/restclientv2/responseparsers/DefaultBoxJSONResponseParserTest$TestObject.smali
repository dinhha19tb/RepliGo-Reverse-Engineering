.class Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;
.super Ljava/lang/Object;
.source "DefaultBoxJSONResponseParserTest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TestObject"
.end annotation


# instance fields
.field private fieldA:Ljava/lang/String;

.field private fieldB:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "fieldA"    # Ljava/lang/String;
    .param p2, "fieldB"    # Ljava/lang/String;

    .prologue
    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->fieldA:Ljava/lang/String;

    .line 71
    iput-object p2, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->fieldB:Ljava/lang/String;

    .line 72
    return-void
.end method


# virtual methods
.method getFieldAWithAnnotation()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "fieldA"
    .end annotation

    .prologue
    .line 76
    iget-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->fieldA:Ljava/lang/String;

    return-object v0
.end method

.method getFieldB()Ljava/lang/String;
    .locals 1

    .prologue
    .line 85
    iget-object v0, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->fieldB:Ljava/lang/String;

    return-object v0
.end method

.method setFieldAWithAnnotation(Ljava/lang/String;)V
    .locals 0
    .param p1, "fieldA"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "fieldA"
    .end annotation

    .prologue
    .line 81
    iput-object p1, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->fieldA:Ljava/lang/String;

    .line 82
    return-void
.end method

.method setFieldB(Ljava/lang/String;)V
    .locals 0
    .param p1, "fieldB"    # Ljava/lang/String;

    .prologue
    .line 89
    iput-object p1, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->fieldB:Ljava/lang/String;

    .line 90
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"fieldA\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->fieldA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"fieldB\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParserTest$TestObject;->fieldB:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
