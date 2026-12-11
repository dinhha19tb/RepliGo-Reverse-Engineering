.class Lcom/cerience/reader/app/ViewPopup$6;
.super Ljava/lang/Object;
.source "ViewPopup.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

.field private final synthetic val$autoCheckBox:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ViewPopup;Landroid/widget/CheckBox;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ViewPopup$6;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iput-object p2, p0, Lcom/cerience/reader/app/ViewPopup$6;->val$autoCheckBox:Landroid/widget/CheckBox;

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .prologue
    .line 113
    add-int/lit8 v0, p2, 0x19

    .line 114
    .local v0, "brightnessValue":I
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup$6;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/ViewPopup;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/cerience/reader/app/Utils;->setBrightness(Landroid/app/Activity;I)V

    .line 115
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 119
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup$6;->val$autoCheckBox:Landroid/widget/CheckBox;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 120
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup$6;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/ViewPopup;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getBrightness(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 121
    .local v0, "brightnessValue":I
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup$6;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/ViewPopup;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/cerience/reader/app/Prefs;->setBrightness(Landroid/content/Context;I)V

    .line 122
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup$6;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/ViewPopup;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/cerience/reader/app/Utils;->setBrightness(Landroid/app/Activity;I)V

    .line 123
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 127
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    add-int/lit8 v0, v1, 0x19

    .line 128
    .local v0, "brightnessValue":I
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup$6;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/ViewPopup;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/cerience/reader/app/Prefs;->setBrightness(Landroid/content/Context;I)V

    .line 129
    return-void
.end method
