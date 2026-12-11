.class Lcom/cerience/reader/app/Box$1;
.super Ljava/lang/Object;
.source "Box.java"

# interfaces
.implements Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Box;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/Box;

.field private final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Box;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Box$1;->this$0:Lcom/cerience/reader/app/Box;

    iput-object p2, p0, Lcom/cerience/reader/app/Box$1;->val$ctx:Landroid/content/Context;

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh(Lcom/box/boxjavalibv2/interfaces/IAuthData;)V
    .locals 3
    .param p1, "newAuthData"    # Lcom/box/boxjavalibv2/interfaces/IAuthData;

    .prologue
    .line 136
    iget-object v0, p0, Lcom/cerience/reader/app/Box$1;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v0}, Lcom/cerience/reader/app/Box;->access$1(Lcom/cerience/reader/app/Box;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v0

    const-string v1, "access_token"

    invoke-interface {p1}, Lcom/box/boxjavalibv2/interfaces/IAuthData;->getAccessToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 137
    iget-object v0, p0, Lcom/cerience/reader/app/Box$1;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v0}, Lcom/cerience/reader/app/Box;->access$1(Lcom/cerience/reader/app/Box;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v0

    const-string v1, "refresh_token"

    invoke-interface {p1}, Lcom/box/boxjavalibv2/interfaces/IAuthData;->getRefreshToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 138
    iget-object v0, p0, Lcom/cerience/reader/app/Box$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/Box$1;->this$0:Lcom/cerience/reader/app/Box;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AccountManager;->update(Lcom/cerience/reader/app/Account;)V

    .line 139
    return-void
.end method
