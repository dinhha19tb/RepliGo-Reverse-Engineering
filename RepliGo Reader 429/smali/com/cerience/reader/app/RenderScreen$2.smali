.class Lcom/cerience/reader/app/RenderScreen$2;
.super Ljava/lang/Object;
.source "RenderScreen.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderScreen;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderScreen;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderScreen;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderScreen$2;->this$0:Lcom/cerience/reader/app/RenderScreen;

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2
    .param p1, "arg0"    # Ljava/lang/Thread;
    .param p2, "arg1"    # Ljava/lang/Throwable;

    .prologue
    .line 429
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "terminating!"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 430
    invoke-virtual {p2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 431
    return-void
.end method
