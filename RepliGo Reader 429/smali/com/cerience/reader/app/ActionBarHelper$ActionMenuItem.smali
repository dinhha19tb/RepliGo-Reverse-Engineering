.class public Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
.super Ljava/lang/Object;
.source "ActionBarHelper.java"

# interfaces
.implements Landroid/view/MenuItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ActionBarHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ActionMenuItem"
.end annotation


# instance fields
.field private actionEnum:I

.field private ctx:Landroid/content/Context;

.field private iconDrawable:Landroid/graphics/drawable/Drawable;

.field private iconResId:I

.field private itemId:I

.field private shownAsAction:Z

.field private title:Ljava/lang/CharSequence;

.field private titleResId:I


# direct methods
.method constructor <init>(Landroid/content/Context;IIII)V
    .locals 0
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "itemId"    # I
    .param p3, "iconResId"    # I
    .param p4, "titleResId"    # I
    .param p5, "actionEnum"    # I

    .prologue
    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->ctx:Landroid/content/Context;

    .line 273
    iput p2, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->itemId:I

    .line 274
    iput p3, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->iconResId:I

    .line 275
    iput p4, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->titleResId:I

    .line 276
    iput p5, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->actionEnum:I

    .line 277
    return-void
.end method


# virtual methods
.method public collapseActionView()Z
    .locals 1

    .prologue
    .line 282
    const/4 v0, 0x0

    return v0
.end method

.method public expandActionView()Z
    .locals 1

    .prologue
    .line 288
    const/4 v0, 0x0

    return v0
.end method

.method public getActionProvider()Landroid/view/ActionProvider;
    .locals 1

    .prologue
    .line 294
    const/4 v0, 0x0

    return-object v0
.end method

.method public getActionView()Landroid/view/View;
    .locals 1

    .prologue
    .line 300
    const/4 v0, 0x0

    return-object v0
.end method

.method public getAlphabeticShortcut()C
    .locals 1

    .prologue
    .line 306
    const/4 v0, 0x0

    return v0
.end method

.method public getGroupId()I
    .locals 1

    .prologue
    .line 312
    const/4 v0, 0x0

    return v0
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
    .locals 2

    .prologue
    .line 317
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->iconDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->iconResId:I

    if-eqz v0, :cond_0

    .line 318
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->iconResId:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->iconDrawable:Landroid/graphics/drawable/Drawable;

    .line 321
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->iconDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getIntent()Landroid/content/Intent;
    .locals 1

    .prologue
    .line 327
    const/4 v0, 0x0

    return-object v0
.end method

.method public getItemId()I
    .locals 1

    .prologue
    .line 332
    iget v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->itemId:I

    return v0
.end method

.method public getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;
    .locals 1

    .prologue
    .line 338
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNumericShortcut()C
    .locals 1

    .prologue
    .line 344
    const/4 v0, 0x0

    return v0
.end method

.method public getOrder()I
    .locals 1

    .prologue
    .line 350
    const/4 v0, 0x0

    return v0
.end method

.method public getShowAsAction()I
    .locals 1

    .prologue
    .line 360
    iget v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->actionEnum:I

    return v0
.end method

.method public getShownAsAction()Z
    .locals 1

    .prologue
    .line 364
    iget-boolean v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->shownAsAction:Z

    return v0
.end method

.method public getSubMenu()Landroid/view/SubMenu;
    .locals 1

    .prologue
    .line 356
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
    .locals 2

    .prologue
    .line 369
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->title:Ljava/lang/CharSequence;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->titleResId:I

    if-eqz v0, :cond_0

    .line 370
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->titleResId:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->title:Ljava/lang/CharSequence;

    .line 373
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->title:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getTitleCondensed()Ljava/lang/CharSequence;
    .locals 1

    .prologue
    .line 379
    const/4 v0, 0x0

    return-object v0
.end method

.method public hasSubMenu()Z
    .locals 1

    .prologue
    .line 385
    const/4 v0, 0x0

    return v0
.end method

.method public isActionViewExpanded()Z
    .locals 1

    .prologue
    .line 391
    const/4 v0, 0x0

    return v0
.end method

.method public isCheckable()Z
    .locals 1

    .prologue
    .line 397
    const/4 v0, 0x0

    return v0
.end method

.method public isChecked()Z
    .locals 1

    .prologue
    .line 403
    const/4 v0, 0x0

    return v0
.end method

.method public isEnabled()Z
    .locals 1

    .prologue
    .line 409
    const/4 v0, 0x0

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .prologue
    .line 415
    const/4 v0, 0x0

    return v0
