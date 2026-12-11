.class Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;
.super Ljava/lang/Object;
.source "StandardSecurityHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/StandardSecurityHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StandardAuthData"
.end annotation


# instance fields
.field ownerPassword:Ljava/lang/String;

.field userPassword:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "ownerPasswordA"    # Ljava/lang/String;
    .param p2, "userPasswordA"    # Ljava/lang/String;

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;->ownerPassword:Ljava/lang/String;

    .line 27
    iput-object p2, p0, Lcom/cerience/reader/pdf/StandardSecurityHandler$StandardAuthData;->userPassword:Ljava/lang/String;

    .line 28
    return-void
.end method
