.class Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest$1;
.super Ljava/lang/Thread;
.source "OAuthMultithreadTest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;->aThreadMakesCallsRandomly()Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;


# direct methods
.method constructor <init>(Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest$1;->this$0:Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;

    .line 66
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 70
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    .line 73
    .local v1, "random":Ljava/util/Random;
    :goto_0
    :try_start_0
    iget-object v3, p0, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest$1;->this$0:Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;

    invoke-static {v3}, Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;->access$0(Lcom/box/restclientv2/authorization/oauthmultithread/OAuthMultithreadTest;)I

    move-result v2

    .line 75
    .local v2, "statusCode":I
    const/16 v3, 0xc8

    invoke-static {v3, v2}, Ljunit/framework/Assert;->assertEquals(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 83
    .end local v2    # "statusCode":I
    :goto_1
    const/16 v3, 0x32

    :try_start_1
    invoke-virtual {v1, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    int-to-long v3, v3

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 85
    :catch_0
    move-exception v3

    goto :goto_0

    .line 77
    :catch_1
    move-exception v0

    .line 79
    .local v0, "e":Ljava/lang/Exception;
    const/4 v3, 0x1

    sget-boolean v4, Lcom/box/restclientv2/authorization/oauthmultithread/MockOAuthManager;->refreshShouldFail:Z

    invoke-static {v3, v4}, Ljunit/framework/Assert;->assertEquals(ZZ)V

    goto :goto_1
.end method
