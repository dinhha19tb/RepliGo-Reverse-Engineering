.class Lcom/box/restclientv2/interfaces/InterfacesTest$3;
.super Ljava/lang/Object;
.source "InterfacesTest.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxRESTClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/box/restclientv2/interfaces/InterfacesTest;->setUp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;


# direct methods
.method constructor <init>(Lcom/box/restclientv2/interfaces/InterfacesTest;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/box/restclientv2/interfaces/InterfacesTest$3;->this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;
    .locals 1
    .param p1, "boxRequest"    # Lcom/box/restclientv2/interfaces/IBoxRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 53
    iget-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest$3;->this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;

    invoke-static {v0}, Lcom/box/restclientv2/interfaces/InterfacesTest;->access$0(Lcom/box/restclientv2/interfaces/InterfacesTest;)Lcom/box/restclientv2/interfaces/IBoxResponse;

    move-result-object v0

    return-object v0
.end method
