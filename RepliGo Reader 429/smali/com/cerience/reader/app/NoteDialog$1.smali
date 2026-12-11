.class Lcom/cerience/reader/app/NoteDialog$1;
.super Ljava/lang/Object;
.source "NoteDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/NoteDialog;-><init>(Landroid/content/Context;Ljava/lang/String;ZLcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/NoteDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/NoteDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/NoteDialog$1;->this$0:Lcom/cerience/reader/app/NoteDialog;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 47
    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog$1;->this$0:Lcom/cerience/reader/app/NoteDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/NoteDialog;->access$0(Lcom/cerience/reader/app/NoteDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    .local v0, "currentNote":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog$1;->this$0:Lcom/cerience/reader/app/NoteDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/NoteDialog;->access$1(Lcom/cerience/reader/app/NoteDialog;)Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog$1;->this$0:Lcom/cerience/reader/app/NoteDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/NoteDialog;->access$2(Lcom/cerience/reader/app/NoteDialog;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog$1;->this$0:Lcom/cerience/reader/app/NoteDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/NoteDialog;->access$3(Lcom/cerience/reader/app/NoteDialog;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 49
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog$1;->this$0:Lcom/cerience/reader/app/NoteDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/NoteDialog;->access$1(Lcom/cerience/reader/app/NoteDialog;)Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;->onNoteChange(Ljava/lang/String;)V

    .line 51
    :cond_1
    return-void
.end method
