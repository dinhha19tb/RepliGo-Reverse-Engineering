.class Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;
.super Ljava/lang/Object;
.source "LiveAuthClient.java"

# interfaces
.implements Lcom/microsoft/live/OAuthRequestObserver;
.implements Lcom/microsoft/live/OAuthResponseVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveAuthClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshTokenWriter"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lcom/microsoft/live/LiveAuthClient;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 130
    const-class v0, Lcom/microsoft/live/LiveAuthClient;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private constructor <init>(Lcom/microsoft/live/LiveAuthClient;)V
    .locals 0

    .prologue
    .line 130
    iput-object p1, p0, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;->this$0:Lcom/microsoft/live/LiveAuthClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/microsoft/live/LiveAuthClient;Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;)V
    .locals 0

    .prologue
    .line 130
    invoke-direct {p0, p1}, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;-><init>(Lcom/microsoft/live/LiveAuthClient;)V

    return-void
.end method

.method private saveRefreshTokenToPerferences(Ljava/lang/String;)Z
    .locals 5
    .param p1, "refreshToken"    # Ljava/lang/String;

    .prologue
    .line 156
    sget-boolean v2, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;->$assertionsDisabled:Z

    if-nez v2, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 159
    :cond_0
    iget-object v2, p0, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;->this$0:Lcom/microsoft/live/LiveAuthClient;

    invoke-static {v2}, Lcom/microsoft/live/LiveAuthClient;->access$2(Lcom/microsoft/live/LiveAuthClient;)Landroid/content/Context;

    move-result-object v2

    const-string v3, "com.microsoft.live"

    .line 160
    const/4 v4, 0x0

    .line 159
    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 161
    .local v1, "settings":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 162
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "refresh_token"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 164
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    return v2
.end method


# virtual methods
.method public onException(Lcom/microsoft/live/LiveAuthException;)V
    .locals 0
    .param p1, "exception"    # Lcom/microsoft/live/LiveAuthException;

    .prologue
    .line 133
    return-void
.end method

.method public onResponse(Lcom/microsoft/live/OAuthResponse;)V
    .locals 0
    .param p1, "response"    # Lcom/microsoft/live/OAuthResponse;

    .prologue
    .line 137
    invoke-interface {p1, p0}, Lcom/microsoft/live/OAuthResponse;->accept(Lcom/microsoft/live/OAuthResponseVisitor;)V

    .line 138
    return-void
.end method

.method public visit(Lcom/microsoft/live/OAuthErrorResponse;)V
    .locals 2
    .param p1, "response"    # Lcom/microsoft/live/OAuthErrorResponse;

    .prologue
    .line 142
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthErrorResponse;->getError()Lcom/microsoft/live/OAuth$ErrorType;

    move-result-object v0

    sget-object v1, Lcom/microsoft/live/OAuth$ErrorType;->INVALID_GRANT:Lcom/microsoft/live/OAuth$ErrorType;

    if-ne v0, v1, :cond_0

    .line 143
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;->this$0:Lcom/microsoft/live/LiveAuthClient;

    invoke-static {v0}, Lcom/microsoft/live/LiveAuthClient;->access$1(Lcom/microsoft/live/LiveAuthClient;)Z

    .line 145
    :cond_0
    return-void
.end method

.method public visit(Lcom/microsoft/live/OAuthSuccessfulResponse;)V
    .locals 2
    .param p1, "response"    # Lcom/microsoft/live/OAuthSuccessfulResponse;

    .prologue
    .line 149
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->getRefreshToken()Ljava/lang/String;

    move-result-object v0

    .line 150
    .local v0, "refreshToken":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 151
    invoke-direct {p0, v0}, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;->saveRefreshTokenToPerferences(Ljava/lang/String;)Z

    .line 153
    :cond_0
    return-void
.end method
