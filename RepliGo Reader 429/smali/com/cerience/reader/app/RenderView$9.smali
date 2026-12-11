.class Lcom/cerience/reader/app/RenderView$9;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->addAnnotation(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field private final synthetic val$newAnnot:Lcom/cerience/reader/cpdf/PdfAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$9;->this$0:Lcom/cerience/reader/app/RenderView;

    iput-object p2, p0, Lcom/cerience/reader/app/RenderView$9;->val$newAnnot:Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 3464
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNoteChange(Ljava/lang/String;)V
    .locals 1
    .param p1, "note"    # Ljava/lang/String;

    .prologue
    .line 3466
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$9;->val$newAnnot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->setContents(Ljava/lang/String;)V

    .line 3467
    return-void
.end method
