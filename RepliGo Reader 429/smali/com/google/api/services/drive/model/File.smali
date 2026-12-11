.class public final Lcom/google/api/services/drive/model/File;
.super Lcom/google/api/client/json/GenericJson;
.source "File.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/api/services/drive/model/File$Thumbnail;,
        Lcom/google/api/services/drive/model/File$Labels;,
        Lcom/google/api/services/drive/model/File$IndexableText;,
        Lcom/google/api/services/drive/model/File$ImageMediaMetadata;
    }
.end annotation


# instance fields
.field private alternateLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private createdDate:Lcom/google/api/client/util/DateTime;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private description:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private downloadUrl:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private editable:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private embedLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private etag:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private explicitlyTrashed:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private exportLinks:Ljava/util/Map;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private fileExtension:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private fileSize:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/json/JsonString;
    .end annotation

    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private iconLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private imageMediaMetadata:Lcom/google/api/services/drive/model/File$ImageMediaMetadata;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private indexableText:Lcom/google/api/services/drive/model/File$IndexableText;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private kind:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private labels:Lcom/google/api/services/drive/model/File$Labels;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private lastModifyingUserName:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private lastViewedByMeDate:Lcom/google/api/client/util/DateTime;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private md5Checksum:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private mimeType:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private modifiedByMeDate:Lcom/google/api/client/util/DateTime;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private modifiedDate:Lcom/google/api/client/util/DateTime;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private originalFilename:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private ownerNames:Ljava/util/List;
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

.field private parents:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/ParentReference;",
            ">;"
        }
    .end annotation
.end field

.field private quotaBytesUsed:Ljava/lang/Long;
    .annotation runtime Lcom/google/api/client/json/JsonString;
    .end annotation

    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private selfLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private sharedWithMeDate:Lcom/google/api/client/util/DateTime;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private thumbnail:Lcom/google/api/services/drive/model/File$Thumbnail;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private thumbnailLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private title:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private userPermission:Lcom/google/api/services/drive/model/Permission;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private webContentLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private webViewLink:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private writersCanShare:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 243
    const-class v0, Lcom/google/api/services/drive/model/ParentReference;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    .line 244
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    .line 1724
    return-void
.end method


# virtual methods
.method public getAlternateLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 325
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->alternateLink:Ljava/lang/String;

    return-object v0
.end method

.method public getCreatedDate()Lcom/google/api/client/util/DateTime;
    .locals 1

    .prologue
    .line 342
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->createdDate:Lcom/google/api/client/util/DateTime;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .prologue
    .line 359
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 377
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->downloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getEditable()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 395
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->editable:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getEmbedLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 412
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->embedLink:Ljava/lang/String;

    return-object v0
.end method

.method public getEtag()Ljava/lang/String;
    .locals 1

    .prologue
    .line 429
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->etag:Ljava/lang/String;

    return-object v0
.end method

.method public getExplicitlyTrashed()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 447
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->explicitlyTrashed:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getExportLinks()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 465
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->exportLinks:Ljava/util/Map;

    return-object v0
.end method

.method public getFileExtension()Ljava/lang/String;
    .locals 1

    .prologue
    .line 484
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->fileExtension:Ljava/lang/String;

    return-object v0
.end method

.method public getFileSize()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 504
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->fileSize:Ljava/lang/Long;

    return-object v0
.end method

.method public getIconLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 522
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->iconLink:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 539
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getImageMediaMetadata()Lcom/google/api/services/drive/model/File$ImageMediaMetadata;
    .locals 1

    .prologue
    .line 557
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->imageMediaMetadata:Lcom/google/api/services/drive/model/File$ImageMediaMetadata;

    return-object v0
.end method

.method public getIndexableText()Lcom/google/api/services/drive/model/File$IndexableText;
    .locals 1

    .prologue
    .line 575
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->indexableText:Lcom/google/api/services/drive/model/File$IndexableText;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .prologue
    .line 592
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getLabels()Lcom/google/api/services/drive/model/File$Labels;
    .locals 1

    .prologue
    .line 609
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->labels:Lcom/google/api/services/drive/model/File$Labels;

    return-object v0
.end method

.method public getLastModifyingUserName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 627
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->lastModifyingUserName:Ljava/lang/String;

    return-object v0
.end method

.method public getLastViewedByMeDate()Lcom/google/api/client/util/DateTime;
    .locals 1

    .prologue
    .line 645
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->lastViewedByMeDate:Lcom/google/api/client/util/DateTime;

    return-object v0
