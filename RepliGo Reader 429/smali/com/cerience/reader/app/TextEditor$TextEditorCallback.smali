.class interface abstract Lcom/cerience/reader/app/TextEditor$TextEditorCallback;
.super Ljava/lang/Object;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/TextEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "TextEditorCallback"
.end annotation


# virtual methods
.method public abstract getCharObjPos(II)I
.end method

.method public abstract getCharRect(I)Lcom/cerience/reader/render/XYRect;
.end method

.method public abstract getFontHeight()I
.end method

.method public abstract handleEditorEvent(I)Z
.end method

.method public abstract handleKeyPress(ILandroid/view/KeyEvent;)Z
.end method

.method public abstract hasNextTab()Z
.end method

.method public abstract textChanged(Ljava/lang/CharSequence;II)Z
.end method
