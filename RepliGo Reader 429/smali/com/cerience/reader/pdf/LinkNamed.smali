.class public Lcom/cerience/reader/pdf/LinkNamed;
.super Lcom/cerience/reader/pdf/LinkAction;
.source "LinkNamed.java"


# instance fields
.field private name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .param p1, "nameObj"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LinkAction;-><init>()V

    .line 30
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 31
    :cond_0
    new-instance v0, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v1, "Illegal named-type link"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 33
    :cond_1
    check-cast p1, Ljava/lang/String;

    .end local p1    # "nameObj":Ljava/lang/Object;
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkNamed;->name:Ljava/lang/String;

    .line 34
    return-void
.end method


# virtual methods
.method public getKind()I
    .locals 1

    .prologue
    .line 40
    const/4 v0, 0x5

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 47
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkNamed;->name:Ljava/lang/String;

    return-object v0
.end method
