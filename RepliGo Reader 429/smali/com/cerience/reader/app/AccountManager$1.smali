.class Lcom/cerience/reader/app/AccountManager$1;
.super Ljava/lang/Object;
.source "AccountManager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AccountManager;->getFileItems(Z)[Lcom/cerience/reader/app/FileItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/cerience/reader/app/FileItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/AccountManager;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AccountManager;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AccountManager$1;->this$0:Lcom/cerience/reader/app/AccountManager;

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/FileItem;)I
    .locals 3
    .param p1, "f1"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "f2"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 160
    iget-object v1, p0, Lcom/cerience/reader/app/AccountManager$1;->this$0:Lcom/cerience/reader/app/AccountManager;

    invoke-static {v1}, Lcom/cerience/reader/app/AccountManager;->access$1(Lcom/cerience/reader/app/AccountManager;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager$1;->this$0:Lcom/cerience/reader/app/AccountManager;

    invoke-static {v2}, Lcom/cerience/reader/app/AccountManager;->access$1(Lcom/cerience/reader/app/AccountManager;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    .line 161
    .local v0, "retVal":I
    if-nez v0, :cond_0

    .line 162
    iget-object v1, p0, Lcom/cerience/reader/app/AccountManager$1;->this$0:Lcom/cerience/reader/app/AccountManager;

    invoke-static {v1}, Lcom/cerience/reader/app/AccountManager;->access$1(Lcom/cerience/reader/app/AccountManager;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/cerience/reader/app/FileItem;->getDetails(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager$1;->this$0:Lcom/cerience/reader/app/AccountManager;

    invoke-static {v2}, Lcom/cerience/reader/app/AccountManager;->access$1(Lcom/cerience/reader/app/AccountManager;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/cerience/reader/app/FileItem;->getDetails(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    .line 164
    :cond_0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lcom/cerience/reader/app/FileItem;

    check-cast p2, Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/app/AccountManager$1;->compare(Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/FileItem;)I

    move-result v0

    return v0
.end method
