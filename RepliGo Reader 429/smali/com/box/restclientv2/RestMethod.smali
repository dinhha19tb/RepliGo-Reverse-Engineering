.class public final enum Lcom/box/restclientv2/RestMethod;
.super Ljava/lang/Enum;
.source "RestMethod.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/box/restclientv2/RestMethod;",
        ">;"
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$com$box$restclientv2$RestMethod:[I = null

.field public static final enum DELETE:Lcom/box/restclientv2/RestMethod;

.field private static final synthetic ENUM$VALUES:[Lcom/box/restclientv2/RestMethod;

.field public static final enum GET:Lcom/box/restclientv2/RestMethod;

.field private static final METHOD_DELETE:Ljava/lang/String; = "delete"

.field private static final METHOD_GET:Ljava/lang/String; = "get"

.field private static final METHOD_OPTIONS:Ljava/lang/String; = "options"

.field private static final METHOD_POST:Ljava/lang/String; = "post"

.field private static final METHOD_PUT:Ljava/lang/String; = "put"

.field public static final enum OPTIONS:Lcom/box/restclientv2/RestMethod;

.field public static final enum OTHERS:Lcom/box/restclientv2/RestMethod;

.field public static final enum POST:Lcom/box/restclientv2/RestMethod;

.field public static final enum PUT:Lcom/box/restclientv2/RestMethod;


# direct methods
.method static synthetic $SWITCH_TABLE$com$box$restclientv2$RestMethod()[I
    .locals 3

    .prologue
    .line 6
    sget-object v0, Lcom/box/restclientv2/RestMethod;->$SWITCH_TABLE$com$box$restclientv2$RestMethod:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/box/restclientv2/RestMethod;->values()[Lcom/box/restclientv2/RestMethod;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/box/restclientv2/RestMethod;->DELETE:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_5

    :goto_1
    :try_start_1
    sget-object v1, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_4

    :goto_2
    :try_start_2
    sget-object v1, Lcom/box/restclientv2/RestMethod;->OPTIONS:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_3

    :goto_3
    :try_start_3
    sget-object v1, Lcom/box/restclientv2/RestMethod;->OTHERS:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_2

    :goto_4
    :try_start_4
    sget-object v1, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_1

    :goto_5
    :try_start_5
    sget-object v1, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    invoke-virtual {v1}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_0

    :goto_6
    sput-object v0, Lcom/box/restclientv2/RestMethod;->$SWITCH_TABLE$com$box$restclientv2$RestMethod:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_6

    :catch_1
    move-exception v1

    goto :goto_5

    :catch_2
    move-exception v1

    goto :goto_4

    :catch_3
    move-exception v1

    goto :goto_3

    :catch_4
    move-exception v1

    goto :goto_2

    :catch_5
    move-exception v1

    goto :goto_1
.end method

.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 7
    new-instance v0, Lcom/box/restclientv2/RestMethod;

    const-string v1, "GET"

    invoke-direct {v0, v1, v3}, Lcom/box/restclientv2/RestMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    new-instance v0, Lcom/box/restclientv2/RestMethod;

    const-string v1, "PUT"

    invoke-direct {v0, v1, v4}, Lcom/box/restclientv2/RestMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    new-instance v0, Lcom/box/restclientv2/RestMethod;

    const-string v1, "POST"

    invoke-direct {v0, v1, v5}, Lcom/box/restclientv2/RestMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    new-instance v0, Lcom/box/restclientv2/RestMethod;

    const-string v1, "DELETE"

    invoke-direct {v0, v1, v6}, Lcom/box/restclientv2/RestMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/box/restclientv2/RestMethod;->DELETE:Lcom/box/restclientv2/RestMethod;

    new-instance v0, Lcom/box/restclientv2/RestMethod;

    const-string v1, "OPTIONS"

    invoke-direct {v0, v1, v7}, Lcom/box/restclientv2/RestMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/box/restclientv2/RestMethod;->OPTIONS:Lcom/box/restclientv2/RestMethod;

    new-instance v0, Lcom/box/restclientv2/RestMethod;

    const-string v1, "OTHERS"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/box/restclientv2/RestMethod;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/box/restclientv2/RestMethod;->OTHERS:Lcom/box/restclientv2/RestMethod;

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/box/restclientv2/RestMethod;

    sget-object v1, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    aput-object v1, v0, v3

    sget-object v1, Lcom/box/restclientv2/RestMethod;->PUT:Lcom/box/restclientv2/RestMethod;

    aput-object v1, v0, v4

    sget-object v1, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    aput-object v1, v0, v5

    sget-object v1, Lcom/box/restclientv2/RestMethod;->DELETE:Lcom/box/restclientv2/RestMethod;

    aput-object v1, v0, v6

    sget-object v1, Lcom/box/restclientv2/RestMethod;->OPTIONS:Lcom/box/restclientv2/RestMethod;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/box/restclientv2/RestMethod;->OTHERS:Lcom/box/restclientv2/RestMethod;

    aput-object v2, v0, v1

    sput-object v0, Lcom/box/restclientv2/RestMethod;->ENUM$VALUES:[Lcom/box/restclientv2/RestMethod;

    .line 13
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/box/restclientv2/RestMethod;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/box/restclientv2/RestMethod;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/box/restclientv2/RestMethod;

    return-object v0
.end method

.method public static values()[Lcom/box/restclientv2/RestMethod;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/box/restclientv2/RestMethod;->ENUM$VALUES:[Lcom/box/restclientv2/RestMethod;

    array-length v1, v0

    new-array v2, v1, [Lcom/box/restclientv2/RestMethod;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getMethodString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 21
    invoke-static {}, Lcom/box/restclientv2/RestMethod;->$SWITCH_TABLE$com$box$restclientv2$RestMethod()[I

    move-result-object v0

    invoke-virtual {p0}, Lcom/box/restclientv2/RestMethod;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 35
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 23
    :pswitch_0
    const-string v0, "get"

    goto :goto_0

    .line 25
    :pswitch_1
    const-string v0, "put"

    goto :goto_0

    .line 27
    :pswitch_2
    const-string v0, "post"

    goto :goto_0

    .line 29
    :pswitch_3
    const-string v0, "delete"

    goto :goto_0

    .line 31
    :pswitch_4
    const-string v0, "options"

    goto :goto_0

    .line 21
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method
