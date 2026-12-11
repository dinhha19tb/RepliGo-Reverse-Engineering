.class Lcom/cerience/reader/app/FormTool$ChoiceHandler$1;
.super Ljava/lang/Object;
.source "FormTool.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FormTool$ChoiceHandler;->showPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

.field private final synthetic val$checkedItems:[Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FormTool$ChoiceHandler;[Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$1;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iput-object p2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$1;->val$checkedItems:[Z

    .line 576
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I
    .param p3, "isChecked"    # Z

    .prologue
    .line 578
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$1;->val$checkedItems:[Z

    aput-boolean p3, v0, p2

    .line 579
    return-void
.end method
