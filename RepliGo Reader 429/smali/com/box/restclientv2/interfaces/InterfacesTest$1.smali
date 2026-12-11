.class Lcom/box/restclientv2/interfaces/InterfacesTest$1;
.super Ljava/lang/Object;
.source "InterfacesTest.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxRequestAuth;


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
    iput-object p1, p0, Lcom/box/restclientv2/interfaces/InterfacesTest$1;->this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setAuth(Lcom/box/restclientv2/interfaces/IBoxRequest;)V
    .locals 0
    .param p1, "request"    # Lcom/box/restclientv2/interfaces/IBoxRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 40
    return-void
.end method
