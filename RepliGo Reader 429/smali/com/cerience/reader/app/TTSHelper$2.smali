.class Lcom/cerience/reader/app/TTSHelper$2;
.super Ljava/lang/Object;
.source "TTSHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/TTSHelper;->next()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/TTSHelper;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TTSHelper;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    const/4 v4, -0x1

    .line 216
    iget-object v8, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    monitor-enter v8

    .line 217
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$0(Lcom/cerience/reader/app/TTSHelper;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 218
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$1(Lcom/cerience/reader/app/TTSHelper;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 220
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/TTSHelper;->access$3(Lcom/cerience/reader/app/TTSHelper;Ljava/lang/String;)V

    .line 221
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$1(Lcom/cerience/reader/app/TTSHelper;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 222
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 223
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 224
    .local v6, "params":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "utteranceId"

    const-string v1, "UID"

    invoke-virtual {v6, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$4(Lcom/cerience/reader/app/TTSHelper;)Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$1(Lcom/cerience/reader/app/TTSHelper;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v6}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/String;ILjava/util/HashMap;)I

    .line 226
    monitor-exit v8

    .line 273
    .end local v6    # "params":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_0
    return-void

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TTSHelper;->cancel()Z

    .line 231
    monitor-exit v8

    goto :goto_0

    .line 216
    :catchall_0
    move-exception v0

    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 234
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v0

    if-nez v0, :cond_5

    .line 236
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v2}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->getPageText(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/TTSHelper;->access$6(Lcom/cerience/reader/app/TTSHelper;Ljava/lang/String;)V

    .line 237
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    new-instance v1, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;

    iget-object v2, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    iget-object v3, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v3}, Lcom/cerience/reader/app/TTSHelper;->access$7(Lcom/cerience/reader/app/TTSHelper;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;-><init>(Lcom/cerience/reader/app/TTSHelper;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/cerience/reader/app/TTSHelper;->access$8(Lcom/cerience/reader/app/TTSHelper;Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;)V

    .line 238
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    new-instance v1, Lcom/cerience/reader/blocker/ObjRange;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/blocker/ObjRange;-><init>(II)V

    invoke-static {v0, v1}, Lcom/cerience/reader/app/TTSHelper;->access$9(Lcom/cerience/reader/app/TTSHelper;Lcom/cerience/reader/blocker/ObjRange;)V

    .line 239
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 243
    :goto_1
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v0

    iget v0, v0, Lcom/cerience/reader/blocker/ObjRange;->start:I

    if-eq v0, v4, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/blocker/ObjRange;->start:I

    invoke-static {v0, v1}, Lcom/cerience/reader/app/TTSHelper;->access$10(Lcom/cerience/reader/app/TTSHelper;I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 253
    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$11(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->next()I

    move-result v1

    iput v1, v0, Lcom/cerience/reader/blocker/ObjRange;->end:I

    if-eq v1, v4, :cond_6

    .line 255
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$7(Lcom/cerience/reader/app/TTSHelper;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/blocker/ObjRange;->start:I

    iget-object v2, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v2}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/blocker/ObjRange;->end:I

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 256
    .local v7, "text":Ljava/lang/String;
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v0

    iget v1, v0, Lcom/cerience/reader/blocker/ObjRange;->end:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/cerience/reader/blocker/ObjRange;->end:I

    .line 257
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/RenderView;->gotoLocation(IILjava/lang/Object;IZ)V

    .line 258
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 259
    .restart local v6    # "params":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "utteranceId"

    const-string v1, "UID"

    invoke-virtual {v6, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$4(Lcom/cerience/reader/app/TTSHelper;)Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v7, v1, v6}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/String;ILjava/util/HashMap;)I

    .line 216
    .end local v6    # "params":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v7    # "text":Ljava/lang/String;
    :cond_3
    :goto_3
    monitor-exit v8

    goto/16 :goto_0

    .line 244
    :cond_4
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$11(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;->next()I

    move-result v1

    iput v1, v0, Lcom/cerience/reader/blocker/ObjRange;->start:I

    goto/16 :goto_1

    .line 249
    :cond_5
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/blocker/ObjRange;->end:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/cerience/reader/blocker/ObjRange;->start:I

    goto/16 :goto_2

    .line 262
    :cond_6
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/TTSHelper;->access$9(Lcom/cerience/reader/app/TTSHelper;Lcom/cerience/reader/blocker/ObjRange;)V

    .line 263
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v0

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v1

    if-ge v0, v1, :cond_7

    .line 265
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v0}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-static {v1}, Lcom/cerience/reader/app/TTSHelper;->access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    goto :goto_3

    .line 268
    :cond_7
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper$2;->this$0:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TTSHelper;->cancel()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3
.end method
