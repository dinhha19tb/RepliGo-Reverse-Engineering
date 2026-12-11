.class public interface abstract Lcom/cerience/reader/render/PDFObserver;
.super Ljava/lang/Object;
.source "PDFObserver.java"


# static fields
.field public static final DOC_ERROR:I = 0x1

.field public static final DOC_LOADED:I = 0x3

.field public static final DOC_LOADING:I = 0x2

.field public static final DOC_PASSWORD:I = 0x4

.field public static final PAGE_BITMAP_UPDATED:I = 0xd

.field public static final PAGE_BLOCKED:I = 0xa

.field public static final PAGE_ERROR:I = 0x5

.field public static final PAGE_FINISHED:I = 0xf

.field public static final PAGE_LINKIFIED:I = 0x11

.field public static final PAGE_LINKRECTED:I = 0x12

.field public static final PAGE_LOADED:I = 0x7

.field public static final PAGE_LOADING:I = 0x6

.field public static final PAGE_OPTIMIZED:I = 0x9

.field public static final PAGE_OPTIMIZING:I = 0x8

.field public static final PAGE_PREVIEWED:I = 0x10

.field public static final PAGE_RENDERED:I = 0xc

.field public static final PAGE_RENDERING:I = 0xb

.field public static final PAGE_THUMBNAILED:I = 0x13

.field public static final PAGE_TOO_COMPLEX:I = 0xe


# virtual methods
.method public abstract pdfCancelled()Z
.end method

.method public abstract pdfUpdate(II)V
.end method
