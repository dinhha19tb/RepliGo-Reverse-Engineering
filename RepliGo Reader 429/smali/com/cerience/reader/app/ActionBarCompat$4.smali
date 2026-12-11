.class Lcom/cerience/reader/app/ActionBarCompat$4;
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


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ActionBarCompat;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarCompat$4;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v3, -0x1

    .line 149
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat$4;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/ActionBarCompat;->show(Z)Z

    .line 152
    new-instance v0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat$4;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-static {v1}, Lcom/cerience/reader/app/ActionBarCompat;->access$0(Lcom/cerience/reader/app/ActionBarCompat;)Landroid/app/Activity;

    move-result-object v1

    const v2, 0x7f07001c

    move v4, v3

    move v5, v3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;-><init>(Landroid/content/Context;IIII)V

    .line 153
    .local v0, "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat$4;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-static {v1}, Lcom/cerience/reader/app/ActionBarCompat;->access$0(Lcom/cerience/reader/app/ActionBarCompat;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    .line 154
    return-void
.end method
