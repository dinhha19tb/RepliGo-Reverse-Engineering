.class public Lcom/cerience/reader/pdf/LinkUnknown;
.super Lcom/cerience/reader/pdf/LinkAction;
.source "LinkUnknown.java"


# instance fields
.field private action:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "actionA"    # Ljava/lang/String;

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LinkAction;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/cerience/reader/pdf/LinkUnknown;->action:Ljava/lang/String;

    .line 29
    return-void
.end method


# virtual methods
.method public getAction()Ljava/lang/String;
    .locals 1

    .prologue
    .line 42
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkUnknown;->action:Ljava/lang/String;

    return-object v0
.end method

.method public getKind()I
    .locals 1

    .prologue
    .line 35
    const/4 v0, 0x7

    return v0
.end method
