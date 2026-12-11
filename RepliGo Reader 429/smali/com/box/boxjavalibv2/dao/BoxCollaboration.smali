.class public Lcom/box/boxjavalibv2/dao/BoxCollaboration;
.super Lcom/box/boxjavalibv2/dao/BoxTypedObject;
.source "BoxCollaboration.java"


# static fields
.field public static final FIELD_ACCESSIBLE_BY:Ljava/lang/String; = "accessible_by"

.field public static final FIELD_ACKNOWLEGED_AT:Ljava/lang/String; = "acknowledged_at"

.field public static final FIELD_CREATED_BY:Ljava/lang/String; = "created_by"

.field public static final FIELD_EXPIRES_AT:Ljava/lang/String; = "expires_at"

.field public static final FIELD_FOLDER:Ljava/lang/String; = "item"

.field public static final FIELD_ROLE:Ljava/lang/String; = "role"

.field public static final FIELD_STATUS:Ljava/lang/String; = "status"

.field public static final STATUS_ACCEPTED:Ljava/lang/String; = "accepted"

.field public static final STATUS_PENDING:Ljava/lang/String; = "pending"

.field public static final STATUS_REJECTED:Ljava/lang/String; = "rejected"


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 34
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>()V

    .line 35
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COLLABORATION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->setType(Ljava/lang/String;)V

    .line 36
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxCollaboration;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxCollaboration;

    .prologue
    .line 44
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxTypedObject;)V

    .line 45
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 216
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 217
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
    .line 53
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Ljava/util/Map;)V

    .line 54
    return-void
.end method

.method private setAccessibleBy(Lcom/box/boxjavalibv2/dao/BoxUser;)V
    .locals 1
    .param p1, "accessibleBy"    # Lcom/box/boxjavalibv2/dao/BoxUser;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "accessible_by"
    .end annotation

    .prologue
    .line 85
    const-string v0, "accessible_by"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 86
    return-void
.end method

.method private setAcknowledgedAt(Ljava/lang/String;)V
    .locals 1
    .param p1, "acknowledgedAt"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "acknowledged_at"
    .end annotation

    .prologue
    .line 191
    const-string v0, "acknowledged_at"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 192
    return-void
.end method

.method private setCreatedBy(Lcom/box/boxjavalibv2/dao/BoxUser;)V
    .locals 1
    .param p1, "createdBy"    # Lcom/box/boxjavalibv2/dao/BoxUser;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "created_by"
    .end annotation

    .prologue
    .line 74
    const-string v0, "created_by"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 75
    return-void
.end method

.method private setExpiresAt(Ljava/lang/String;)V
    .locals 1
    .param p1, "expiresAt"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "expires_at"
    .end annotation

    .prologue
    .line 127
    const-string v0, "expires_at"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 128
    return-void
.end method

.method private setFolder(Lcom/box/boxjavalibv2/dao/BoxFolder;)V
    .locals 1
    .param p1, "item"    # Lcom/box/boxjavalibv2/dao/BoxFolder;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item"
    .end annotation

    .prologue
    .line 212
    const-string v0, "item"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 213
    return-void
.end method

.method private setRole(Ljava/lang/String;)V
    .locals 1
    .param p1, "role"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "role"
    .end annotation

    .prologue
    .line 169
    const-string v0, "role"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 170
    return-void
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 1
    .param p1, "status"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "status"
    .end annotation

    .prologue
    .line 148
    const-string v0, "status"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 149
    return-void
.end method


# virtual methods
.method public dateExpiresAt()Ljava/util/Date;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .prologue
    .line 116
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getExpiresAt()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->parseSilently(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public getAccessibleBy()Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "accessible_by"
    .end annotation

    .prologue
    .line 95
    const-string v0, "accessible_by"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v0
.end method

.method public getAcknowledgedAt()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "acknowledged_at"
    .end annotation

    .prologue
    .line 180
    const-string v0, "acknowledged_at"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getCreatedBy()Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "created_by"
    .end annotation

    .prologue
    .line 63
    const-string v0, "created_by"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v0
.end method

.method public getExpiresAt()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "expires_at"
    .end annotation

    .prologue
    .line 106
    const-string v0, "expires_at"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getFolder()Lcom/box/boxjavalibv2/dao/BoxFolder;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item"
    .end annotation

    .prologue
    .line 201
    const-string v0, "item"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFolder;

    return-object v0
.end method

.method public getRole()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "role"
    .end annotation

    .prologue
    .line 158
    const-string v0, "role"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "status"
    .end annotation

    .prologue
    .line 137
    const-string v0, "status"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollaboration;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
