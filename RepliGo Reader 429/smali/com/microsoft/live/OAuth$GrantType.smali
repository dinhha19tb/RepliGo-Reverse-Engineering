.class public final enum Lcom/microsoft/live/OAuth$GrantType;
.super Ljava/lang/Enum;
.source "OAuth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/OAuth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "GrantType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/OAuth$GrantType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AUTHORIZATION_CODE:Lcom/microsoft/live/OAuth$GrantType;

.field public static final enum CLIENT_CREDENTIALS:Lcom/microsoft/live/OAuth$GrantType;

.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/OAuth$GrantType;

.field public static final enum PASSWORD:Lcom/microsoft/live/OAuth$GrantType;

.field public static final enum REFRESH_TOKEN:Lcom/microsoft/live/OAuth$GrantType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 76
    new-instance v0, Lcom/microsoft/live/OAuth$GrantType;

    const-string v1, "AUTHORIZATION_CODE"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/OAuth$GrantType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/OAuth$GrantType;->AUTHORIZATION_CODE:Lcom/microsoft/live/OAuth$GrantType;

    .line 77
    new-instance v0, Lcom/microsoft/live/OAuth$GrantType;

    const-string v1, "CLIENT_CREDENTIALS"

    invoke-direct {v0, v1, v3}, Lcom/microsoft/live/OAuth$GrantType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/OAuth$GrantType;->CLIENT_CREDENTIALS:Lcom/microsoft/live/OAuth$GrantType;

    .line 78
    new-instance v0, Lcom/microsoft/live/OAuth$GrantType;

    const-string v1, "PASSWORD"

    invoke-direct {v0, v1, v4}, Lcom/microsoft/live/OAuth$GrantType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/OAuth$GrantType;->PASSWORD:Lcom/microsoft/live/OAuth$GrantType;

    .line 79
    new-instance v0, Lcom/microsoft/live/OAuth$GrantType;

    const-string v1, "REFRESH_TOKEN"

    invoke-direct {v0, v1, v5}, Lcom/microsoft/live/OAuth$GrantType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/OAuth$GrantType;->REFRESH_TOKEN:Lcom/microsoft/live/OAuth$GrantType;

    .line 75
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/microsoft/live/OAuth$GrantType;

    sget-object v1, Lcom/microsoft/live/OAuth$GrantType;->AUTHORIZATION_CODE:Lcom/microsoft/live/OAuth$GrantType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/microsoft/live/OAuth$GrantType;->CLIENT_CREDENTIALS:Lcom/microsoft/live/OAuth$GrantType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/microsoft/live/OAuth$GrantType;->PASSWORD:Lcom/microsoft/live/OAuth$GrantType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/microsoft/live/OAuth$GrantType;->REFRESH_TOKEN:Lcom/microsoft/live/OAuth$GrantType;

    aput-object v1, v0, v5

    sput-object v0, Lcom/microsoft/live/OAuth$GrantType;->ENUM$VALUES:[Lcom/microsoft/live/OAuth$GrantType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 75
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/OAuth$GrantType;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/OAuth$GrantType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/OAuth$GrantType;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/OAuth$GrantType;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/OAuth$GrantType;->ENUM$VALUES:[Lcom/microsoft/live/OAuth$GrantType;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/OAuth$GrantType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
