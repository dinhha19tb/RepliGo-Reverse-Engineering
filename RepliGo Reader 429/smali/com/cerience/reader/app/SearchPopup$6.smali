.class Lcom/cerience/reader/app/SearchPopup$6;
.super Ljava/lang/Object;
.source "SearchPopup.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SearchPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SearchPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SearchPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$6;->this$0:Lcom/cerience/reader/app/SearchPopup;

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .prologue
    .line 139
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .prologue
    .line 142
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 2
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .prologue
    .line 145
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$6;->this$0:Lcom/cerience/reader/app/SearchPopup;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/SearchPopup;->access$5(Lcom/cerience/reader/app/SearchPopup;Z)V

    .line 146
    return-void
.end method
