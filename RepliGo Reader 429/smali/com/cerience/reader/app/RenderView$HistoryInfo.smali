.class Lcom/cerience/reader/app/RenderView$HistoryInfo;
.super Ljava/lang/Object;
.source "RenderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/RenderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HistoryInfo"
.end annotation


# instance fields
.field public activeLink:I

.field public pageNum:I

.field public readMode:Z

.field public scroll:Lcom/cerience/reader/render/XYPoint;

.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field public viewLevel:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;IZILcom/cerience/reader/render/XYPoint;I)V
    .locals 1
    .param p2, "pageNum"    # I
    .param p3, "readMode"    # Z
    .param p4, "viewLevel"    # I
    .param p5, "scroll"    # Lcom/cerience/reader/render/XYPoint;
    .param p6, "activeLink"    # I

    .prologue
    .line 5142
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5137
    new-instance v0, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v0}, Lcom/cerience/reader/render/XYPoint;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 5143
    iput p2, p0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->pageNum:I

    .line 5144
    iput-boolean p3, p0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->readMode:Z

    .line 5145
    iput p4, p0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->viewLevel:I

    .line 5146
    iput-object p5, p0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 5147
    iput p6, p0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->activeLink:I

    .line 5148
    return-void
.end method
