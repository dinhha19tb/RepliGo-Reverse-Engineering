.class Lcom/cerience/reader/app/ActionBarCompat$1;
.super Ljava/lang/Object;
.source "ActionBarCompat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ActionBarCompat;->loadMenu(Landroid/app/Activity;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ActionBarCompat;

.field private final synthetic val$item:Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ActionBarCompat;Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarCompat$1;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    iput-object p2, p0, Lcom/cerience/reader/app/ActionBarCompat$1;->val$item:Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 101
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarCompat$1;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-static {v0}, Lcom/cerience/reader/app/ActionBarCompat;->access$0(Lcom/cerience/reader/app/ActionBarCompat;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat$1;->val$item:Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    .line 102
    return-void
.end method
