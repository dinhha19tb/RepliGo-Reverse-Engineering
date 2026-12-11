.class Lcom/cerience/reader/pdf/EOFObj;
.super Ljava/lang/Object;
.source "EOFObj.java"


# static fields
.field static final eof:Lcom/cerience/reader/pdf/EOFObj;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 23
    new-instance v0, Lcom/cerience/reader/pdf/EOFObj;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/EOFObj;-><init>()V

    sput-object v0, Lcom/cerience/reader/pdf/EOFObj;->eof:Lcom/cerience/reader/pdf/EOFObj;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 29
    const-string v0, "<eof>"

    return-object v0
.end method
