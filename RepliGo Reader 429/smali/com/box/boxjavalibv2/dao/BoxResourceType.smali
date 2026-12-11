.class public final enum Lcom/box/boxjavalibv2/dao/BoxResourceType;
.super Ljava/lang/Enum;
.source "BoxResourceType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/box/boxjavalibv2/dao/BoxResourceType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ADMIN_SETTINGS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum COLLABORATION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum COLLABORATIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum COMMENT:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum COMMENTS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum EMAIL_ALIAS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum EMAIL_ALIASES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field private static final synthetic ENUM$VALUES:[Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum ERROR:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum EVENT:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum EVENTS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum FILES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum FILE_VERSION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum FILE_VERSIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum ITEM:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum ITEMS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum LOCK:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum OAUTH_DATA:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum PREVIEW:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum REALTIME_SERVER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum SERVICE_ACTION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum UPDATES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum USER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum USERS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum WEB_LINK:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field public static final enum WEB_LINKS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

.field private static final lowercaseStringToType:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/box/boxjavalibv2/dao/BoxResourceType;",
            ">;"
        }
    .end annotation
.end field

.field private static final typeToLowercaseString:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxResourceType;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v2, 0x0

    .line 11
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "ITEM"

    invoke-direct {v3, v4, v2}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 12
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ITEM:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 13
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "ITEMS"

    invoke-direct {v3, v4, v6}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 14
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ITEMS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 15
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "FILE"

    invoke-direct {v3, v4, v7}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 16
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 17
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "FILES"

    invoke-direct {v3, v4, v8}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 18
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 19
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "WEB_LINK"

    invoke-direct {v3, v4, v9}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 20
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->WEB_LINK:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 21
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "WEB_LINKS"

    const/4 v5, 0x5

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 22
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->WEB_LINKS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 23
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "PREVIEW"

    const/4 v5, 0x6

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 24
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->PREVIEW:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 25
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "FOLDER"

    const/4 v5, 0x7

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 26
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 27
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "USER"

    const/16 v5, 0x8

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 28
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 29
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "USERS"

    const/16 v5, 0x9

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 30
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USERS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 31
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "COMMENT"

    const/16 v5, 0xa

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 32
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COMMENT:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 33
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "COMMENTS"

    const/16 v5, 0xb

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 34
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COMMENTS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 35
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "FILE_VERSION"

    const/16 v5, 0xc

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 36
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE_VERSION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 37
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "FILE_VERSIONS"

    const/16 v5, 0xd

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 38
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE_VERSIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 39
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "COLLABORATION"

    const/16 v5, 0xe

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 40
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COLLABORATION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 41
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "COLLABORATIONS"

    const/16 v5, 0xf

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 42
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COLLABORATIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 43
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "EMAIL_ALIAS"

    const/16 v5, 0x10

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 44
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EMAIL_ALIAS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 45
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "EMAIL_ALIASES"

    const/16 v5, 0x11

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 46
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EMAIL_ALIASES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 47
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "OAUTH_DATA"

    const/16 v5, 0x12

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 48
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->OAUTH_DATA:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 49
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "ERROR"

    const/16 v5, 0x13

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 50
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ERROR:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 51
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "EVENT"

    const/16 v5, 0x14

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 52
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EVENT:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 53
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "EVENTS"

    const/16 v5, 0x15

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 54
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EVENTS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 55
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "UPDATES"

    const/16 v5, 0x16

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 56
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->UPDATES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 57
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "REALTIME_SERVER"

    const/16 v5, 0x17

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 58
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->REALTIME_SERVER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 59
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "LOCK"

    const/16 v5, 0x18

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 60
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->LOCK:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 61
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "SERVICE_ACTION"

    const/16 v5, 0x19

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 62
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->SERVICE_ACTION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 63
    new-instance v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const-string v4, "ADMIN_SETTINGS"

    const/16 v5, 0x1a

    invoke-direct {v3, v4, v5}, Lcom/box/boxjavalibv2/dao/BoxResourceType;-><init>(Ljava/lang/String;I)V

    .line 64
    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ADMIN_SETTINGS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    const/16 v3, 0x1b

    new-array v3, v3, [Lcom/box/boxjavalibv2/dao/BoxResourceType;

    sget-object v4, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ITEM:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v4, v3, v2

    sget-object v4, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ITEMS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v4, v3, v6

    sget-object v4, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v4, v3, v7

    sget-object v4, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v4, v3, v8

    sget-object v4, Lcom/box/boxjavalibv2/dao/BoxResourceType;->WEB_LINK:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v4, v3, v9

    const/4 v4, 0x5

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->WEB_LINKS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/4 v4, 0x6

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->PREVIEW:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/4 v4, 0x7

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x8

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x9

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USERS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0xa

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COMMENT:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0xb

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COMMENTS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0xc

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE_VERSION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0xd

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE_VERSIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0xe

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COLLABORATION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0xf

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COLLABORATIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x10

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EMAIL_ALIAS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x11

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EMAIL_ALIASES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x12

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->OAUTH_DATA:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x13

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ERROR:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x14

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EVENT:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x15

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EVENTS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x16

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->UPDATES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x17

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->REALTIME_SERVER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x18

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->LOCK:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x19

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->SERVICE_ACTION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    const/16 v4, 0x1a

    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ADMIN_SETTINGS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    aput-object v5, v3, v4

    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ENUM$VALUES:[Lcom/box/boxjavalibv2/dao/BoxResourceType;

    .line 67
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->typeToLowercaseString:Ljava/util/Map;

    .line 68
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lcom/box/boxjavalibv2/dao/BoxResourceType;->lowercaseStringToType:Ljava/util/Map;

    .line 70
    invoke-static {}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->values()[Lcom/box/boxjavalibv2/dao/BoxResourceType;

    move-result-object v3

    array-length v4, v3

    .local v0, "str":Ljava/lang/String;
    .local v1, "type":Lcom/box/boxjavalibv2/dao/BoxResourceType;
    :goto_0
    if-lt v2, v4, :cond_0

    .line 75
    return-void

    .line 70
    :cond_0
    aget-object v1, v3, v2

    .line 71
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->name()Ljava/lang/String;

    .end local v0    # "str":Ljava/lang/String;
    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 72
    .restart local v0    # "str":Ljava/lang/String;
    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->typeToLowercaseString:Ljava/util/Map;

    invoke-interface {v5, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object v5, Lcom/box/boxjavalibv2/dao/BoxResourceType;->lowercaseStringToType:Ljava/util/Map;

    invoke-interface {v5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getTypeFromLowercaseString(Ljava/lang/String;)Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .locals 1
    .param p0, "string"    # Ljava/lang/String;

    .prologue
    .line 98
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->lowercaseStringToType:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;

    return-object v0
.end method

.method public static values()[Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ENUM$VALUES:[Lcom/box/boxjavalibv2/dao/BoxResourceType;

    array-length v1, v0

    new-array v2, v1, [Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public toPluralString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 79
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->typeToLowercaseString:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
