.class Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;
.super Ljava/lang/Object;
.source "AnnotObjWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/AnnotObjWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DataWriter"
.end annotation


# instance fields
.field private baos:Ljava/io/ByteArrayOutputStream;

.field private dos:Ljava/io/DataOutputStream;

.field private length:I

.field final synthetic this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/AnnotObjWriter;)V
    .locals 2

    .prologue
    .line 1024
    iput-object p1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->this$0:Lcom/cerience/reader/pdf/AnnotObjWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1025
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->baos:Ljava/io/ByteArrayOutputStream;

    .line 1026
    new-instance v0, Ljava/io/DataOutputStream;

    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->baos:Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->dos:Ljava/io/DataOutputStream;

    .line 1027
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    .line 1028
    return-void
.end method


# virtual methods
.method commit(Ljava/io/FileOutputStream;)V
    .locals 1
    .param p1, "fos"    # Ljava/io/FileOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1061
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    .line 1062
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    .line 1063
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->baos:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 1064
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->baos:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 1065
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->baos:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 1066
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 1069
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V

    .line 1070
    return-void
.end method

.method getLength()I
    .locals 1

    .prologue
    .line 1031
    iget v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    return v0
.end method

.method writeBytes([B)V
    .locals 2
    .param p1, "b"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1049
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->write([B)V

    .line 1050
    iget v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    array-length v1, p1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    .line 1051
    return-void
.end method

.method writeChar(I)V
    .locals 1
    .param p1, "c"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1036
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1037
    iget v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    .line 1038
    return-void
.end method

.method writeInt(I)V
    .locals 3
    .param p1, "num"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1042
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1043
    .local v0, "s":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1044
    iget v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    .line 1045
    return-void
.end method

.method writeString(Ljava/lang/String;)V
    .locals 2
    .param p1, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1055
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1056
    iget v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/AnnotObjWriter$DataWriter;->length:I

    .line 1057
    return-void
.end method
