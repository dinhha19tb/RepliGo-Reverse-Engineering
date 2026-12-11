.class Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
.super Ljava/lang/Exception;
.source "MicrosoftSkyDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/MicrosoftSkyDrive;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AuthException"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;


# direct methods
.method private constructor <init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;)V
    .locals 0

    .prologue
    .line 828
    iput-object p1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;)V
    .locals 0

    .prologue
    .line 828
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;-><init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;)V

    return-void
.end method
