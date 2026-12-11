.class public abstract enum Lcom/microsoft/live/OverwriteOption;
.super Ljava/lang/Enum;
.source "OverwriteOption.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/OverwriteOption;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DoNotOverwrite:Lcom/microsoft/live/OverwriteOption;

.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/OverwriteOption;

.field public static final enum Overwrite:Lcom/microsoft/live/OverwriteOption;

.field public static final enum Rename:Lcom/microsoft/live/OverwriteOption;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 14
    new-instance v0, Lcom/microsoft/live/OverwriteOption$1;

    const-string v1, "Overwrite"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/OverwriteOption$1;-><init>(Ljava/lang/String;I)V

    .line 15
    sput-object v0, Lcom/microsoft/live/OverwriteOption;->Overwrite:Lcom/microsoft/live/OverwriteOption;

    .line 22
    new-instance v0, Lcom/microsoft/live/OverwriteOption$2;

    const-string v1, "DoNotOverwrite"

    invoke-direct {v0, v1, v3}, Lcom/microsoft/live/OverwriteOption$2;-><init>(Ljava/lang/String;I)V

    .line 23
    sput-object v0, Lcom/microsoft/live/OverwriteOption;->DoNotOverwrite:Lcom/microsoft/live/OverwriteOption;

    .line 30
    new-instance v0, Lcom/microsoft/live/OverwriteOption$3;

    const-string v1, "Rename"

    invoke-direct {v0, v1, v4}, Lcom/microsoft/live/OverwriteOption$3;-><init>(Ljava/lang/String;I)V

    .line 31
    sput-object v0, Lcom/microsoft/live/OverwriteOption;->Rename:Lcom/microsoft/live/OverwriteOption;

    .line 12
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/microsoft/live/OverwriteOption;

    sget-object v1, Lcom/microsoft/live/OverwriteOption;->Overwrite:Lcom/microsoft/live/OverwriteOption;

    aput-object v1, v0, v2

    sget-object v1, Lcom/microsoft/live/OverwriteOption;->DoNotOverwrite:Lcom/microsoft/live/OverwriteOption;

    aput-object v1, v0, v3

    sget-object v1, Lcom/microsoft/live/OverwriteOption;->Rename:Lcom/microsoft/live/OverwriteOption;

    aput-object v1, v0, v4

    sput-object v0, Lcom/microsoft/live/OverwriteOption;->ENUM$VALUES:[Lcom/microsoft/live/OverwriteOption;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/microsoft/live/OverwriteOption;)V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/OverwriteOption;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/OverwriteOption;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/OverwriteOption;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/OverwriteOption;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/OverwriteOption;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/OverwriteOption;->ENUM$VALUES:[Lcom/microsoft/live/OverwriteOption;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/OverwriteOption;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method appendQueryParameterOnTo(Lcom/microsoft/live/UriBuilder;)V
    .locals 2
    .param p1, "uri"    # Lcom/microsoft/live/UriBuilder;

    .prologue
    .line 43
    const-string v0, "overwrite"

    invoke-virtual {p0}, Lcom/microsoft/live/OverwriteOption;->overwriteQueryParamValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/microsoft/live/UriBuilder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    .line 44
    return-void
.end method

.method protected abstract overwriteQueryParamValue()Ljava/lang/String;
.end method
