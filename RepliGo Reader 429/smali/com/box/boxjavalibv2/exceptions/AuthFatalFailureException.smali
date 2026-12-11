.class public Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
.super Lcom/box/restclientv2/exceptions/BoxSDKException;
.source "AuthFatalFailureException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private callerResponsibleForFix:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Lcom/box/restclientv2/exceptions/BoxSDKException;-><init>()V

    .line 18
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 29
    invoke-direct {p0, p1}, Lcom/box/restclientv2/exceptions/BoxSDKException;-><init>(Ljava/lang/String;)V

    .line 30
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0
    .param p1, "callerResponsibleForFix"    # Z

    .prologue
    .line 21
    invoke-direct {p0}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;-><init>()V

    .line 22
    iput-boolean p1, p0, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;->callerResponsibleForFix:Z

    .line 23
    return-void
.end method


# virtual methods
.method public isCallerResponsibleForFix()Z
    .locals 1

    .prologue
    .line 36
    iget-boolean v0, p0, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;->callerResponsibleForFix:Z

    return v0
.end method
