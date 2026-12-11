.class public Lcom/microsoft/live/LiveAuthException;
.super Ljava/lang/Exception;
.source "LiveAuthException.java"


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final serialVersionUID:J = 0x2ebff25dba7416c8L


# instance fields
.field private final error:Ljava/lang/String;

.field private final errorUri:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 12
    const-class v0, Lcom/microsoft/live/LiveAuthException;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveAuthException;->$assertionsDisabled:Z

    .line 14
    return-void

    .line 12
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "errorMessage"    # Ljava/lang/String;

    .prologue
    .line 21
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/microsoft/live/LiveAuthException;->error:Ljava/lang/String;

    .line 23
    const-string v0, ""

    iput-object v0, p0, Lcom/microsoft/live/LiveAuthException;->errorUri:Ljava/lang/String;

    .line 24
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "error"    # Ljava/lang/String;
    .param p2, "errorDescription"    # Ljava/lang/String;
    .param p3, "errorUri"    # Ljava/lang/String;

    .prologue
    .line 33
    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 35
    sget-boolean v0, Lcom/microsoft/live/LiveAuthException;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 37
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveAuthException;->error:Ljava/lang/String;

    .line 38
    iput-object p3, p0, Lcom/microsoft/live/LiveAuthException;->errorUri:Ljava/lang/String;

    .line 39
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1
    .param p1, "error"    # Ljava/lang/String;
    .param p2, "errorDescription"    # Ljava/lang/String;
    .param p3, "errorUri"    # Ljava/lang/String;
    .param p4, "cause"    # Ljava/lang/Throwable;

    .prologue
    .line 42
    invoke-direct {p0, p2, p4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 44
    sget-boolean v0, Lcom/microsoft/live/LiveAuthException;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 46
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveAuthException;->error:Ljava/lang/String;

    .line 47
    iput-object p3, p0, Lcom/microsoft/live/LiveAuthException;->errorUri:Ljava/lang/String;

    .line 48
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1
    .param p1, "errorMessage"    # Ljava/lang/String;
    .param p2, "throwable"    # Ljava/lang/Throwable;

    .prologue
    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 28
    const-string v0, ""

    iput-object v0, p0, Lcom/microsoft/live/LiveAuthException;->error:Ljava/lang/String;

    .line 29
    const-string v0, ""

    iput-object v0, p0, Lcom/microsoft/live/LiveAuthException;->errorUri:Ljava/lang/String;

    .line 30
    return-void
.end method


# virtual methods
.method public getError()Ljava/lang/String;
    .locals 1

    .prologue
    .line 54
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthException;->error:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorUri()Ljava/lang/String;
    .locals 1

    .prologue
    .line 61
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthException;->errorUri:Ljava/lang/String;

    return-object v0
.end method
