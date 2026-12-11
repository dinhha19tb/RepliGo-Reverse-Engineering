.class Lcom/cerience/reader/app/Toolbar$6;
.super Ljava/lang/Object;
.source "Toolbar.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Toolbar;->hookButton(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/Toolbar;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Toolbar;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Toolbar$6;->this$0:Lcom/cerience/reader/app/Toolbar;

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 112
    iget-object v0, p0, Lcom/cerience/reader/app/Toolbar$6;->this$0:Lcom/cerience/reader/app/Toolbar;

    invoke-static {v0, p1}, Lcom/cerience/reader/app/Toolbar;->access$1(Lcom/cerience/reader/app/Toolbar;Landroid/view/View;)V

    .line 113
    const/4 v0, 0x1

    return v0
.end method
