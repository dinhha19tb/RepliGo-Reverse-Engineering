.class public Lcom/google/api/client/googleapis/GoogleHeaders;
.super Lcom/google/api/client/http/HttpHeaders;
.source "GoogleHeaders.java"


# static fields
.field public static final SLUG_ESCAPER:Lcom/google/api/client/util/escape/PercentEscaper;


# instance fields
.field private gdataClient:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
        value = "X-GData-Client"
    .end annotation
.end field

.field private gdataKey:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
        value = "X-GData-Key"
    .end annotation
.end field

.field private gdataVersion:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
        value = "GData-Version"
    .end annotation
.end field

.field private methodOverride:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
        value = "X-HTTP-Method-Override"
    .end annotation
.end field

.field private slug:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
        value = "Slug"
    .end annotation
.end field

.field private uploadContentLength:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/util/Key;
        value = "X-Upload-Content-Length"
    .end annotation
.end field

.field private uploadContentType:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
        value = "X-Upload-Content-Type"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 34
    new-instance v0, Lcom/google/api/client/util/escape/PercentEscaper;

    const-string v1, " !\"#$&\'()*+,-./:;<=>?@[\\]^_`{|}~"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/api/client/util/escape/PercentEscaper;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/google/api/client/googleapis/GoogleHeaders;->SLUG_ESCAPER:Lcom/google/api/client/util/escape/PercentEscaper;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 76
    invoke-direct {p0}, Lcom/google/api/client/http/HttpHeaders;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/google/api/client/http/HttpHeaders;)V
    .locals 0
    .param p1, "headers"    # Lcom/google/api/client/http/HttpHeaders;

    .prologue
    .line 84
    invoke-direct {p0}, Lcom/google/api/client/http/HttpHeaders;-><init>()V

    .line 85
    invoke-virtual {p0, p1}, Lcom/google/api/client/googleapis/GoogleHeaders;->fromHttpHeaders(Lcom/google/api/client/http/HttpHeaders;)V

    .line 86
    return-void
.end method

.method public static getGoogleLoginValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "authToken"    # Ljava/lang/String;

    .prologue
    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GoogleLogin auth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final getGDataClient()Ljava/lang/String;
    .locals 1

    .prologue
    .line 220
    iget-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->gdataClient:Ljava/lang/String;

    return-object v0
.end method

.method public final getGDataKey()Ljava/lang/String;
    .locals 1

    .prologue
    .line 239
    iget-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->gdataKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getGDataVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 182
    iget-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->gdataVersion:Ljava/lang/String;

    return-object v0
.end method

.method public final getMethodOverride()Ljava/lang/String;
    .locals 1

    .prologue
    .line 257
    iget-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->methodOverride:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .locals 1

    .prologue
    .line 201
    iget-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getUploadContentLength()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 127
    iget-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->uploadContentLength:Ljava/lang/Long;

    return-object v0
.end method

.method public final getUploadContentType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 156
    iget-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->uploadContentType:Ljava/lang/String;

    return-object v0
.end method

.method public setApplicationName(Ljava/lang/String;)V
    .locals 0
    .param p1, "applicationName"    # Ljava/lang/String;

    .prologue
    .line 101
    invoke-virtual {p0, p1}, Lcom/google/api/client/googleapis/GoogleHeaders;->setUserAgent(Ljava/lang/String;)V

    .line 102
    return-void
.end method

.method public setDeveloperId(Ljava/lang/String;)V
    .locals 2
    .param p1, "developerId"    # Ljava/lang/String;

    .prologue
    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->gdataKey:Ljava/lang/String;

    .line 107
    return-void
.end method

.method public final setGDataClient(Ljava/lang/String;)V
    .locals 0
    .param p1, "gdataClient"    # Ljava/lang/String;

    .prologue
    .line 229
    iput-object p1, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->gdataClient:Ljava/lang/String;

    .line 230
    return-void
.end method

.method public final setGDataKey(Ljava/lang/String;)V
    .locals 0
    .param p1, "gdataKey"    # Ljava/lang/String;

    .prologue
    .line 248
    iput-object p1, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->gdataKey:Ljava/lang/String;

    .line 249
    return-void
.end method

.method public final setGDataVersion(Ljava/lang/String;)V
    .locals 0
    .param p1, "gdataVersion"    # Ljava/lang/String;

    .prologue
    .line 191
    iput-object p1, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->gdataVersion:Ljava/lang/String;

    .line 192
    return-void
.end method

.method public setGoogleLogin(Ljava/lang/String;)V
    .locals 1
    .param p1, "authToken"    # Ljava/lang/String;

    .prologue
    .line 113
    invoke-static {p1}, Lcom/google/api/client/googleapis/GoogleHeaders;->getGoogleLoginValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/api/client/googleapis/GoogleHeaders;->setAuthorization(Ljava/lang/String;)V

    .line 114
    return-void
.end method

.method public final setMethodOverride(Ljava/lang/String;)V
    .locals 0
    .param p1, "methodOverride"    # Ljava/lang/String;

    .prologue
    .line 266
    iput-object p1, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->methodOverride:Ljava/lang/String;

    .line 267
    return-void
.end method

.method public final setSlug(Ljava/lang/String;)V
    .locals 0
    .param p1, "slug"    # Ljava/lang/String;

    .prologue
    .line 211
    iput-object p1, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->slug:Ljava/lang/String;

    .line 212
    return-void
.end method

.method public setSlugFromFileName(Ljava/lang/String;)V
    .locals 1
    .param p1, "fileName"    # Ljava/lang/String;

    .prologue
    .line 93
    sget-object v0, Lcom/google/api/client/googleapis/GoogleHeaders;->SLUG_ESCAPER:Lcom/google/api/client/util/escape/PercentEscaper;

    invoke-virtual {v0, p1}, Lcom/google/api/client/util/escape/PercentEscaper;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->slug:Ljava/lang/String;

    .line 94
    return-void
.end method

.method public final setUploadContentLength(J)V
    .locals 1
    .param p1, "uploadContentLength"    # J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 147
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->uploadContentLength:Ljava/lang/Long;

    .line 148
    return-void
.end method

.method public final setUploadContentLength(Ljava/lang/Long;)V
    .locals 0
    .param p1, "uploadContentLength"    # Ljava/lang/Long;

    .prologue
    .line 136
    iput-object p1, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->uploadContentLength:Ljava/lang/Long;

    .line 137
    return-void
.end method

.method public final setUploadContentType(Ljava/lang/String;)V
    .locals 0
    .param p1, "uploadContentType"    # Ljava/lang/String;

    .prologue
    .line 165
    iput-object p1, p0, Lcom/google/api/client/googleapis/GoogleHeaders;->uploadContentType:Ljava/lang/String;

    .line 166
    return-void
.end method
