.class Lcom/box/restclientv2/interfaces/InterfacesTest$6;
.super Ljava/lang/Object;
.source "InterfacesTest.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxResponseParser;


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
    iput-object p1, p0, Lcom/box/restclientv2/interfaces/InterfacesTest$6;->this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;
    .locals 1
    .param p1, "response"    # Lcom/box/restclientv2/interfaces/IBoxResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 152
    const-string v0, "parsed response"

    return-object v0
.end method
