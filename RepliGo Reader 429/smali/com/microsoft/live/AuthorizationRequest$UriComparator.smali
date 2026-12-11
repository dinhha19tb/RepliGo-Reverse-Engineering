.class final enum Lcom/microsoft/live/AuthorizationRequest$UriComparator;
.super Ljava/lang/Enum;
.source "AuthorizationRequest.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/AuthorizationRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "UriComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/AuthorizationRequest$UriComparator;",
        ">;",
        "Ljava/util/Comparator",
        "<",
        "Landroid/net/Uri;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/AuthorizationRequest$UriComparator;

.field public static final enum INSTANCE:Lcom/microsoft/live/AuthorizationRequest$UriComparator;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 233
    const-class v0, Lcom/microsoft/live/AuthorizationRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/AuthorizationRequest$UriComparator;->$assertionsDisabled:Z

    .line 234
    new-instance v0, Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    const-string v3, "INSTANCE"

    invoke-direct {v0, v3, v2}, Lcom/microsoft/live/AuthorizationRequest$UriComparator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/AuthorizationRequest$UriComparator;->INSTANCE:Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    new-array v0, v1, [Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    sget-object v1, Lcom/microsoft/live/AuthorizationRequest$UriComparator;->INSTANCE:Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    aput-object v1, v0, v2

    sput-object v0, Lcom/microsoft/live/AuthorizationRequest$UriComparator;->ENUM$VALUES:[Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    return-void

    :cond_0
    move v0, v2

    .line 233
    goto :goto_0
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 233
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/AuthorizationRequest$UriComparator;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/AuthorizationRequest$UriComparator;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/AuthorizationRequest$UriComparator;->ENUM$VALUES:[Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public compare(Landroid/net/Uri;Landroid/net/Uri;)I
    .locals 9
    .param p1, "lhs"    # Landroid/net/Uri;
    .param p2, "rhs"    # Landroid/net/Uri;

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v4, 0x0

    .line 238
    new-array v2, v8, [Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v6

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v7

    .line 239
    .local v2, "lhsParts":[Ljava/lang/String;
    new-array v3, v8, [Ljava/lang/String;

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {p2}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v6

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v7

    .line 241
    .local v3, "rhsParts":[Ljava/lang/String;
    sget-boolean v5, Lcom/microsoft/live/AuthorizationRequest$UriComparator;->$assertionsDisabled:Z

    if-nez v5, :cond_0

    array-length v5, v2

    array-length v6, v3

    if-eq v5, v6, :cond_0

    new-instance v4, Ljava/lang/AssertionError;

    invoke-direct {v4}, Ljava/lang/AssertionError;-><init>()V

    throw v4

    .line 242
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v5, v2

    if-lt v1, v5, :cond_2

    move v0, v4

    .line 249
    :cond_1
    return v0

    .line 243
    :cond_2
    aget-object v5, v2, v1

    aget-object v6, v3, v1

    invoke-virtual {v5, v6}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    .line 244
    .local v0, "compare":I
    if-nez v0, :cond_1

    .line 242
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Landroid/net/Uri;

    check-cast p2, Landroid/net/Uri;

    invoke-virtual {p0, p1, p2}, Lcom/microsoft/live/AuthorizationRequest$UriComparator;->compare(Landroid/net/Uri;Landroid/net/Uri;)I

    move-result v0

    return v0
.end method
