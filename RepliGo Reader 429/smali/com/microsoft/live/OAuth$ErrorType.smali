.class public final enum Lcom/microsoft/live/OAuth$ErrorType;
.super Ljava/lang/Enum;
.source "OAuth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/OAuth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ErrorType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/OAuth$ErrorType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/OAuth$ErrorType;

.field public static final enum INVALID_CLIENT:Lcom/microsoft/live/OAuth$ErrorType;

.field public static final enum INVALID_GRANT:Lcom/microsoft/live/OAuth$ErrorType;

.field public static final enum INVALID_REQUEST:Lcom/microsoft/live/OAuth$ErrorType;

.field public static final enum INVALID_SCOPE:Lcom/microsoft/live/OAuth$ErrorType;

.field public static final enum UNAUTHORIZED_CLIENT:Lcom/microsoft/live/OAuth$ErrorType;

.field public static final enum UNSUPPORTED_GRANT_TYPE:Lcom/microsoft/live/OAuth$ErrorType;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 24
    new-instance v0, Lcom/microsoft/live/OAuth$ErrorType;

    const-string v1, "INVALID_CLIENT"

    invoke-direct {v0, v1, v3}, Lcom/microsoft/live/OAuth$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 36
    sput-object v0, Lcom/microsoft/live/OAuth$ErrorType;->INVALID_CLIENT:Lcom/microsoft/live/OAuth$ErrorType;

    .line 38
    new-instance v0, Lcom/microsoft/live/OAuth$ErrorType;

    const-string v1, "INVALID_GRANT"

    invoke-direct {v0, v1, v4}, Lcom/microsoft/live/OAuth$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 45
    sput-object v0, Lcom/microsoft/live/OAuth$ErrorType;->INVALID_GRANT:Lcom/microsoft/live/OAuth$ErrorType;

    .line 47
    new-instance v0, Lcom/microsoft/live/OAuth$ErrorType;

    const-string v1, "INVALID_REQUEST"

    invoke-direct {v0, v1, v5}, Lcom/microsoft/live/OAuth$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 54
    sput-object v0, Lcom/microsoft/live/OAuth$ErrorType;->INVALID_REQUEST:Lcom/microsoft/live/OAuth$ErrorType;

    .line 56
    new-instance v0, Lcom/microsoft/live/OAuth$ErrorType;

    const-string v1, "INVALID_SCOPE"

    invoke-direct {v0, v1, v6}, Lcom/microsoft/live/OAuth$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 60
    sput-object v0, Lcom/microsoft/live/OAuth$ErrorType;->INVALID_SCOPE:Lcom/microsoft/live/OAuth$ErrorType;

    .line 62
    new-instance v0, Lcom/microsoft/live/OAuth$ErrorType;

    const-string v1, "UNAUTHORIZED_CLIENT"

    invoke-direct {v0, v1, v7}, Lcom/microsoft/live/OAuth$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 66
    sput-object v0, Lcom/microsoft/live/OAuth$ErrorType;->UNAUTHORIZED_CLIENT:Lcom/microsoft/live/OAuth$ErrorType;

    .line 68
    new-instance v0, Lcom/microsoft/live/OAuth$ErrorType;

    const-string v1, "UNSUPPORTED_GRANT_TYPE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/OAuth$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 72
    sput-object v0, Lcom/microsoft/live/OAuth$ErrorType;->UNSUPPORTED_GRANT_TYPE:Lcom/microsoft/live/OAuth$ErrorType;

    .line 23
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/microsoft/live/OAuth$ErrorType;

    sget-object v1, Lcom/microsoft/live/OAuth$ErrorType;->INVALID_CLIENT:Lcom/microsoft/live/OAuth$ErrorType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/microsoft/live/OAuth$ErrorType;->INVALID_GRANT:Lcom/microsoft/live/OAuth$ErrorType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/microsoft/live/OAuth$ErrorType;->INVALID_REQUEST:Lcom/microsoft/live/OAuth$ErrorType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/microsoft/live/OAuth$ErrorType;->INVALID_SCOPE:Lcom/microsoft/live/OAuth$ErrorType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/microsoft/live/OAuth$ErrorType;->UNAUTHORIZED_CLIENT:Lcom/microsoft/live/OAuth$ErrorType;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/microsoft/live/OAuth$ErrorType;->UNSUPPORTED_GRANT_TYPE:Lcom/microsoft/live/OAuth$ErrorType;

    aput-object v2, v0, v1

    sput-object v0, Lcom/microsoft/live/OAuth$ErrorType;->ENUM$VALUES:[Lcom/microsoft/live/OAuth$ErrorType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/OAuth$ErrorType;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/OAuth$ErrorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/OAuth$ErrorType;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/OAuth$ErrorType;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/OAuth$ErrorType;->ENUM$VALUES:[Lcom/microsoft/live/OAuth$ErrorType;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/OAuth$ErrorType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
