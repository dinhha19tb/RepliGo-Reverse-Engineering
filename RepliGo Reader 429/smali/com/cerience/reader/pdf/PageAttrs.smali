.class Lcom/cerience/reader/pdf/PageAttrs;
.super Ljava/lang/Object;
.source "PageAttrs.java"


# instance fields
.field private artBox:Lcom/cerience/reader/pdf/PDFRectangle;

.field private bleedBox:Lcom/cerience/reader/pdf/PDFRectangle;

.field private boxColorInfo:Lcom/cerience/reader/pdf/PDFDict;

.field private cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

.field private group:Lcom/cerience/reader/pdf/PDFDict;

.field private haveCropBox:Z

.field public inheritedResources:Z

.field private lastModified:Ljava/lang/String;

.field private mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

.field private metadata:Lcom/cerience/reader/pdf/PDFStream;

.field public parentRef:Lcom/cerience/reader/pdf/PDFRef;

.field private pieceInfo:Lcom/cerience/reader/pdf/PDFDict;

.field public resourceRef:Lcom/cerience/reader/pdf/PDFRef;

.field private resources:Lcom/cerience/reader/pdf/PDFDict;

.field private rotate:I

.field private separationInfo:Lcom/cerience/reader/pdf/PDFDict;

.field public structParents:I

.field public tabs:Ljava/lang/String;

