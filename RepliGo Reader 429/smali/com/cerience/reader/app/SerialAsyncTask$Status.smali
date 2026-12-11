.class public final enum Lcom/cerience/reader/app/SerialAsyncTask$Status;
.super Ljava/lang/Enum;
.source "SerialAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/SerialAsyncTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/cerience/reader/app/SerialAsyncTask$Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/cerience/reader/app/SerialAsyncTask$Status;

.field public static final enum FINISHED:Lcom/cerience/reader/app/SerialAsyncTask$Status;

.field public static final enum PENDING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

.field public static final enum RUNNING:Lcom/cerience/reader/app/SerialAsyncTask$Status;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 171
    new-instance v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;

    const-string v1, "PENDING"

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/app/SerialAsyncTask$Status;-><init>(Ljava/lang/String;I)V

    .line 174
    sput-object v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;->PENDING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    .line 175
    new-instance v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;

    const-string v1, "RUNNING"

    invoke-direct {v0, v1, v3}, Lcom/cerience/reader/app/SerialAsyncTask$Status;-><init>(Ljava/lang/String;I)V

    .line 178
    sput-object v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;->RUNNING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    .line 179
    new-instance v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;

    const-string v1, "FINISHED"

    invoke-direct {v0, v1, v4}, Lcom/cerience/reader/app/SerialAsyncTask$Status;-><init>(Ljava/lang/String;I)V

    .line 182
    sput-object v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;->FINISHED:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    .line 170
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/cerience/reader/app/SerialAsyncTask$Status;

    sget-object v1, Lcom/cerience/reader/app/SerialAsyncTask$Status;->PENDING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    aput-object v1, v0, v2

    sget-object v1, Lcom/cerience/reader/app/SerialAsyncTask$Status;->RUNNING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    aput-object v1, v0, v3

    sget-object v1, Lcom/cerience/reader/app/SerialAsyncTask$Status;->FINISHED:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    aput-object v1, v0, v4

    sput-object v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;->ENUM$VALUES:[Lcom/cerience/reader/app/SerialAsyncTask$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 170
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/cerience/reader/app/SerialAsyncTask$Status;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;

    return-object v0
.end method

.method public static values()[Lcom/cerience/reader/app/SerialAsyncTask$Status;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;->ENUM$VALUES:[Lcom/cerience/reader/app/SerialAsyncTask$Status;

    array-length v1, v0

    new-array v2, v1, [Lcom/cerience/reader/app/SerialAsyncTask$Status;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
