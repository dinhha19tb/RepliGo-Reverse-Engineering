.class Lcom/cerience/reader/app/HomeScreen$TabsAdapter$DummyTabFactory;
.super Ljava/lang/Object;
.source "HomeScreen.java"

# interfaces
.implements Landroid/widget/TabHost$TabContentFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/HomeScreen$TabsAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DummyTabFactory"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field final synthetic this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;Landroid/content/Context;)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 438
    iput-object p1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$DummyTabFactory;->this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 439
    iput-object p2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$DummyTabFactory;->mContext:Landroid/content/Context;

    .line 440
    return-void
.end method


# virtual methods
.method public createTabContent(Ljava/lang/String;)Landroid/view/View;
    .locals 3
    .param p1, "tag"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 444
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$DummyTabFactory;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 445
    .local v0, "v":Landroid/view/View;
    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumWidth(I)V

    .line 446
    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    .line 447
    return-object v0
.end method
