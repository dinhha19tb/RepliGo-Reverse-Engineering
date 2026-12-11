.class Lcom/cerience/reader/app/NavigationBar$Thumbnail;
.super Ljava/lang/Object;
.source "NavigationBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/NavigationBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Thumbnail"
.end annotation


# instance fields
.field public height:I

.field final synthetic this$0:Lcom/cerience/reader/app/NavigationBar;

.field public width:I


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/NavigationBar;II)V
    .locals 0
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 312
    iput-object p1, p0, Lcom/cerience/reader/app/NavigationBar$Thumbnail;->this$0:Lcom/cerience/reader/app/NavigationBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 313
    iput p2, p0, Lcom/cerience/reader/app/NavigationBar$Thumbnail;->width:I

    .line 314
    iput p3, p0, Lcom/cerience/reader/app/NavigationBar$Thumbnail;->height:I

    .line 315
    return-void
.end method
