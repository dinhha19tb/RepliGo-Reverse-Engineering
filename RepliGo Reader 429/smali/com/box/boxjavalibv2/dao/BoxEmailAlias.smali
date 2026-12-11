.class public Lcom/box/boxjavalibv2/dao/BoxEmailAlias;
.super Lcom/box/boxjavalibv2/dao/BoxTypedObject;
.source "BoxEmailAlias.java"


# static fields
.field public static final FIELD_EMAIL:Ljava/lang/String; = "email"

.field public static final FIELD_IS_CONFIRMED:Ljava/lang/String; = "is_confirmed"


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 13
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>()V

    .line 14
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EMAIL_ALIAS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;->setType(Ljava/lang/String;)V

    .line 15
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxEmailAlias;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxEmailAlias;

    .prologue
    .line 23
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxTypedObject;)V

    .line 24
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 56
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 57
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 32
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Ljava/util/Map;)V

    .line 33
    return-void
.end method

.method private setEmail(Ljava/lang/String;)V
    .locals 1
    .param p1, "email"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "email"
    .end annotation

    .prologue
    .line 52
    const-string v0, "email"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 53
    return-void
.end method

.method private setIsConfirmed(Ljava/lang/Boolean;)V
    .locals 1
    .param p1, "isConfirmed"    # Ljava/lang/Boolean;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "is_confirmed"
    .end annotation

    .prologue
    .line 42
    const-string v0, "is_confirmed"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 43
    return-void
.end method


# virtual methods
.method public getEmail()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "email"
    .end annotation

    .prologue
    .line 47
    const-string v0, "email"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public isConfirmed()Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "is_confirmed"
    .end annotation

    .prologue
    .line 37
    const-string v0, "is_confirmed"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method
