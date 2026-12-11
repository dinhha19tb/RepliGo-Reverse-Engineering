.class Lcom/cerience/reader/app/HomeScreen$TabsAdapter$1;
.super Ljava/lang/Object;
.source "HomeScreen.java"

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/HomeScreen$TabsAdapter;-><init>(Lcom/cerience/reader/app/HomeScreen;Landroid/support/v4/app/FragmentActivity;Landroid/widget/TabHost;Landroid/support/v4/view/ViewPager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$1;->this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabChanged(Ljava/lang/String;)V
    .locals 2
    .param p1, "tabId"    # Ljava/lang/String;

    .prologue
    .line 304
    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$1;->this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    invoke-static {v1}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->access$0(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)Landroid/widget/TabHost;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v0

    .line 305
    .local v0, "position":I
    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$1;->this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    invoke-static {v1}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->access$1(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)Landroid/support/v4/view/ViewPager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 306
    return-void
.end method
