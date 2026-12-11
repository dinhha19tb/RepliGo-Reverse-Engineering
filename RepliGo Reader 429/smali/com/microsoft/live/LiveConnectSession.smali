.class public Lcom/microsoft/live/LiveConnectSession;
.super Ljava/lang/Object;
.source "LiveConnectSession.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private accessToken:Ljava/lang/String;

.field private authenticationToken:Ljava/lang/String;

.field private final changeSupport:Ljava/beans/PropertyChangeSupport;

.field private final creator:Lcom/microsoft/live/LiveAuthClient;

.field private expiresIn:Ljava/util/Date;

.field private refreshToken:Ljava/lang/String;

.field private scopes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private tokenType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const-class v0, Lcom/microsoft/live/LiveConnectSession;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveConnectSession;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method constructor <init>(Lcom/microsoft/live/LiveAuthClient;)V
    .locals 1
    .param p1, "creator"    # Lcom/microsoft/live/LiveAuthClient;

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    sget-boolean v0, Lcom/microsoft/live/LiveConnectSession;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 50
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectSession;->creator:Lcom/microsoft/live/LiveAuthClient;

    .line 51
    new-instance v0, Ljava/beans/PropertyChangeSupport;

    invoke-direct {v0, p0}, Ljava/beans/PropertyChangeSupport;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    .line 52
    return-void
.end method


# virtual methods
.method public addPropertyChangeListener(Ljava/beans/PropertyChangeListener;)V
    .locals 1
    .param p1, "listener"    # Ljava/beans/PropertyChangeListener;

    .prologue
    .line 61
    if-nez p1, :cond_0

    .line 66
    :goto_0
    return-void

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    invoke-virtual {v0, p1}, Ljava/beans/PropertyChangeSupport;->addPropertyChangeListener(Ljava/beans/PropertyChangeListener;)V

    goto :goto_0
.end method

.method public addPropertyChangeListener(Ljava/lang/String;Ljava/beans/PropertyChangeListener;)V
    .locals 1
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "listener"    # Ljava/beans/PropertyChangeListener;

    .prologue
    .line 76
    if-nez p2, :cond_0

    .line 81
    :goto_0
    return-void

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    invoke-virtual {v0, p1, p2}, Ljava/beans/PropertyChangeSupport;->addPropertyChangeListener(Ljava/lang/String;Ljava/beans/PropertyChangeListener;)V

    goto :goto_0
.end method

