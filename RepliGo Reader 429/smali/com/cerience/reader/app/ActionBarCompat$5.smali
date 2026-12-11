.class Lcom/cerience/reader/app/ActionBarCompat$5;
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
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarCompat$5;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 163
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarCompat$5;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat$5;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-static {v1}, Lcom/cerience/reader/app/ActionBarCompat;->access$0(Lcom/cerience/reader/app/ActionBarCompat;)Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/ActionBarCompat$5;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-static {v2}, Lcom/cerience/reader/app/ActionBarCompat;->access$1(Lcom/cerience/reader/app/ActionBarCompat;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/ActionBarCompat;->showOverflowMenu(Landroid/app/Activity;I)V

    .line 164
    return-void
.end method
