.class public abstract enum Lcom/microsoft/live/ApiRequest$Redirects;
.super Ljava/lang/Enum;
.source "ApiRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/ApiRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4409
    name = "Redirects"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/ApiRequest$Redirects;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/ApiRequest$Redirects;

.field public static final enum SUPPRESS:Lcom/microsoft/live/ApiRequest$Redirects;

.field public static final enum UNSUPPRESSED:Lcom/microsoft/live/ApiRequest$Redirects;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 41
    new-instance v0, Lcom/microsoft/live/ApiRequest$Redirects$1;

    const-string v1, "SUPPRESS"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/ApiRequest$Redirects$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/ApiRequest$Redirects;->SUPPRESS:Lcom/microsoft/live/ApiRequest$Redirects;

    .line 46
    new-instance v0, Lcom/microsoft/live/ApiRequest$Redirects$2;

    const-string v1, "UNSUPPRESSED"

    invoke-direct {v0, v1, v3}, Lcom/microsoft/live/ApiRequest$Redirects$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/ApiRequest$Redirects;->UNSUPPRESSED:Lcom/microsoft/live/ApiRequest$Redirects;

    .line 40
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/microsoft/live/ApiRequest$Redirects;

    sget-object v1, Lcom/microsoft/live/ApiRequest$Redirects;->SUPPRESS:Lcom/microsoft/live/ApiRequest$Redirects;

    aput-object v1, v0, v2

    sget-object v1, Lcom/microsoft/live/ApiRequest$Redirects;->UNSUPPRESSED:Lcom/microsoft/live/ApiRequest$Redirects;

    aput-object v1, v0, v3

    sput-object v0, Lcom/microsoft/live/ApiRequest$Redirects;->ENUM$VALUES:[Lcom/microsoft/live/ApiRequest$Redirects;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/microsoft/live/ApiRequest$Redirects;)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/ApiRequest$Redirects;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$3(Lcom/microsoft/live/UriBuilder;Ljava/lang/Boolean;)V
    .locals 0

    .prologue
    .line 59
    invoke-static {p0, p1}, Lcom/microsoft/live/ApiRequest$Redirects;->setQueryParameterOn(Lcom/microsoft/live/UriBuilder;Ljava/lang/Boolean;)V

    return-void
.end method

.method private static setQueryParameterOn(Lcom/microsoft/live/UriBuilder;Ljava/lang/Boolean;)V
    .locals 2
    .param p0, "builder"    # Lcom/microsoft/live/UriBuilder;
    .param p1, "value"    # Ljava/lang/Boolean;

    .prologue
    .line 63
    const-string v0, "suppress_redirects"

    invoke-virtual {p0, v0}, Lcom/microsoft/live/UriBuilder;->removeQueryParametersWithKey(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    .line 64
    const-string v0, "suppress_redirects"

    invoke-virtual {p1}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/microsoft/live/UriBuilder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    .line 65
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/ApiRequest$Redirects;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/ApiRequest$Redirects;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/ApiRequest$Redirects;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/ApiRequest$Redirects;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/ApiRequest$Redirects;->ENUM$VALUES:[Lcom/microsoft/live/ApiRequest$Redirects;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/ApiRequest$Redirects;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method protected abstract setQueryParameterOn(Lcom/microsoft/live/UriBuilder;)V
.end method
