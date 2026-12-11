.class enum Lcom/microsoft/live/ApiRequest$ResponseCodes$2;
.super Lcom/microsoft/live/ApiRequest$ResponseCodes;
.source "ApiRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/ApiRequest$ResponseCodes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 74
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/microsoft/live/ApiRequest$ResponseCodes;-><init>(Ljava/lang/String;ILcom/microsoft/live/ApiRequest$ResponseCodes;)V

    .line 1
    return-void
.end method


# virtual methods
.method protected setQueryParameterOn(Lcom/microsoft/live/UriBuilder;)V
    .locals 1
    .param p1, "builder"    # Lcom/microsoft/live/UriBuilder;

    .prologue
    .line 77
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lcom/microsoft/live/ApiRequest$ResponseCodes;->access$3(Lcom/microsoft/live/UriBuilder;Ljava/lang/Boolean;)V

    .line 78
    return-void
.end method
