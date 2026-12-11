.class abstract enum Lcom/microsoft/live/LiveConnectClient$SessionState;
.super Ljava/lang/Enum;
.source "LiveConnectClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x440a
    name = "SessionState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/LiveConnectClient$SessionState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/LiveConnectClient$SessionState;

.field public static final enum LOGGED_IN:Lcom/microsoft/live/LiveConnectClient$SessionState;

.field public static final enum LOGGED_OUT:Lcom/microsoft/live/LiveConnectClient$SessionState;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 273
    new-instance v0, Lcom/microsoft/live/LiveConnectClient$SessionState$1;

    const-string v1, "LOGGED_IN"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/LiveConnectClient$SessionState$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/LiveConnectClient$SessionState;->LOGGED_IN:Lcom/microsoft/live/LiveConnectClient$SessionState;

    .line 279
    new-instance v0, Lcom/microsoft/live/LiveConnectClient$SessionState$2;

    const-string v1, "LOGGED_OUT"

    invoke-direct {v0, v1, v3}, Lcom/microsoft/live/LiveConnectClient$SessionState$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/LiveConnectClient$SessionState;->LOGGED_OUT:Lcom/microsoft/live/LiveConnectClient$SessionState;

    .line 272
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/microsoft/live/LiveConnectClient$SessionState;

    sget-object v1, Lcom/microsoft/live/LiveConnectClient$SessionState;->LOGGED_IN:Lcom/microsoft/live/LiveConnectClient$SessionState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/microsoft/live/LiveConnectClient$SessionState;->LOGGED_OUT:Lcom/microsoft/live/LiveConnectClient$SessionState;

    aput-object v1, v0, v3

    sput-object v0, Lcom/microsoft/live/LiveConnectClient$SessionState;->ENUM$VALUES:[Lcom/microsoft/live/LiveConnectClient$SessionState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 272
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/microsoft/live/LiveConnectClient$SessionState;)V
    .locals 0

    .prologue
    .line 272
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveConnectClient$SessionState;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/LiveConnectClient$SessionState;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/LiveConnectClient$SessionState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/LiveConnectClient$SessionState;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/LiveConnectClient$SessionState;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/LiveConnectClient$SessionState;->ENUM$VALUES:[Lcom/microsoft/live/LiveConnectClient$SessionState;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/LiveConnectClient$SessionState;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public abstract check()V
.end method
