.class final Lcom/microsoft/live/LiveConnectClient$ParamNames;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ParamNames"
.end annotation


# static fields
.field public static final ACCESS_TOKEN:Ljava/lang/String; = "session.getAccessToken()"

.field public static final BODY:Ljava/lang/String; = "body"

.field public static final DESTINATION:Ljava/lang/String; = "destination"

.field public static final FILE:Ljava/lang/String; = "file"

.field public static final FILENAME:Ljava/lang/String; = "filename"

.field public static final OVERWRITE:Ljava/lang/String; = "overwrite"

.field public static final PATH:Ljava/lang/String; = "path"

.field public static final SESSION:Ljava/lang/String; = "session"


# direct methods
.method private constructor <init>()V
    .locals 2

    .prologue
    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Non-instantiable class"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method
