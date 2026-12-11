.class Lcom/microsoft/live/JsonEntity;
.super Lorg/apache/http/entity/StringEntity;
.source "JsonEntity.java"


# static fields
.field public static final CONTENT_TYPE:Ljava/lang/String; = "application/json;charset=UTF-8"


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 2
    .param p1, "body"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    .line 29
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    const-string v0, "application/json;charset=UTF-8"

    invoke-virtual {p0, v0}, Lcom/microsoft/live/JsonEntity;->setContentType(Ljava/lang/String;)V

    .line 32
    return-void
.end method
