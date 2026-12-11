.class Lcom/cerience/reader/pdf/ErrorObj;
.super Ljava/lang/Object;
.source "ErrorObj.java"


# static fields
.field static final error:Lcom/cerience/reader/pdf/ErrorObj;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 23
    new-instance v0, Lcom/cerience/reader/pdf/ErrorObj;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/ErrorObj;-><init>()V

    sput-object v0, Lcom/cerience/reader/pdf/ErrorObj;->error:Lcom/cerience/reader/pdf/ErrorObj;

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
    const-string v0, "<error>"

    return-object v0
.end method
