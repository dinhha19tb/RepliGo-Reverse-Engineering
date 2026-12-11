.class public interface abstract Lcom/cerience/reader/app/OperationListener;
.super Ljava/lang/Object;
.source "OperationListener.java"


# virtual methods
.method public abstract onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V
.end method

.method public abstract onAuthenticationSucceeded(Lcom/cerience/reader/app/Account;)V
.end method

.method public abstract onFileRename(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V
.end method

.method public abstract onFileRenamed(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V
.end method

.method public abstract onFilesDeleted([Lcom/cerience/reader/app/FileItem;)V
.end method

.method public abstract onFilesDownloaded([Lcom/cerience/reader/app/FileItem;Z)V
.end method

.method public abstract onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V
.end method

.method public abstract onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V
.end method
