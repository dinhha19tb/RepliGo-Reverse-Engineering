.class Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;
.super Landroid/text/InputFilter$LengthFilter;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/TextEditor$EditTextProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyLengthFilter"
.end annotation


# instance fields
.field private editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

.field final synthetic this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/app/TextEditor$EditTextProxy;I)V
    .locals 0
    .param p2, "editText"    # Lcom/cerience/reader/app/TextEditor$EditTextProxy;
    .param p3, "maxLength"    # I

    .prologue
    .line 777
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;->this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    .line 778
    invoke-direct {p0, p3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    .line 779
    iput-object p2, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    .line 780
    return-void
.end method


# virtual methods
.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 1
    .param p1, "source"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "dest"    # Landroid/text/Spanned;
    .param p5, "dstart"    # I
    .param p6, "dend"    # I

    .prologue
    .line 783
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->allowLengthOverride()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 784
    const/4 v0, 0x0

    .line 785
    :goto_0
    return-object v0

    :cond_0
    invoke-super/range {p0 .. p6}, Landroid/text/InputFilter$LengthFilter;->filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_0
.end method