.field private trimBox:Lcom/cerience/reader/pdf/PDFRectangle;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PageAttrs;Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 7
    .param p1, "attrs"    # Lcom/cerience/reader/pdf/PageAttrs;
    .param p2, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    if-eqz p1, :cond_11

    .line 67
    iget-object v2, p1, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 68
    iget-object v2, p1, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 69
    iget-boolean v2, p1, Lcom/cerience/reader/pdf/PageAttrs;->haveCropBox:Z

    iput-boolean v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->haveCropBox:Z

    .line 70
    iget v2, p1, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    iput v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    .line 71
    iget-object v2, p1, Lcom/cerience/reader/pdf/PageAttrs;->resources:Lcom/cerience/reader/pdf/PDFDict;

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->resources:Lcom/cerience/reader/pdf/PDFDict;

    .line 72
    const/4 v2, -0x1

    iput v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->structParents:I

    .line 73
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/PageAttrs;->inheritedResources:Z

    .line 85
    :goto_0
    const-string v2, "/MediaBox"

    invoke-virtual {p0, p2, v2}, Lcom/cerience/reader/pdf/PageAttrs;->readBox(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v1

    .local v1, "tmpBox":Lcom/cerience/reader/pdf/PDFRectangle;
    if-eqz v1, :cond_0

    .line 86
    iput-object v1, p0, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 90
    :cond_0
    const-string v2, "/CropBox"

    invoke-virtual {p0, p2, v2}, Lcom/cerience/reader/pdf/PageAttrs;->readBox(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 91
    iput-object v1, p0, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 92
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/PageAttrs;->haveCropBox:Z

    .line 94
    :cond_1
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->haveCropBox:Z

    if-nez v2, :cond_2

    .line 95
    iget-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 99
    :cond_2
    const-string v2, "/BleedBox"

    invoke-virtual {p0, p2, v2}, Lcom/cerience/reader/pdf/PageAttrs;->readBox(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->bleedBox:Lcom/cerience/reader/pdf/PDFRectangle;

    if-nez v2, :cond_3

    .line 100
    iget-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->bleedBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 102
    :cond_3
    const-string v2, "/TrimBox"

    invoke-virtual {p0, p2, v2}, Lcom/cerience/reader/pdf/PageAttrs;->readBox(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->trimBox:Lcom/cerience/reader/pdf/PDFRectangle;

    if-nez v2, :cond_4

    .line 103
    iget-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->trimBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 105
    :cond_4
    const-string v2, "/ArtBox"

    invoke-virtual {p0, p2, v2}, Lcom/cerience/reader/pdf/PageAttrs;->readBox(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->artBox:Lcom/cerience/reader/pdf/PDFRectangle;

    if-nez v2, :cond_5

    .line 106
    iget-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->artBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 110
    :cond_5
    iget-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFRectangle;->clipTo(Lcom/cerience/reader/pdf/PDFRectangle;)V

    .line 111
    iget-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->bleedBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFRectangle;->clipTo(Lcom/cerience/reader/pdf/PDFRectangle;)V

    .line 112
    iget-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->trimBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFRectangle;->clipTo(Lcom/cerience/reader/pdf/PDFRectangle;)V

    .line 113
    iget-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->artBox:Lcom/cerience/reader/pdf/PDFRectangle;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFRectangle;->clipTo(Lcom/cerience/reader/pdf/PDFRectangle;)V

    .line 116
    const-string v2, "/Rotate"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "obj":Ljava/lang/Object;
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_6

    .line 117
    check-cast v0, Ljava/lang/Integer;

    .end local v0    # "obj":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    .line 119
    :cond_6
    :goto_1
    iget v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    if-ltz v2, :cond_12

    .line 122
    :goto_2
    iget v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    const/16 v3, 0x168

    if-ge v2, v3, :cond_13

    .line 127
    const-string v2, "/LastModified"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_7

    .line 128
    check-cast v0, Ljava/lang/String;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->lastModified:Ljava/lang/String;

    .line 130
    :cond_7
    const-string v2, "/BoxColorInfo"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_8

    .line 131
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->boxColorInfo:Lcom/cerience/reader/pdf/PDFDict;

    .line 133
    :cond_8
    const-string v2, "/Group"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_9

    .line 134
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->group:Lcom/cerience/reader/pdf/PDFDict;

    .line 136
    :cond_9
    const-string v2, "/Metadata"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v2, :cond_a

    .line 137
    check-cast v0, Lcom/cerience/reader/pdf/PDFStream;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->metadata:Lcom/cerience/reader/pdf/PDFStream;

    .line 139
    :cond_a
    const-string v2, "/PieceInfo"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_b

    .line 140
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->pieceInfo:Lcom/cerience/reader/pdf/PDFDict;

    .line 142
    :cond_b
    const-string v2, "/SeparationInfo"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_c

    .line 143
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->separationInfo:Lcom/cerience/reader/pdf/PDFDict;

    .line 147
    :cond_c
    const-string v2, "/Resources"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_d

    .line 148
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->resources:Lcom/cerience/reader/pdf/PDFDict;

    .line 149
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/PageAttrs;->inheritedResources:Z

    .line 150
    const-string v2, "/Resources"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 151
    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_d

    move-object v2, v0

    .line 152
    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->resourceRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 155
    :cond_d
    const-string v2, "/Parent"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_e

    .line 156
    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->parentRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 158
    :cond_e
    const-string v2, "/StructParents"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_f

    .line 159
    check-cast v0, Ljava/lang/Integer;

    .end local v0    # "obj":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->structParents:I

    .line 161
    :cond_f
    const-string v2, "/Tabs"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_10

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 162
    check-cast v0, Ljava/lang/String;

    .end local v0    # "obj":Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->tabs:Ljava/lang/String;

    .line 164
    :cond_10
    return-void

    .line 77
    .end local v1    # "tmpBox":Lcom/cerience/reader/pdf/PDFRectangle;
    :cond_11
    new-instance v2, Lcom/cerience/reader/pdf/PDFRectangle;

    const v3, 0xef10

    const v4, 0x13560

    invoke-direct {v2, v5, v5, v3, v4}, Lcom/cerience/reader/pdf/PDFRectangle;-><init>(IIII)V

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 78
    new-instance v2, Lcom/cerience/reader/pdf/PDFRectangle;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/PDFRectangle;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    .line 79
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/PageAttrs;->haveCropBox:Z

    .line 80
    iput v5, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    .line 81
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->resources:Lcom/cerience/reader/pdf/PDFDict;

    goto/16 :goto_0

    .line 120
    .restart local v1    # "tmpBox":Lcom/cerience/reader/pdf/PDFRectangle;
    :cond_12
    iget v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    add-int/lit16 v2, v2, 0x168

    iput v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    goto/16 :goto_1

    .line 123
    :cond_13
    iget v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    add-int/lit16 v2, v2, -0x168

    iput v2, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    goto/16 :goto_2
.end method


# virtual methods
.method getArtBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 229
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->artBox:Lcom/cerience/reader/pdf/PDFRectangle;

    return-object v0
.end method

.method getBleedBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 221
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->bleedBox:Lcom/cerience/reader/pdf/PDFRectangle;

    return-object v0
.end method

.method getBoxColorInfo()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 241
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->boxColorInfo:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 213
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->cropBox:Lcom/cerience/reader/pdf/PDFRectangle;

    return-object v0
.end method

.method getGroup()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 245
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->group:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getLastModified()Ljava/lang/String;
    .locals 1

    .prologue
    .line 237
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->lastModified:Ljava/lang/String;

    return-object v0
.end method

.method getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 209
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->mediaBox:Lcom/cerience/reader/pdf/PDFRectangle;

    return-object v0
.end method

.method getMetadata()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 249
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->metadata:Lcom/cerience/reader/pdf/PDFStream;

    return-object v0
.end method

.method getPieceInfo()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 253
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->pieceInfo:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getResourceDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 264
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->resources:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getRotate()I
    .locals 1

    .prologue
    .line 233
    iget v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->rotate:I

    return v0
.end method

.method getSeparationInfo()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 257
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->separationInfo:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getTrimBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 225
    iget-object v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->trimBox:Lcom/cerience/reader/pdf/PDFRectangle;

    return-object v0
.end method

.method isCropped()Z
    .locals 1

    .prologue
    .line 217
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/PageAttrs;->haveCropBox:Z

    return v0
.end method

.method readBox(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 12
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    const/4 v7, 0x0

    .line 172
    invoke-virtual {p1, p2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "obj":Ljava/lang/Object;
    instance-of v8, v1, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v8, :cond_1

    .line 205
    :cond_0
    :goto_0
    return-object v7

    :cond_1
    move-object v0, v1

    .line 175
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 176
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v8

    const/4 v9, 0x4

    if-ne v8, v9, :cond_0

    .line 179
    const/4 v8, 0x0

    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v8, v1, Ljava/lang/Number;

    if-eqz v8, :cond_0

    .line 182
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    mul-double/2addr v8, v10

    double-to-int v3, v8

    .line 184
    .local v3, "x1":I
    const/4 v8, 0x1

    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj":Ljava/lang/Object;
    instance-of v8, v1, Ljava/lang/Number;

    if-eqz v8, :cond_0

    .line 187
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    mul-double/2addr v8, v10

    double-to-int v5, v8

    .line 189
    .local v5, "y1":I
    const/4 v8, 0x2

    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj":Ljava/lang/Object;
    instance-of v8, v1, Ljava/lang/Number;

    if-eqz v8, :cond_0

    .line 192
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    mul-double/2addr v8, v10

    double-to-int v4, v8

    .line 194
    .local v4, "x2":I
    const/4 v8, 0x3

    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj":Ljava/lang/Object;
    instance-of v8, v1, Ljava/lang/Number;

    if-eqz v8, :cond_0

    move-object v7, v1

    .line 197
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    mul-double/2addr v7, v10

    double-to-int v6, v7

    .line 199
    .local v6, "y2":I
    if-le v3, v4, :cond_2

    .line 200
    move v2, v3

    .local v2, "t":I
    move v3, v4

    move v4, v2

    .line 202
    .end local v2    # "t":I
    :cond_2
    if-le v5, v6, :cond_3

    .line 203
    move v2, v5

    .restart local v2    # "t":I
    move v5, v6

    move v6, v2

    .line 205
    .end local v2    # "t":I
    :cond_3
    new-instance v7, Lcom/cerience/reader/pdf/PDFRectangle;

    invoke-direct {v7, v3, v5, v4, v6}, Lcom/cerience/reader/pdf/PDFRectangle;-><init>(IIII)V

    goto :goto_0
.end method
