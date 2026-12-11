.class public Lcom/google/api/services/drive/Drive$About$Get;
.super Lcom/google/api/services/drive/DriveRequest;
.source "Drive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/Drive$About;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Get"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/api/services/drive/DriveRequest",
        "<",
        "Lcom/google/api/services/drive/model/About;",
        ">;"
    }
.end annotation


# static fields
.field private static final REST_PATH:Ljava/lang/String; = "about"


# instance fields
.field private includeSubscribed:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private maxChangeIdCount:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private startChangeId:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field final synthetic this$1:Lcom/google/api/services/drive/Drive$About;


# direct methods
.method constructor <init>(Lcom/google/api/services/drive/Drive$About;)V
    .locals 6

    .prologue
    .line 190
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$About$Get;->this$1:Lcom/google/api/services/drive/Drive$About;

    .line 191
    iget-object v1, p1, Lcom/google/api/services/drive/Drive$About;->this$0:Lcom/google/api/services/drive/Drive;

    const-string v2, "GET"

    const-string v3, "about"

    const/4 v4, 0x0

    const-class v5, Lcom/google/api/services/drive/model/About;

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/api/services/drive/DriveRequest;-><init>(Lcom/google/api/services/drive/Drive;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    .line 192
    return-void
.end method


# virtual methods
.method public buildHttpRequestUsingHead()Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 201
    invoke-super {p0}, Lcom/google/api/services/drive/DriveRequest;->buildHttpRequestUsingHead()Lcom/google/api/client/http/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public executeUsingHead()Lcom/google/api/client/http/HttpResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 196
    invoke-super {p0}, Lcom/google/api/services/drive/DriveRequest;->executeUsingHead()Lcom/google/api/client/http/HttpResponse;

    move-result-object v0

    return-object v0
.end method

.method public getIncludeSubscribed()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 252
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$About$Get;->includeSubscribed:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getMaxChangeIdCount()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 301
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$About$Get;->maxChangeIdCount:Ljava/lang/Long;

    return-object v0
.end method

.method public getStartChangeId()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 317
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$About$Get;->startChangeId:Ljava/lang/Long;

    return-object v0
.end method

.method public isIncludeSubscribed()Z
    .locals 2

    .prologue
    .line 288
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$About$Get;->includeSubscribed:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/api/services/drive/Drive$About$Get;->includeSubscribed:Ljava/lang/Boolean;

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_1

    .line 289
    :cond_0
    const/4 v0, 0x1

    .line 291
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$About$Get;->includeSubscribed:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method public setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 1

    .prologue
    .line 206
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$About$Get;

    return-object v0
.end method

.method public bridge synthetic setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 186
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$About$Get;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;

    move-result-object v0

    return-object v0
.end method

.method public setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 1

    .prologue
    .line 211
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$About$Get;

    return-object v0
.end method

.method public bridge synthetic setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 186
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$About$Get;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;

    move-result-object v0

    return-object v0
.end method

.method public setIncludeSubscribed(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 0

    .prologue
    .line 261
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$About$Get;->includeSubscribed:Ljava/lang/Boolean;

    .line 262
    return-object p0
.end method

.method public setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 1

    .prologue
    .line 216
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$About$Get;

    return-object v0
.end method

.method public bridge synthetic setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 186
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$About$Get;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;

    move-result-object v0

    return-object v0
.end method

.method public setMaxChangeIdCount(Ljava/lang/Long;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 0

    .prologue
    .line 306
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$About$Get;->maxChangeIdCount:Ljava/lang/Long;

    .line 307
    return-object p0
.end method

.method public setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 1

    .prologue
    .line 221
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$About$Get;

    return-object v0
.end method

.method public bridge synthetic setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 186
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$About$Get;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;

    move-result-object v0

    return-object v0
.end method

.method public setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 1

    .prologue
    .line 226
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$About$Get;

    return-object v0
.end method

.method public bridge synthetic setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 186
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$About$Get;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$About$Get;

    move-result-object v0

    return-object v0
.end method

.method public setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 1

    .prologue
    .line 231
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$About$Get;

    return-object v0
.end method

.method public bridge synthetic setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 186
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$About$Get;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;

    move-result-object v0

    return-object v0
.end method

.method public setStartChangeId(Ljava/lang/Long;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 0

    .prologue
    .line 322
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$About$Get;->startChangeId:Ljava/lang/Long;

    .line 323
    return-object p0
.end method

.method public setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;
    .locals 1

    .prologue
    .line 236
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/Drive$About$Get;

    return-object v0
.end method

.method public bridge synthetic setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 1

    .prologue
    .line 186
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$About$Get;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$About$Get;

    move-result-object v0

    return-object v0
.end method
