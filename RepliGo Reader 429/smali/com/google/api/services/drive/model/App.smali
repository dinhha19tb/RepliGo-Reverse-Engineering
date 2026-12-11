.class public final Lcom/google/api/services/drive/model/App;
.super Lcom/google/api/client/json/GenericJson;
.source "App.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/api/services/drive/model/App$Icons;
    }
.end annotation


# instance fields
.field private authorized:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private icons:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/App$Icons;",
            ">;"
        }
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private installed:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private kind:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private objectType:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private primaryFileExtensions:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private primaryMimeTypes:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private productUrl:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private secondaryFileExtensions:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private secondaryMimeTypes:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private supportsCreate:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private supportsImport:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private useByDefault:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 58
    const-class v0, Lcom/google/api/services/drive/model/App$Icons;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    .line 59
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 39
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    .line 413
    return-void
.end method


# virtual methods
.method public getAuthorized()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 158
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->authorized:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getIcons()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/App$Icons;",
            ">;"
        }
    .end annotation

    .prologue
    .line 175
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->icons:Ljava/util/List;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 192
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getInstalled()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 209
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->installed:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .prologue
    .line 226
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 243
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getObjectType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 261
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->objectType:Ljava/lang/String;

    return-object v0
.end method

.method public getPrimaryFileExtensions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 279
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->primaryFileExtensions:Ljava/util/List;

    return-object v0
.end method

.method public getPrimaryMimeTypes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 296
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->primaryMimeTypes:Ljava/util/List;

    return-object v0
.end method

.method public getProductUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 313
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->productUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getSecondaryFileExtensions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 330
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->secondaryFileExtensions:Ljava/util/List;

    return-object v0
.end method

.method public getSecondaryMimeTypes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 347
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->secondaryMimeTypes:Ljava/util/List;

    return-object v0
.end method

.method public getSupportsCreate()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 364
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->supportsCreate:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getSupportsImport()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 381
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->supportsImport:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getUseByDefault()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 398
    iget-object v0, p0, Lcom/google/api/services/drive/model/App;->useByDefault:Ljava/lang/Boolean;

    return-object v0
.end method

.method public setAuthorized(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 166
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->authorized:Ljava/lang/Boolean;

    .line 167
    return-object p0
.end method

.method public setIcons(Ljava/util/List;)Lcom/google/api/services/drive/model/App;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/App$Icons;",
            ">;)",
            "Lcom/google/api/services/drive/model/App;"
        }
    .end annotation

    .prologue
    .line 183
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->icons:Ljava/util/List;

    .line 184
    return-object p0
.end method

.method public setId(Ljava/lang/String;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 200
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->id:Ljava/lang/String;

    .line 201
    return-object p0
.end method

.method public setInstalled(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 217
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->installed:Ljava/lang/Boolean;

    .line 218
    return-object p0
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 234
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->kind:Ljava/lang/String;

    .line 235
    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 251
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->name:Ljava/lang/String;

    .line 252
    return-object p0
.end method

.method public setObjectType(Ljava/lang/String;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 270
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->objectType:Ljava/lang/String;

    .line 271
    return-object p0
.end method

.method public setPrimaryFileExtensions(Ljava/util/List;)Lcom/google/api/services/drive/model/App;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/api/services/drive/model/App;"
        }
    .end annotation

    .prologue
    .line 287
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->primaryFileExtensions:Ljava/util/List;

    .line 288
    return-object p0
.end method

.method public setPrimaryMimeTypes(Ljava/util/List;)Lcom/google/api/services/drive/model/App;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/api/services/drive/model/App;"
        }
    .end annotation

    .prologue
    .line 304
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->primaryMimeTypes:Ljava/util/List;

    .line 305
    return-object p0
.end method

.method public setProductUrl(Ljava/lang/String;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 321
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->productUrl:Ljava/lang/String;

    .line 322
    return-object p0
.end method

.method public setSecondaryFileExtensions(Ljava/util/List;)Lcom/google/api/services/drive/model/App;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/api/services/drive/model/App;"
        }
    .end annotation

    .prologue
    .line 338
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->secondaryFileExtensions:Ljava/util/List;

    .line 339
    return-object p0
.end method

.method public setSecondaryMimeTypes(Ljava/util/List;)Lcom/google/api/services/drive/model/App;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/api/services/drive/model/App;"
        }
    .end annotation

    .prologue
    .line 355
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->secondaryMimeTypes:Ljava/util/List;

    .line 356
    return-object p0
.end method

.method public setSupportsCreate(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 372
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->supportsCreate:Ljava/lang/Boolean;

    .line 373
    return-object p0
.end method

.method public setSupportsImport(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 389
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->supportsImport:Ljava/lang/Boolean;

    .line 390
    return-object p0
.end method

.method public setUseByDefault(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/App;
    .locals 0

    .prologue
    .line 406
    iput-object p1, p0, Lcom/google/api/services/drive/model/App;->useByDefault:Ljava/lang/Boolean;

    .line 407
    return-object p0
.end method
