.class Lcom/cerience/reader/app/NoteDialog$2;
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
    iput-object p1, p0, Lcom/cerience/reader/app/NoteDialog$2;->this$0:Lcom/cerience/reader/app/NoteDialog;

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 57
    iget-object v0, p0, Lcom/cerience/reader/app/NoteDialog$2;->this$0:Lcom/cerience/reader/app/NoteDialog;

    invoke-virtual {v0}, Lcom/cerience/reader/app/NoteDialog;->cancel()V

    .line 58
    return-void
.end method
