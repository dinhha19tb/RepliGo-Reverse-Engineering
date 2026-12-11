.class public Lcom/cerience/reader/app/NoteDialog;
.super Landroid/app/AlertDialog;
.source "NoteDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;
    }
.end annotation


# instance fields
.field private editText:Landroid/widget/EditText;

.field private initialNote:Ljava/lang/String;

.field private isNewNote:Z

.field private listener:Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Ljava/lang/String;ZLcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "initialNoteA"    # Ljava/lang/String;
    .param p3, "isNewNoteA"    # Z
    .param p4, "listenerA"    # Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;

    .prologue
    const/4 v7, -0x1

    const/16 v2, 0x8

    .line 28
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 30
    iput-object p2, p0, Lcom/cerience/reader/app/NoteDialog;->initialNote:Ljava/lang/String;

    .line 31
    iput-boolean p3, p0, Lcom/cerience/reader/app/NoteDialog;->isNewNote:Z

    .line 32
    iput-object p4, p0, Lcom/cerience/reader/app/NoteDialog;->listener:Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;

    .line 33
    const v0, 0x7f04006e

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/NoteDialog;->setTitle(I)V

    .line 35
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->editText:Landroid/widget/EditText;

    .line 36
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->editText:Landroid/widget/EditText;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    .line 37
    invoke-direct {v3, v7, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-direct {v1, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->initialNote:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 40
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->editText:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog;->initialNote:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 41
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog;->editText:Landroid/widget/EditText;

    move-object v0, p0

    move v3, v2

    move v4, v2

    move v5, v2

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/NoteDialog;->setView(Landroid/view/View;IIII)V

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    .line 44
    .local v6, "res":Landroid/content/res/Resources;
    const v0, 0x7f0400cf

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 45
    new-instance v1, Lcom/cerience/reader/app/NoteDialog$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/NoteDialog$1;-><init>(Lcom/cerience/reader/app/NoteDialog;)V

    .line 44
    invoke-virtual {p0, v7, v0, v1}, Lcom/cerience/reader/app/NoteDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 54
    const/4 v0, -0x2

    const v1, 0x7f0400b4

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 55
    new-instance v2, Lcom/cerience/reader/app/NoteDialog$2;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/NoteDialog$2;-><init>(Lcom/cerience/reader/app/NoteDialog;)V

    .line 54
    invoke-virtual {p0, v0, v1, v2}, Lcom/cerience/reader/app/NoteDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 60
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/NoteDialog;)Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->editText:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/NoteDialog;)Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->listener:Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/NoteDialog;)Z
    .locals 1

    .prologue
    .line 24
    iget-boolean v0, p0, Lcom/cerience/reader/app/NoteDialog;->isNewNote:Z

    return v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/NoteDialog;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->initialNote:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public getNote()Ljava/lang/String;
    .locals 1

    .prologue
    .line 78
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->editText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public show()V
    .locals 4

    .prologue
    .line 64
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    .line 66
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->editText:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog;->editText:Landroid/widget/EditText;

    new-instance v1, Lcom/cerience/reader/app/NoteDialog$3;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/NoteDialog$3;-><init>(Lcom/cerience/reader/app/NoteDialog;)V

    .line 73
    const-wide/16 v2, 0x64

    .line 67
    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 75
    :cond_0
    return-void
.end method