.end method

.method public getMd5Checksum()Ljava/lang/String;
    .locals 1

    .prologue
    .line 663
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->md5Checksum:Ljava/lang/String;

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 683
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public getModifiedByMeDate()Lcom/google/api/client/util/DateTime;
    .locals 1

    .prologue
    .line 703
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->modifiedByMeDate:Lcom/google/api/client/util/DateTime;

    return-object v0
.end method

.method public getModifiedDate()Lcom/google/api/client/util/DateTime;
    .locals 1

    .prologue
    .line 722
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->modifiedDate:Lcom/google/api/client/util/DateTime;

    return-object v0
.end method

.method public getOriginalFilename()Ljava/lang/String;
    .locals 1

    .prologue
    .line 742
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->originalFilename:Ljava/lang/String;

    return-object v0
.end method

.method public getOwnerNames()Ljava/util/List;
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
    .line 761
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->ownerNames:Ljava/util/List;

    return-object v0
.end method

.method public getParents()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/ParentReference;",
            ">;"
        }
    .end annotation

    .prologue
    .line 780
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->parents:Ljava/util/List;

    return-object v0
.end method

.method public getQuotaBytesUsed()Ljava/lang/Long;
    .locals 1

    .prologue
    .line 799
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->quotaBytesUsed:Ljava/lang/Long;

    return-object v0
.end method

.method public getSelfLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 816
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->selfLink:Ljava/lang/String;

    return-object v0
.end method

.method public getSharedWithMeDate()Lcom/google/api/client/util/DateTime;
    .locals 1

    .prologue
    .line 833
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->sharedWithMeDate:Lcom/google/api/client/util/DateTime;

    return-object v0
.end method

.method public getThumbnail()Lcom/google/api/services/drive/model/File$Thumbnail;
    .locals 1

    .prologue
    .line 851
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->thumbnail:Lcom/google/api/services/drive/model/File$Thumbnail;

    return-object v0
.end method

.method public getThumbnailLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 869
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->thumbnailLink:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .prologue
    .line 886
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getUserPermission()Lcom/google/api/services/drive/model/Permission;
    .locals 1

    .prologue
    .line 903
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->userPermission:Lcom/google/api/services/drive/model/Permission;

    return-object v0
.end method

.method public getWebContentLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 922
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->webContentLink:Ljava/lang/String;

    return-object v0
.end method

.method public getWebViewLink()Ljava/lang/String;
    .locals 1

    .prologue
    .line 942
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->webViewLink:Ljava/lang/String;

    return-object v0
.end method

.method public getWritersCanShare()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 960
    iget-object v0, p0, Lcom/google/api/services/drive/model/File;->writersCanShare:Ljava/lang/Boolean;

    return-object v0
.end method

.method public setAlternateLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 333
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->alternateLink:Ljava/lang/String;

    .line 334
    return-object p0
.end method

