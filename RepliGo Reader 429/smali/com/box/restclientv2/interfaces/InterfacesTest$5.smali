.class Lcom/box/restclientv2/interfaces/InterfacesTest$5;
.super Ljava/lang/Object;
.source "InterfacesTest.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxResponse;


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
    iput-object p1, p0, Lcom/box/restclientv2/interfaces/InterfacesTest$5;->this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public parseResponse(Lcom/box/restclientv2/interfaces/IBoxResponseParser;Lcom/box/restclientv2/interfaces/IBoxResponseParser;)Ljava/lang/Object;
    .locals 1
    .param p1, "responseParser"    # Lcom/box/restclientv2/interfaces/IBoxResponseParser;
    .param p2, "errorParser"    # Lcom/box/restclientv2/interfaces/IBoxResponseParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 144
    const-string v0, "parsed response"

    return-object v0
.end method
