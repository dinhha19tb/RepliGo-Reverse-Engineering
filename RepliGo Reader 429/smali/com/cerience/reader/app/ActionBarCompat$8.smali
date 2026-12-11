.class Lcom/cerience/reader/app/ActionBarCompat$8;
.super Ljava/lang/Object;
.source "ActionBarCompat.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ActionBarCompat;->showOverflowMenu(Landroid/app/Activity;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ActionBarCompat;

.field private final synthetic val$activity:Landroid/app/Activity;

.field private final synthetic val$ids:[I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ActionBarCompat;Landroid/app/Activity;[I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarCompat$8;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    iput-object p2, p0, Lcom/cerience/reader/app/ActionBarCompat$8;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cerience/reader/app/ActionBarCompat$8;->val$ids:[I

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "item"    # I

    .prologue
    const/4 v3, -0x1

    .line 311
    new-instance v0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat$8;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/cerience/reader/app/ActionBarCompat$8;->val$ids:[I

    aget v2, v2, p2

    move v4, v3

    move v5, v3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;-><init>(Landroid/content/Context;IIII)V

    .line 312
    .local v0, "actionItem":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat$8;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    .line 313
    return-void
.end method
