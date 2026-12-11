.class public final enum Lcom/microsoft/live/OAuth$TokenType;
.super Ljava/lang/Enum;
.source "OAuth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/OAuth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TokenType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/OAuth$TokenType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BEARER:Lcom/microsoft/live/OAuth$TokenType;

.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/OAuth$TokenType;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 88
    new-instance v0, Lcom/microsoft/live/OAuth$TokenType;

    const-string v1, "BEARER"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/OAuth$TokenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/OAuth$TokenType;->BEARER:Lcom/microsoft/live/OAuth$TokenType;

    .line 87
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/microsoft/live/OAuth$TokenType;

    sget-object v1, Lcom/microsoft/live/OAuth$TokenType;->BEARER:Lcom/microsoft/live/OAuth$TokenType;

    aput-object v1, v0, v2

    sput-object v0, Lcom/microsoft/live/OAuth$TokenType;->ENUM$VALUES:[Lcom/microsoft/live/OAuth$TokenType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 87
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/OAuth$TokenType;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/OAuth$TokenType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/OAuth$TokenType;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/OAuth$TokenType;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/OAuth$TokenType;->ENUM$VALUES:[Lcom/microsoft/live/OAuth$TokenType;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/OAuth$TokenType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
