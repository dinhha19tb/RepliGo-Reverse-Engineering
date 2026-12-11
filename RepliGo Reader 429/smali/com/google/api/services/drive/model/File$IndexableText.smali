.class public final Lcom/google/api/services/drive/model/File$IndexableText;
.super Lcom/google/api/client/json/GenericJson;
.source "File.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/model/File;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IndexableText"
.end annotation


# instance fields
.field private text:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 1565
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public getText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1579
    iget-object v0, p0, Lcom/google/api/services/drive/model/File$IndexableText;->text:Ljava/lang/String;

    return-object v0
.end method

.method public setText(Ljava/lang/String;)Lcom/google/api/services/drive/model/File$IndexableText;
    .locals 0

    .prologue
    .line 1587
    iput-object p1, p0, Lcom/google/api/services/drive/model/File$IndexableText;->text:Ljava/lang/String;

    .line 1588
    return-object p0
.end method
