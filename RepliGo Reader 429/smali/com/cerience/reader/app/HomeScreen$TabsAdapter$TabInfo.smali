.class Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;
.super Ljava/lang/Object;
.source "HomeScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/HomeScreen$TabsAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TabInfo"
.end annotation


# instance fields
.field private final args:Landroid/os/Bundle;

.field private final clss:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field final synthetic this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 0
    .param p3, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .prologue
    .line 426
    .local p2, "clss":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    iput-object p1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;->this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 427
    iput-object p2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;->clss:Ljava/lang/Class;

    .line 428
    iput-object p3, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;->args:Landroid/os/Bundle;

    .line 429
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;)Landroid/os/Bundle;
    .locals 1

    .prologue
    .line 424
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;->args:Landroid/os/Bundle;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;)Ljava/lang/Class;
    .locals 1

    .prologue
    .line 423
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;->clss:Ljava/lang/Class;

    return-object v0
.end method
