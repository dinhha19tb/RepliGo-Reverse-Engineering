.class Lcom/cerience/reader/app/ViewPopup$5;
.super Ljava/lang/Object;
.source "ViewPopup.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ViewPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ViewPopup;

.field private final synthetic val$brightnessSeekBar:Landroid/widget/SeekBar;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ViewPopup;Landroid/widget/SeekBar;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ViewPopup$5;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iput-object p2, p0, Lcom/cerience/reader/app/ViewPopup$5;->val$brightnessSeekBar:Landroid/widget/SeekBar;

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3
    .param p1, "buttonView"    # Landroid/widget/CompoundButton;
    .param p2, "isChecked"    # Z

    .prologue
    .line 96
    iget-object v2, p0, Lcom/cerience/reader/app/ViewPopup$5;->val$brightnessSeekBar:Landroid/widget/SeekBar;

    if-eqz p2, :cond_1

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 97
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup$5;->val$brightnessSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    add-int/lit8 v0, v1, 0x19

    .line 98
    .local v0, "brightnessValue":I
    if-eqz p2, :cond_0

    neg-int v0, v0

    .line 99
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup$5;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/ViewPopup;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/cerience/reader/app/Prefs;->setBrightness(Landroid/content/Context;I)V

    .line 100
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup$5;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/ViewPopup;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/cerience/reader/app/Utils;->setBrightness(Landroid/app/Activity;I)V

    .line 101
    return-void

    .line 96
    .end local v0    # "brightnessValue":I
    :cond_1
    const/4 v1, 0x1

    goto :goto_0
.end method
