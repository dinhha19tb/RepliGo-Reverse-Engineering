.class Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
.super Ljava/lang/Object;
.source "BookmarksPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/BookmarksPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BookmarkItem"
.end annotation


# instance fields
.field public expanded:Z

.field public level:I

.field public name:Ljava/lang/String;

.field public oi:Lcom/cerience/reader/pdf/OutlineItem;

.field outline:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/OutlineItem;",
            ">;"
        }
    .end annotation
.end field

.field public pageNum:I

.field final synthetic this$0:Lcom/cerience/reader/app/BookmarksPopup;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/pdf/OutlineItem;I)V
    .locals 0
    .param p2, "oi"    # Lcom/cerience/reader/pdf/OutlineItem;
    .param p3, "level"    # I

    .prologue
    .line 334
    iput-object p1, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 335
    iput-object p2, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    .line 336
    iput p3, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->level:I

    .line 337
    return-void
.end method

.method public constructor <init>(Lcom/cerience/reader/app/BookmarksPopup;Ljava/lang/String;II)V
    .locals 0
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "pageNum"    # I
    .param p4, "level"    # I

    .prologue
    .line 312
    iput-object p1, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 313
    iput-object p2, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->name:Ljava/lang/String;

    .line 314
    iput p3, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->pageNum:I

    .line 315
    iput p4, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->level:I

    .line 316
    return-void
.end method

.method public constructor <init>(Lcom/cerience/reader/app/BookmarksPopup;Ljava/lang/String;Ljava/util/Vector;I)V
    .locals 0
    .param p2, "name"    # Ljava/lang/String;
    .param p4, "level"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/OutlineItem;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 323
    .local p3, "outline":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/OutlineItem;>;"
    iput-object p1, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 324
    iput-object p2, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->name:Ljava/lang/String;

    .line 325
    iput-object p3, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->outline:Ljava/util/Vector;

    .line 326
    iput p4, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->level:I

    .line 327
    return-void
.end method
