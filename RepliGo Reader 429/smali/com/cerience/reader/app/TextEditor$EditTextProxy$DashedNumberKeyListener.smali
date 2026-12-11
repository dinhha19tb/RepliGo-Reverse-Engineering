.class Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;
.super Landroid/text/method/DigitsKeyListener;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/TextEditor$EditTextProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DashedNumberKeyListener"
.end annotation


# instance fields
.field private editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

.field private maxDashes:I

.field private maxNumbers:I

.field final synthetic this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/app/TextEditor$EditTextProxy;II)V
    .locals 0
    .param p2, "editText"    # Lcom/cerience/reader/app/TextEditor$EditTextProxy;
    .param p3, "maxNumbers"    # I
    .param p4, "maxDashes"    # I

    .prologue
    .line 795
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;->this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    .line 796
    invoke-direct {p0}, Landroid/text/method/DigitsKeyListener;-><init>()V

    .line 797
    iput-object p2, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    .line 798
    iput p3, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;->maxNumbers:I

    .line 799
    iput p4, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;->maxDashes:I

    .line 800
    return-void
.end method


# virtual methods
.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 9
    .param p1, "source"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "dest"    # Landroid/text/Spanned;
    .param p5, "dstart"    # I
    .param p6, "dend"    # I

    .prologue
    const/4 v6, 0x0

    const/16 v8, 0x2d

    .line 805
    iget-object v7, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-virtual {v7}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->allowLengthOverride()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 842
    :cond_0
    :goto_0
    return-object v6

    .line 808
    :cond_1
    const/4 v1, 0x0

    .line 809
    .local v1, "dashes":I
    const/4 v5, 0x0

    .line 810
    .local v5, "numbers":I
    const/4 v4, 0x0

    .line 811
    .local v4, "invalids":I
    move v3, p2

    .local v3, "i":I
    :goto_1
    if-lt v3, p3, :cond_2

    .line 820
    if-eqz v4, :cond_5

    .line 821
    const-string v6, ""

    goto :goto_0

    .line 812
    :cond_2
    invoke-interface {p1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 813
    .local v0, "ch":C
    if-ne v0, v8, :cond_3

    .line 814
    add-int/lit8 v1, v1, 0x1

    .line 811
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 815
    :cond_3
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 816
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 818
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 823
    .end local v0    # "ch":C
    :cond_5
    const/4 v3, 0x0

    :goto_3
    if-lt v3, p5, :cond_6

    .line 829
    invoke-interface {p4}, Landroid/text/Spanned;->length()I

    move-result v2

    .line 830
    .local v2, "destLen":I
    move v3, p6

    :goto_4
    if-lt v3, v2, :cond_8

    .line 836
    iget v7, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;->maxDashes:I

    if-le v1, v7, :cond_a

    .line 837
    const-string v6, ""

    goto :goto_0

    .line 824
    .end local v2    # "destLen":I
    :cond_6
    invoke-interface {p4, v3}, Landroid/text/Spanned;->charAt(I)C

    move-result v0

    .line 825
    .restart local v0    # "ch":C
    if-ne v0, v8, :cond_7

    .line 826
    add-int/lit8 v1, v1, 0x1

    .line 823
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 827
    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 831
    .end local v0    # "ch":C
    .restart local v2    # "destLen":I
    :cond_8
    invoke-interface {p4, v3}, Landroid/text/Spanned;->charAt(I)C

    move-result v0

    .line 832
    .restart local v0    # "ch":C
    if-ne v0, v8, :cond_9

    .line 833
    add-int/lit8 v1, v1, 0x1

    .line 830
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 834
    :cond_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 838
    .end local v0    # "ch":C
    :cond_a
    iget v7, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;->maxNumbers:I

    if-le v5, v7, :cond_0

    .line 839
    const-string v6, ""

    goto :goto_0
.end method
