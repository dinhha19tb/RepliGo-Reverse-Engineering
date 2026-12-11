.class public Lcom/cerience/reader/app/ColorPickerDialog;
.super Landroid/app/AlertDialog;
.source "ColorPickerDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;,
        Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;,
        Lcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;
    }
.end annotation


# static fields
.field private static colors:[I


# instance fields
.field private colorSize:I

.field private initialColor:I

.field private listener:Lcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;

.field private selectedColor:I

.field private tableLayout:Landroid/widget/TableLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 32
    const/16 v0, 0x28

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cerience/reader/app/ColorPickerDialog;->colors:[I

    .line 38
    return-void

    .line 32
    :array_0
    .array-data 4
        -0x1000000
        -0x55c000
        -0xbfc000
        -0xffc000
        -0xffbfab
        -0xffff80
        -0xbfbf56
        -0xbfbfc0
        -0x800000    # Float.NEGATIVE_INFINITY
        -0xab00
        -0x7f8000
        -0xff5600
        -0xff7f80
        -0xffff01
        -0xaaaa56
        -0x7f7f80
        -0x10000
        -0x5600
        -0x554100
        -0xbf55ab
        -0xbf4041
        -0xbfaa01
        -0x7fff80
        -0x555556
        -0xff01
        -0x4100
        -0x100
        -0xff0100
        -0xff0001
        -0xff4001
        -0x55bfab
        -0x404041
        -0x5541
        -0x4056
        -0x56
        -0x400041
        -0x400001
        -0x554001
        -0x405501
        -0x1
    .end array-data
.end method

.method protected constructor <init>(Landroid/content/Context;Ljava/lang/String;IZLcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "initialColorA"    # I
    .param p4, "allowNoColor"    # Z
    .param p5, "listenerA"    # Lcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;

    .prologue
    .line 47
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 49
    move/from16 v0, p3

    iput v0, p0, Lcom/cerience/reader/app/ColorPickerDialog;->selectedColor:I

    move/from16 v0, p3

    iput v0, p0, Lcom/cerience/reader/app/ColorPickerDialog;->initialColor:I

    .line 50
    move-object/from16 v0, p5

    iput-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog;->listener:Lcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;

    .line 52
    new-instance v4, Landroid/util/DisplayMetrics;

    invoke-direct {v4}, Landroid/util/DisplayMetrics;-><init>()V

    .local v4, "metrics":Landroid/util/DisplayMetrics;
    move-object v8, p1

    .line 53
    check-cast v8, Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v8

    invoke-interface {v8}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v8

    invoke-virtual {v8, v4}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 54
    iget v8, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v9, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    div-int/lit8 v8, v8, 0xa

    iput v8, p0, Lcom/cerience/reader/app/ColorPickerDialog;->colorSize:I

    .line 56
    invoke-virtual {p0, p2}, Lcom/cerience/reader/app/ColorPickerDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 58
    new-instance v8, Landroid/widget/TableLayout;

    invoke-direct {v8, p1}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, p0, Lcom/cerience/reader/app/ColorPickerDialog;->tableLayout:Landroid/widget/TableLayout;

    .line 59
    iget-object v8, p0, Lcom/cerience/reader/app/ColorPickerDialog;->tableLayout:Landroid/widget/TableLayout;

    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/TableLayout;->setGravity(I)V

    .line 60
    iget-object v8, p0, Lcom/cerience/reader/app/ColorPickerDialog;->tableLayout:Landroid/widget/TableLayout;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual {v8, v9, v10, v11, v12}, Landroid/widget/TableLayout;->setPadding(IIII)V

    .line 62
    const/4 v2, 0x0

    .line 63
    .local v2, "i":I
    const/4 v5, 0x1

    .local v5, "row":I
    :goto_0
    const/4 v8, 0x5

    if-le v5, v8, :cond_1

    .line 75
    if-eqz p4, :cond_0

    .line 76
    new-instance v7, Landroid/widget/TableRow;

    invoke-direct {v7, p1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 77
    .local v7, "tableRow":Landroid/widget/TableRow;
    new-instance v8, Landroid/view/ViewGroup$LayoutParams;

    const/4 v9, -0x2

    .line 78
    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 77
    invoke-virtual {v7, v8}, Landroid/widget/TableRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/TableRow;->setPadding(IIII)V

    .line 80
    new-instance v8, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;

    invoke-direct {v8, p0, p1}, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;-><init>(Lcom/cerience/reader/app/ColorPickerDialog;Landroid/content/Context;)V

    invoke-virtual {v7, v8}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 81
    iget-object v8, p0, Lcom/cerience/reader/app/ColorPickerDialog;->tableLayout:Landroid/widget/TableLayout;

    invoke-virtual {v8, v7}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 84
    .end local v7    # "tableRow":Landroid/widget/TableRow;
    :cond_0
    new-instance v6, Landroid/widget/ScrollView;

    invoke-direct {v6, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 85
    .local v6, "sv":Landroid/widget/ScrollView;
    iget-object v8, p0, Lcom/cerience/reader/app/ColorPickerDialog;->tableLayout:Landroid/widget/TableLayout;

    invoke-virtual {v6, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 86
    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/ColorPickerDialog;->setView(Landroid/view/View;)V

    .line 88
    const/4 v8, 0x1

    invoke-virtual {p0, v8}, Lcom/cerience/reader/app/ColorPickerDialog;->setCanceledOnTouchOutside(Z)V

    .line 89
    return-void

    .line 64
    .end local v6    # "sv":Landroid/widget/ScrollView;
    :cond_1
    new-instance v7, Landroid/widget/TableRow;

    invoke-direct {v7, p1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 65
    .restart local v7    # "tableRow":Landroid/widget/TableRow;
    new-instance v7, Landroid/widget/TableRow;

    .end local v7    # "tableRow":Landroid/widget/TableRow;
    invoke-direct {v7, p1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 66
    .restart local v7    # "tableRow":Landroid/widget/TableRow;
    new-instance v8, Landroid/view/ViewGroup$LayoutParams;

    const/4 v9, -0x2

    .line 67
    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 66
    invoke-virtual {v7, v8}, Landroid/widget/TableRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/TableRow;->setPadding(IIII)V

    .line 69
    const/4 v1, 0x1

    .local v1, "col":I
    move v3, v2

    .end local v2    # "i":I
    .local v3, "i":I
    :goto_1
    const/16 v8, 0x8

    if-le v1, v8, :cond_2

    .line 72
    iget-object v8, p0, Lcom/cerience/reader/app/ColorPickerDialog;->tableLayout:Landroid/widget/TableLayout;

    invoke-virtual {v8, v7}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 63
    add-int/lit8 v5, v5, 0x1

    move v2, v3

    .end local v3    # "i":I
    .restart local v2    # "i":I
    goto :goto_0

    .line 70
    .end local v2    # "i":I
    .restart local v3    # "i":I
    :cond_2
    new-instance v8, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;

    sget-object v9, Lcom/cerience/reader/app/ColorPickerDialog;->colors:[I

    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget v9, v9, v3

    invoke-direct {v8, p0, p1, v9}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;-><init>(Lcom/cerience/reader/app/ColorPickerDialog;Landroid/content/Context;I)V

    invoke-virtual {v7, v8}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 69
    add-int/lit8 v1, v1, 0x1

    move v3, v2

    .end local v2    # "i":I
    .restart local v3    # "i":I
    goto :goto_1
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/ColorPickerDialog;)I
    .locals 1

    .prologue
    .line 42
    iget v0, p0, Lcom/cerience/reader/app/ColorPickerDialog;->selectedColor:I

    return v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/ColorPickerDialog;)I
    .locals 1

    .prologue
    .line 40
    iget v0, p0, Lcom/cerience/reader/app/ColorPickerDialog;->colorSize:I

    return v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/ColorPickerDialog;I)V
    .locals 0

    .prologue
    .line 42
    iput p1, p0, Lcom/cerience/reader/app/ColorPickerDialog;->selectedColor:I

    return-void
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/ColorPickerDialog;)Landroid/widget/TableLayout;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog;->tableLayout:Landroid/widget/TableLayout;

    return-object v0
.end method


# virtual methods
.method onColorSelected()V
    .locals 2

    .prologue
    .line 92
    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog;->listener:Lcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/ColorPickerDialog;->selectedColor:I

    iget v1, p0, Lcom/cerience/reader/app/ColorPickerDialog;->initialColor:I

    if-eq v0, v1, :cond_0

    .line 93
    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog;->listener:Lcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;

    iget v1, p0, Lcom/cerience/reader/app/ColorPickerDialog;->selectedColor:I

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;->onColorChange(I)V

    .line 95
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog;->dismiss()V

    .line 96
    return-void
.end method
