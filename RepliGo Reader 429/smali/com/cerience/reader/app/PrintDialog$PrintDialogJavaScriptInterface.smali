.class final Lcom/cerience/reader/app/PrintDialog$PrintDialogJavaScriptInterface;
.super Ljava/lang/Object;
.source "PrintDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/PrintDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "PrintDialogJavaScriptInterface"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/PrintDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/PrintDialog;)V
    .locals 0

    .prologue
    .line 67
    iput-object p1, p0, Lcom/cerience/reader/app/PrintDialog$PrintDialogJavaScriptInterface;->this$0:Lcom/cerience/reader/app/PrintDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .locals 8

    .prologue
    .line 78
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/app/PrintDialog$PrintDialogJavaScriptInterface;->this$0:Lcom/cerience/reader/app/PrintDialog;

    invoke-virtual {v6}, Lcom/cerience/reader/app/PrintDialog;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 80
    .local v2, "contentResolver":Landroid/content/ContentResolver;
    iget-object v6, p0, Lcom/cerience/reader/app/PrintDialog$PrintDialogJavaScriptInterface;->this$0:Lcom/cerience/reader/app/PrintDialog;

    iget-object v6, v6, Lcom/cerience/reader/app/PrintDialog;->cloudPrintIntent:Landroid/content/Intent;

    invoke-virtual {v6}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4

    .line 81
    .local v4, "is":Ljava/io/InputStream;
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 83
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    const/16 v6, 0x1000

    new-array v1, v6, [B

    .line 84
    .local v1, "buffer":[B
    invoke-virtual {v4, v1}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .line 85
    .local v5, "n":I
    :goto_0
    if-gez v5, :cond_0

    .line 89
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 90
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 92
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v6

    .line 98
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "buffer":[B
    .end local v2    # "contentResolver":Landroid/content/ContentResolver;
    .end local v4    # "is":Ljava/io/InputStream;
    .end local v5    # "n":I
    :goto_1
    return-object v6

    .line 86
    .restart local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "buffer":[B
    .restart local v2    # "contentResolver":Landroid/content/ContentResolver;
    .restart local v4    # "is":Ljava/io/InputStream;
    .restart local v5    # "n":I
    :cond_0
    const/4 v6, 0x0

    invoke-virtual {v0, v1, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 87
    invoke-virtual {v4, v1}, Ljava/io/InputStream;->read([B)I
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v5

    goto :goto_0

    .line 93
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "buffer":[B
    .end local v2    # "contentResolver":Landroid/content/ContentResolver;
    .end local v4    # "is":Ljava/io/InputStream;
    .end local v5    # "n":I
    :catch_0
    move-exception v3

    .line 94
    .local v3, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {v3}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 98
    .end local v3    # "e":Ljava/io/FileNotFoundException;
    :goto_2
    const-string v6, ""

    goto :goto_1

    .line 95
    :catch_1
    move-exception v3

    .line 96
    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2
.end method

.method public getEncoding()Ljava/lang/String;
    .locals 1

    .prologue
    .line 102
    const-string v0, "base64"

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 2

    .prologue
    .line 73
    iget-object v0, p0, Lcom/cerience/reader/app/PrintDialog$PrintDialogJavaScriptInterface;->this$0:Lcom/cerience/reader/app/PrintDialog;

    iget-object v0, v0, Lcom/cerience/reader/app/PrintDialog;->cloudPrintIntent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 69
    iget-object v0, p0, Lcom/cerience/reader/app/PrintDialog$PrintDialogJavaScriptInterface;->this$0:Lcom/cerience/reader/app/PrintDialog;

    iget-object v0, v0, Lcom/cerience/reader/app/PrintDialog;->cloudPrintIntent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onPostMessage(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 106
    const-string v0, "cp-dialog-on-close"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/cerience/reader/app/PrintDialog$PrintDialogJavaScriptInterface;->this$0:Lcom/cerience/reader/app/PrintDialog;

    invoke-virtual {v0}, Lcom/cerience/reader/app/PrintDialog;->finish()V

    .line 109
    :cond_0
    return-void
.end method