.method public setCreatedDate(Lcom/google/api/client/util/DateTime;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 350
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->createdDate:Lcom/google/api/client/util/DateTime;

    .line 351
    return-object p0
.end method

.method public setDescription(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 367
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->description:Ljava/lang/String;

    .line 368
    return-object p0
.end method

.method public setDownloadUrl(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 386
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->downloadUrl:Ljava/lang/String;

    .line 387
    return-object p0
.end method

.method public setEditable(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 403
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->editable:Ljava/lang/Boolean;

    .line 404
    return-object p0
.end method

.method public setEmbedLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 420
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->embedLink:Ljava/lang/String;

    .line 421
    return-object p0
.end method

.method public setEtag(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 437
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->etag:Ljava/lang/String;

    .line 438
    return-object p0
.end method

.method public setExplicitlyTrashed(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 456
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->explicitlyTrashed:Ljava/lang/Boolean;

    .line 457
    return-object p0
.end method

.method public setExportLinks(Ljava/util/Map;)Lcom/google/api/services/drive/model/File;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/api/services/drive/model/File;"
        }
    .end annotation

    .prologue
    .line 473
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->exportLinks:Ljava/util/Map;

    .line 474
    return-object p0
.end method

.method public setFileExtension(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 494
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->fileExtension:Ljava/lang/String;

    .line 495
    return-object p0
.end method

.method public setFileSize(Ljava/lang/Long;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 513
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->fileSize:Ljava/lang/Long;

    .line 514
    return-object p0
.end method

.method public setIconLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 530
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->iconLink:Ljava/lang/String;

    .line 531
    return-object p0
.end method

.method public setId(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 547
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->id:Ljava/lang/String;

    .line 548
    return-object p0
.end method

.method public setImageMediaMetadata(Lcom/google/api/services/drive/model/File$ImageMediaMetadata;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 566
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->imageMediaMetadata:Lcom/google/api/services/drive/model/File$ImageMediaMetadata;

    .line 567
    return-object p0
.end method

.method public setIndexableText(Lcom/google/api/services/drive/model/File$IndexableText;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 583
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->indexableText:Lcom/google/api/services/drive/model/File$IndexableText;

    .line 584
    return-object p0
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 600
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->kind:Ljava/lang/String;

    .line 601
    return-object p0
.end method

.method public setLabels(Lcom/google/api/services/drive/model/File$Labels;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 617
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->labels:Lcom/google/api/services/drive/model/File$Labels;

    .line 618
    return-object p0
.end method

.method public setLastModifyingUserName(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 636
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->lastModifyingUserName:Ljava/lang/String;

    .line 637
    return-object p0
.end method

.method public setLastViewedByMeDate(Lcom/google/api/client/util/DateTime;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 653
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->lastViewedByMeDate:Lcom/google/api/client/util/DateTime;

    .line 654
    return-object p0
.end method

.method public setMd5Checksum(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 672
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->md5Checksum:Ljava/lang/String;

    .line 673
    return-object p0
.end method

.method public setMimeType(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 693
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->mimeType:Ljava/lang/String;

    .line 694
    return-object p0
.end method

.method public setModifiedByMeDate(Lcom/google/api/client/util/DateTime;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 712
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->modifiedByMeDate:Lcom/google/api/client/util/DateTime;

    .line 713
    return-object p0
.end method

.method public setModifiedDate(Lcom/google/api/client/util/DateTime;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 731
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->modifiedDate:Lcom/google/api/client/util/DateTime;

    .line 732
    return-object p0
.end method

.method public setOriginalFilename(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 752
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->originalFilename:Ljava/lang/String;

    .line 753
    return-object p0
.end method

.method public setOwnerNames(Ljava/util/List;)Lcom/google/api/services/drive/model/File;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/api/services/drive/model/File;"
        }
    .end annotation

    .prologue
    .line 769
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->ownerNames:Ljava/util/List;

    .line 770
    return-object p0
.end method

.method public setParents(Ljava/util/List;)Lcom/google/api/services/drive/model/File;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/google/api/services/drive/model/ParentReference;",
            ">;)",
            "Lcom/google/api/services/drive/model/File;"
        }
    .end annotation

    .prologue
    .line 790
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->parents:Ljava/util/List;

    .line 791
    return-object p0
.end method

.method public setQuotaBytesUsed(Ljava/lang/Long;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 807
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->quotaBytesUsed:Ljava/lang/Long;

    .line 808
    return-object p0
.end method

.method public setSelfLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 824
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->selfLink:Ljava/lang/String;

    .line 825
    return-object p0
.end method

.method public setSharedWithMeDate(Lcom/google/api/client/util/DateTime;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 841
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->sharedWithMeDate:Lcom/google/api/client/util/DateTime;

    .line 842
    return-object p0
.end method

.method public setThumbnail(Lcom/google/api/services/drive/model/File$Thumbnail;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 860
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->thumbnail:Lcom/google/api/services/drive/model/File$Thumbnail;

    .line 861
    return-object p0
.end method

.method public setThumbnailLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 877
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->thumbnailLink:Ljava/lang/String;

    .line 878
    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 894
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->title:Ljava/lang/String;

    .line 895
    return-object p0
.end method

.method public setUserPermission(Lcom/google/api/services/drive/model/Permission;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 911
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->userPermission:Lcom/google/api/services/drive/model/Permission;

    .line 912
    return-object p0
.end method

.method public setWebContentLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 932
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->webContentLink:Ljava/lang/String;

    .line 933
    return-object p0
.end method

.method public setWebViewLink(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 951
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->webViewLink:Ljava/lang/String;

    .line 952
    return-object p0
.end method

.method public setWritersCanShare(Ljava/lang/Boolean;)Lcom/google/api/services/drive/model/File;
    .locals 0

    .prologue
    .line 968
    iput-object p1, p0, Lcom/google/api/services/drive/model/File;->writersCanShare:Ljava/lang/Boolean;

    .line 969
    return-object p0
.end method