.end method

.method public setActionProvider(Landroid/view/ActionProvider;)Landroid/view/MenuItem;
    .locals 1
    .param p1, "actionProvider"    # Landroid/view/ActionProvider;

    .prologue
    .line 421
    const/4 v0, 0x0

    return-object v0
.end method

.method public setActionView(I)Landroid/view/MenuItem;
    .locals 1
    .param p1, "resId"    # I

    .prologue
    .line 433
    const/4 v0, 0x0

    return-object v0
.end method

.method public setActionView(Landroid/view/View;)Landroid/view/MenuItem;
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 427
    const/4 v0, 0x0

    return-object v0
.end method

.method public setAlphabeticShortcut(C)Landroid/view/MenuItem;
    .locals 1
    .param p1, "alphaChar"    # C

    .prologue
    .line 439
    const/4 v0, 0x0

    return-object v0
.end method

.method public setCheckable(Z)Landroid/view/MenuItem;
    .locals 1
    .param p1, "checkable"    # Z

    .prologue
    .line 445
    const/4 v0, 0x0

    return-object v0
.end method

.method public setChecked(Z)Landroid/view/MenuItem;
    .locals 1
    .param p1, "checked"    # Z

    .prologue
    .line 451
    const/4 v0, 0x0

    return-object v0
.end method

.method public setEnabled(Z)Landroid/view/MenuItem;
    .locals 1
    .param p1, "enabled"    # Z

    .prologue
    .line 457
    const/4 v0, 0x0

    return-object v0
.end method

.method public setIcon(I)Landroid/view/MenuItem;
    .locals 1
    .param p1, "iconRes"    # I

    .prologue
    .line 469
    const/4 v0, 0x0

    return-object v0
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;
    .locals 1
    .param p1, "icon"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 463
    const/4 v0, 0x0

    return-object v0
.end method

.method public setIntent(Landroid/content/Intent;)Landroid/view/MenuItem;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 475
    const/4 v0, 0x0

    return-object v0
.end method

.method public setNumericShortcut(C)Landroid/view/MenuItem;
    .locals 1
    .param p1, "numericChar"    # C

    .prologue
    .line 481
    const/4 v0, 0x0

    return-object v0
.end method

.method public setOnActionExpandListener(Landroid/view/MenuItem$OnActionExpandListener;)Landroid/view/MenuItem;
    .locals 1
    .param p1, "listener"    # Landroid/view/MenuItem$OnActionExpandListener;

    .prologue
    .line 488
    const/4 v0, 0x0

    return-object v0
.end method

.method public setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;
    .locals 1
    .param p1, "menuItemClickListener"    # Landroid/view/MenuItem$OnMenuItemClickListener;

    .prologue
    .line 495
    const/4 v0, 0x0

    return-object v0
.end method

.method public setShortcut(CC)Landroid/view/MenuItem;
    .locals 1
    .param p1, "numericChar"    # C
    .param p2, "alphaChar"    # C

    .prologue
    .line 501
    const/4 v0, 0x0

    return-object v0
.end method

.method public setShowAsAction(I)V
    .locals 0
    .param p1, "actionEnum"    # I

    .prologue
    .line 508
    return-void
.end method

.method public setShowAsActionFlags(I)Landroid/view/MenuItem;
    .locals 1
    .param p1, "actionEnum"    # I

    .prologue
    .line 517
    const/4 v0, 0x0

    return-object v0
.end method

.method public setShownAsAction(Z)V
    .locals 0
    .param p1, "shown"    # Z

    .prologue
    .line 511
    iput-boolean p1, p0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->shownAsAction:Z

    .line 512
    return-void
.end method

.method public setTitle(I)Landroid/view/MenuItem;
    .locals 1
    .param p1, "title"    # I

    .prologue
    .line 529
    const/4 v0, 0x0

    return-object v0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;
    .locals 1
    .param p1, "title"    # Ljava/lang/CharSequence;

    .prologue
    .line 523
    const/4 v0, 0x0

    return-object v0
.end method

.method public setTitleCondensed(Ljava/lang/CharSequence;)Landroid/view/MenuItem;
    .locals 1
    .param p1, "title"    # Ljava/lang/CharSequence;

    .prologue
    .line 535
    const/4 v0, 0x0

    return-object v0
.end method

.method public setVisible(Z)Landroid/view/MenuItem;
    .locals 1
    .param p1, "visible"    # Z

    .prologue
    .line 541
    const/4 v0, 0x0

    return-object v0
.end method