.method contains(Ljava/lang/Iterable;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .local p1, "scopes":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 194
    if-nez p1, :cond_1

    .line 206
    :cond_0
    :goto_0
    return v1

    .line 196
    :cond_1
    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    if-nez v3, :cond_2

    move v1, v2

    .line 197
    goto :goto_0

    .line 200
    :cond_2
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 201
    .local v0, "scope":Ljava/lang/String;
    iget-object v4, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    invoke-interface {v4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    move v1, v2

    .line 202
    goto :goto_0
.end method

.method public getAccessToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 87
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthenticationToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 95
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->authenticationToken:Ljava/lang/String;

    return-object v0
.end method

.method public getExpiresIn()Ljava/util/Date;
    .locals 3

    .prologue
    .line 103
    new-instance v0, Ljava/util/Date;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectSession;->expiresIn:Ljava/util/Date;

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getPropertyChangeListeners()[Ljava/beans/PropertyChangeListener;
    .locals 1

    .prologue
    .line 110
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    invoke-virtual {v0}, Ljava/beans/PropertyChangeSupport;->getPropertyChangeListeners()[Ljava/beans/PropertyChangeListener;

    move-result-object v0

    return-object v0
.end method

.method public getPropertyChangeListeners(Ljava/lang/String;)[Ljava/beans/PropertyChangeListener;
    .locals 1
    .param p1, "propertyName"    # Ljava/lang/String;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    invoke-virtual {v0, p1}, Ljava/beans/PropertyChangeSupport;->getPropertyChangeListeners(Ljava/lang/String;)[Ljava/beans/PropertyChangeListener;

    move-result-object v0

    return-object v0
.end method

.method public getRefreshToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 125
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->refreshToken:Ljava/lang/String;

    return-object v0
.end method

.method public getScopes()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 133
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    return-object v0
.end method

.method public getTokenType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 140
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->tokenType:Ljava/lang/String;

    return-object v0
.end method

.method public isExpired()Z
    .locals 2

    .prologue
    .line 147
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectSession;->expiresIn:Ljava/util/Date;

    if-nez v1, :cond_0

    .line 148
    const/4 v1, 0x1

    .line 153
    :goto_0
    return v1

    .line 151
    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 153
    .local v0, "now":Ljava/util/Date;
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectSession;->expiresIn:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v1

    goto :goto_0
.end method

.method loadFromOAuthResponse(Lcom/microsoft/live/OAuthSuccessfulResponse;)V
    .locals 4
    .param p1, "response"    # Lcom/microsoft/live/OAuthSuccessfulResponse;

    .prologue
    .line 216
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->getAccessToken()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/microsoft/live/LiveConnectSession;->accessToken:Ljava/lang/String;

    .line 217
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->getTokenType()Lcom/microsoft/live/OAuth$TokenType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/microsoft/live/OAuth$TokenType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/microsoft/live/LiveConnectSession;->tokenType:Ljava/lang/String;

    .line 219
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->hasAuthenticationToken()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 220
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->getAuthenticationToken()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/microsoft/live/LiveConnectSession;->authenticationToken:Ljava/lang/String;

    .line 223
    :cond_0
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->hasExpiresIn()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 224
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 225
    .local v0, "calendar":Ljava/util/Calendar;
    const/16 v2, 0xd

    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->getExpiresIn()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->add(II)V

    .line 226
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/microsoft/live/LiveConnectSession;->setExpiresIn(Ljava/util/Date;)V

    .line 229
    .end local v0    # "calendar":Ljava/util/Calendar;
    :cond_1
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->hasRefreshToken()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 230
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->getRefreshToken()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/microsoft/live/LiveConnectSession;->refreshToken:Ljava/lang/String;

    .line 233
    :cond_2
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->hasScope()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 234
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->getScope()Ljava/lang/String;

    move-result-object v1

    .line 235
    .local v1, "scopeString":Ljava/lang/String;
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/microsoft/live/LiveConnectSession;->setScopes(Ljava/lang/Iterable;)V

    .line 237
    .end local v1    # "scopeString":Ljava/lang/String;
    :cond_3
    return-void
.end method

.method refresh()Z
    .locals 1

    .prologue
    .line 245
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->creator:Lcom/microsoft/live/LiveAuthClient;

    invoke-virtual {v0}, Lcom/microsoft/live/LiveAuthClient;->refresh()Z

    move-result v0

    return v0
.end method

.method public removePropertyChangeListener(Ljava/beans/PropertyChangeListener;)V
    .locals 1
    .param p1, "listener"    # Ljava/beans/PropertyChangeListener;

    .prologue
    .line 161
    if-nez p1, :cond_0

    .line 166
    :goto_0
    return-void

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    invoke-virtual {v0, p1}, Ljava/beans/PropertyChangeSupport;->removePropertyChangeListener(Ljava/beans/PropertyChangeListener;)V

    goto :goto_0
.end method

.method public removePropertyChangeListener(Ljava/lang/String;Ljava/beans/PropertyChangeListener;)V
    .locals 1
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "listener"    # Ljava/beans/PropertyChangeListener;

    .prologue
    .line 175
    if-nez p2, :cond_0

    .line 180
    :goto_0
    return-void

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    invoke-virtual {v0, p1, p2}, Ljava/beans/PropertyChangeSupport;->removePropertyChangeListener(Ljava/lang/String;Ljava/beans/PropertyChangeListener;)V

    goto :goto_0
.end method

.method setAccessToken(Ljava/lang/String;)V
    .locals 4
    .param p1, "accessToken"    # Ljava/lang/String;

    .prologue
    .line 249
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->accessToken:Ljava/lang/String;

    .line 250
    .local v0, "oldValue":Ljava/lang/String;
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectSession;->accessToken:Ljava/lang/String;

    .line 252
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    const-string v2, "accessToken"

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->accessToken:Ljava/lang/String;

    invoke-virtual {v1, v2, v0, v3}, Ljava/beans/PropertyChangeSupport;->firePropertyChange(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 253
    return-void
.end method

.method setAuthenticationToken(Ljava/lang/String;)V
    .locals 4
    .param p1, "authenticationToken"    # Ljava/lang/String;

    .prologue
    .line 256
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->authenticationToken:Ljava/lang/String;

    .line 257
    .local v0, "oldValue":Ljava/lang/String;
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectSession;->authenticationToken:Ljava/lang/String;

    .line 259
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    const-string v2, "authenticationToken"

    .line 261
    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->authenticationToken:Ljava/lang/String;

    .line 259
    invoke-virtual {v1, v2, v0, v3}, Ljava/beans/PropertyChangeSupport;->firePropertyChange(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 262
    return-void
.end method

.method setExpiresIn(Ljava/util/Date;)V
    .locals 4
    .param p1, "expiresIn"    # Ljava/util/Date;

    .prologue
    .line 265
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->expiresIn:Ljava/util/Date;

    .line 266
    .local v0, "oldValue":Ljava/util/Date;
    new-instance v1, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    iput-object v1, p0, Lcom/microsoft/live/LiveConnectSession;->expiresIn:Ljava/util/Date;

    .line 268
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    const-string v2, "expiresIn"

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->expiresIn:Ljava/util/Date;

    invoke-virtual {v1, v2, v0, v3}, Ljava/beans/PropertyChangeSupport;->firePropertyChange(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 269
    return-void
.end method

.method setRefreshToken(Ljava/lang/String;)V
    .locals 4
    .param p1, "refreshToken"    # Ljava/lang/String;

    .prologue
    .line 272
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->refreshToken:Ljava/lang/String;

    .line 273
    .local v0, "oldValue":Ljava/lang/String;
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectSession;->refreshToken:Ljava/lang/String;

    .line 275
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    const-string v2, "refreshToken"

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->refreshToken:Ljava/lang/String;

    invoke-virtual {v1, v2, v0, v3}, Ljava/beans/PropertyChangeSupport;->firePropertyChange(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 276
    return-void
.end method

.method setScopes(Ljava/lang/Iterable;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 279
    .local p1, "scopes":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    .line 282
    .local v0, "oldValue":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    .line 283
    if-eqz p1, :cond_0

    .line 284
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 289
    :cond_0
    iget-object v2, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iput-object v2, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    .line 291
    iget-object v2, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    const-string v3, "scopes"

    iget-object v4, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    invoke-virtual {v2, v3, v0, v4}, Ljava/beans/PropertyChangeSupport;->firePropertyChange(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 292
    return-void

    .line 284
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 285
    .local v1, "scope":Ljava/lang/String;
    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method setTokenType(Ljava/lang/String;)V
    .locals 4
    .param p1, "tokenType"    # Ljava/lang/String;

    .prologue
    .line 295
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectSession;->tokenType:Ljava/lang/String;

    .line 296
    .local v0, "oldValue":Ljava/lang/String;
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectSession;->tokenType:Ljava/lang/String;

    .line 298
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectSession;->changeSupport:Ljava/beans/PropertyChangeSupport;

    const-string v2, "tokenType"

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->tokenType:Ljava/lang/String;

    invoke-virtual {v1, v2, v0, v3}, Ljava/beans/PropertyChangeSupport;->firePropertyChange(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 299
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 184
    const-string v0, "LiveConnectSession [accessToken=%s, authenticationToken=%s, expiresIn=%s, refreshToken=%s, scopes=%s, tokenType=%s]"

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 185
    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->accessToken:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    .line 186
    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->authenticationToken:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    .line 187
    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->expiresIn:Ljava/util/Date;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    .line 188
    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->refreshToken:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x4

    .line 189
    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->scopes:Ljava/util/Set;

    aput-object v3, v1, v2

    const/4 v2, 0x5

    .line 190
    iget-object v3, p0, Lcom/microsoft/live/LiveConnectSession;->tokenType:Ljava/lang/String;

    aput-object v3, v1, v2

    .line 184
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method willExpireInSecs(I)Z
    .locals 3
    .param p1, "secs"    # I

    .prologue
    .line 302
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 303
    .local v0, "calendar":Ljava/util/Calendar;
    const/16 v2, 0xd

    invoke-virtual {v0, v2, p1}, Ljava/util/Calendar;->add(II)V

    .line 305
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    .line 309
    .local v1, "future":Ljava/util/Date;
    iget-object v2, p0, Lcom/microsoft/live/LiveConnectSession;->expiresIn:Ljava/util/Date;

    invoke-virtual {v1, v2}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v2

    return v2
.end method
