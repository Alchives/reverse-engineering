.class public Lcom/chipsea/view/gif/GifImageView;
.super Landroid/widget/ImageView;
.source "GifImageView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GifDecoderView"


# instance fields
.field private animating:Z

.field private animationThread:Ljava/lang/Thread;

.field private final cleanupRunnable:Ljava/lang/Runnable;

.field private frameCallback:Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;

.field private framesDisplayDuration:J

.field private gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

.field private final handler:Landroid/os/Handler;

.field private repeatCount:I

.field private shouldClear:Z

.field private tmpBitmap:Landroid/graphics/Bitmap;

.field private final updateResults:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 48
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->handler:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 20
    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->frameCallback:Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;

    const-wide/16 v0, -0x1

    .line 21
    iput-wide v0, p0, Lcom/chipsea/view/gif/GifImageView;->framesDisplayDuration:J

    const/4 p1, -0x1

    .line 22
    iput p1, p0, Lcom/chipsea/view/gif/GifImageView;->repeatCount:I

    .line 24
    new-instance p1, Lcom/chipsea/view/gif/GifImageView$1;

    invoke-direct {p1, p0}, Lcom/chipsea/view/gif/GifImageView$1;-><init>(Lcom/chipsea/view/gif/GifImageView;)V

    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->updateResults:Ljava/lang/Runnable;

    .line 33
    new-instance p1, Lcom/chipsea/view/gif/GifImageView$2;

    invoke-direct {p1, p0}, Lcom/chipsea/view/gif/GifImageView$2;-><init>(Lcom/chipsea/view/gif/GifImageView;)V

    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->cleanupRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 44
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 16
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->handler:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 20
    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->frameCallback:Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;

    const-wide/16 p1, -0x1

    .line 21
    iput-wide p1, p0, Lcom/chipsea/view/gif/GifImageView;->framesDisplayDuration:J

    const/4 p1, -0x1

    .line 22
    iput p1, p0, Lcom/chipsea/view/gif/GifImageView;->repeatCount:I

    .line 24
    new-instance p1, Lcom/chipsea/view/gif/GifImageView$1;

    invoke-direct {p1, p0}, Lcom/chipsea/view/gif/GifImageView$1;-><init>(Lcom/chipsea/view/gif/GifImageView;)V

    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->updateResults:Ljava/lang/Runnable;

    .line 33
    new-instance p1, Lcom/chipsea/view/gif/GifImageView$2;

    invoke-direct {p1, p0}, Lcom/chipsea/view/gif/GifImageView$2;-><init>(Lcom/chipsea/view/gif/GifImageView;)V

    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->cleanupRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/view/gif/GifImageView;)Landroid/graphics/Bitmap;
    .registers 1

    .line 11
    iget-object p0, p0, Lcom/chipsea/view/gif/GifImageView;->tmpBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$002(Lcom/chipsea/view/gif/GifImageView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 11
    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->tmpBitmap:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$102(Lcom/chipsea/view/gif/GifImageView;Lcom/chipsea/view/gif/GifDecoder;)Lcom/chipsea/view/gif/GifDecoder;
    .registers 2

    .line 11
    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    return-object p1
.end method

.method static synthetic access$202(Lcom/chipsea/view/gif/GifImageView;Ljava/lang/Thread;)Ljava/lang/Thread;
    .registers 2

    .line 11
    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->animationThread:Ljava/lang/Thread;

    return-object p1
.end method

.method static synthetic access$302(Lcom/chipsea/view/gif/GifImageView;Z)Z
    .registers 2

    .line 11
    iput-boolean p1, p0, Lcom/chipsea/view/gif/GifImageView;->shouldClear:Z

    return p1
.end method

.method private canStart()Z
    .registers 2

    .line 118
    iget-boolean v0, p0, Lcom/chipsea/view/gif/GifImageView;->animating:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->animationThread:Ljava/lang/Thread;

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method


# virtual methods
.method public clear()V
    .registers 3

    const/4 v0, 0x0

    .line 110
    iput-boolean v0, p0, Lcom/chipsea/view/gif/GifImageView;->animating:Z

    const/4 v1, 0x1

    .line 111
    iput-boolean v1, p0, Lcom/chipsea/view/gif/GifImageView;->shouldClear:Z

    .line 112
    iput v0, p0, Lcom/chipsea/view/gif/GifImageView;->repeatCount:I

    .line 113
    invoke-virtual {p0}, Lcom/chipsea/view/gif/GifImageView;->stopAnimation()V

    .line 114
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chipsea/view/gif/GifImageView;->cleanupRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getFramesDisplayDuration()J
    .registers 3

    .line 69
    iget-wide v0, p0, Lcom/chipsea/view/gif/GifImageView;->framesDisplayDuration:J

    return-wide v0
.end method

.method public getGifHeight()I
    .registers 2

    .line 126
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    invoke-virtual {v0}, Lcom/chipsea/view/gif/GifDecoder;->getHeight()I

    move-result v0

    return v0
.end method

.method public getGifWidth()I
    .registers 2

    .line 122
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    invoke-virtual {v0}, Lcom/chipsea/view/gif/GifDecoder;->getWidth()I

    move-result v0

    return v0
.end method

.method public getOnFrameAvailable()Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;
    .registers 2

    .line 193
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->frameCallback:Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;

    return-object v0
.end method

.method public isAnimating()Z
    .registers 2

    .line 97
    iget-boolean v0, p0, Lcom/chipsea/view/gif/GifImageView;->animating:Z

    return v0
.end method

.method public run()V
    .registers 10

    const-string v0, "GifDecoderView"

    .line 135
    iget-boolean v1, p0, Lcom/chipsea/view/gif/GifImageView;->shouldClear:Z

    if-eqz v1, :cond_e

    .line 136
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chipsea/view/gif/GifImageView;->cleanupRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 140
    :cond_e
    iget-object v1, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    invoke-virtual {v1}, Lcom/chipsea/view/gif/GifDecoder;->getFrameCount()I

    move-result v1

    .line 142
    :cond_14
    iget v2, p0, Lcom/chipsea/view/gif/GifImageView;->repeatCount:I

    if-nez v2, :cond_1b

    .line 143
    invoke-virtual {p0}, Lcom/chipsea/view/gif/GifImageView;->stopAnimation()V

    :cond_1b
    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v1, :cond_85

    .line 146
    iget-boolean v3, p0, Lcom/chipsea/view/gif/GifImageView;->animating:Z

    if-nez v3, :cond_23

    goto :goto_85

    :cond_23
    const-wide/16 v3, 0x0

    .line 152
    :try_start_25
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 153
    iget-object v7, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    invoke-virtual {v7}, Lcom/chipsea/view/gif/GifDecoder;->getNextFrame()Landroid/graphics/Bitmap;

    move-result-object v7

    iput-object v7, p0, Lcom/chipsea/view/gif/GifImageView;->tmpBitmap:Landroid/graphics/Bitmap;

    .line 154
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    const-wide/32 v5, 0xf4240

    div-long/2addr v7, v5
    :try_end_3a
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_25 .. :try_end_3a} :catch_5d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_25 .. :try_end_3a} :catch_57

    .line 155
    :try_start_3a
    iget-object v5, p0, Lcom/chipsea/view/gif/GifImageView;->frameCallback:Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;

    if-eqz v5, :cond_46

    .line 156
    iget-object v6, p0, Lcom/chipsea/view/gif/GifImageView;->tmpBitmap:Landroid/graphics/Bitmap;

    invoke-interface {v5, v6}, Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;->onFrameAvailable(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, p0, Lcom/chipsea/view/gif/GifImageView;->tmpBitmap:Landroid/graphics/Bitmap;

    .line 159
    :cond_46
    iget-boolean v5, p0, Lcom/chipsea/view/gif/GifImageView;->animating:Z

    if-nez v5, :cond_4b

    goto :goto_85

    .line 162
    :cond_4b
    iget-object v5, p0, Lcom/chipsea/view/gif/GifImageView;->handler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/chipsea/view/gif/GifImageView;->updateResults:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_52
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_3a .. :try_end_52} :catch_55
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3a .. :try_end_52} :catch_53

    goto :goto_62

    :catch_53
    move-exception v5

    goto :goto_59

    :catch_55
    move-exception v5

    goto :goto_5f

    :catch_57
    move-exception v5

    move-wide v7, v3

    .line 166
    :goto_59
    invoke-static {v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_62

    :catch_5d
    move-exception v5

    move-wide v7, v3

    .line 164
    :goto_5f
    invoke-static {v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 168
    :goto_62
    iget-boolean v5, p0, Lcom/chipsea/view/gif/GifImageView;->animating:Z

    if-nez v5, :cond_67

    goto :goto_85

    .line 171
    :cond_67
    iget-object v5, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    invoke-virtual {v5}, Lcom/chipsea/view/gif/GifDecoder;->advance()V

    .line 173
    :try_start_6c
    iget-object v5, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    invoke-virtual {v5}, Lcom/chipsea/view/gif/GifDecoder;->getNextDelay()I

    move-result v5

    int-to-long v5, v5

    sub-long/2addr v5, v7

    long-to-int v6, v5

    if-lez v6, :cond_82

    .line 179
    iget-wide v7, p0, Lcom/chipsea/view/gif/GifImageView;->framesDisplayDuration:J

    cmp-long v5, v7, v3

    if-lez v5, :cond_7e

    goto :goto_7f

    :cond_7e
    int-to-long v7, v6

    :goto_7f
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_82} :catch_82

    :catch_82
    :cond_82
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 186
    :cond_85
    :goto_85
    iget v2, p0, Lcom/chipsea/view/gif/GifImageView;->repeatCount:I

    const/4 v3, -0x1

    if-le v2, v3, :cond_8e

    add-int/lit8 v2, v2, -0x1

    .line 187
    iput v2, p0, Lcom/chipsea/view/gif/GifImageView;->repeatCount:I

    .line 189
    :cond_8e
    iget-boolean v2, p0, Lcom/chipsea/view/gif/GifImageView;->animating:Z

    if-nez v2, :cond_14

    return-void
.end method

.method public setBytes([B)V
    .registers 4

    .line 52
    new-instance v0, Lcom/chipsea/view/gif/GifDecoder;

    invoke-direct {v0}, Lcom/chipsea/view/gif/GifDecoder;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    .line 54
    :try_start_7
    invoke-virtual {v0, p1}, Lcom/chipsea/view/gif/GifDecoder;->read([B)I

    .line 55
    iget-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    invoke-virtual {p1}, Lcom/chipsea/view/gif/GifDecoder;->advance()V
    :try_end_f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_f} :catch_20

    .line 62
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifImageView;->canStart()Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 63
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->animationThread:Ljava/lang/Thread;

    .line 64
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_1f
    return-void

    :catch_20
    move-exception p1

    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->gifDecoder:Lcom/chipsea/view/gif/GifDecoder;

    .line 58
    invoke-virtual {p1}, Ljava/lang/OutOfMemoryError;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GifDecoderView"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public setFramesDisplayDuration(J)V
    .registers 3

    .line 80
    iput-wide p1, p0, Lcom/chipsea/view/gif/GifImageView;->framesDisplayDuration:J

    return-void
.end method

.method public setOnFrameAvailable(Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;)V
    .registers 2

    .line 197
    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView;->frameCallback:Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;

    return-void
.end method

.method public setRepeatCount(I)V
    .registers 2

    .line 130
    iput p1, p0, Lcom/chipsea/view/gif/GifImageView;->repeatCount:I

    return-void
.end method

.method public startAnimation()V
    .registers 2

    const/4 v0, 0x1

    .line 85
    iput-boolean v0, p0, Lcom/chipsea/view/gif/GifImageView;->animating:Z

    .line 86
    invoke-direct {p0}, Lcom/chipsea/view/gif/GifImageView;->canStart()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 87
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->animationThread:Ljava/lang/Thread;

    .line 88
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 91
    :cond_13
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->tmpBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1a

    .line 92
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1a
    return-void
.end method

.method public stopAnimation()V
    .registers 2

    const/4 v0, 0x0

    .line 101
    iput-boolean v0, p0, Lcom/chipsea/view/gif/GifImageView;->animating:Z

    .line 102
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->animationThread:Ljava/lang/Thread;

    if-eqz v0, :cond_d

    .line 103
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    const/4 v0, 0x0

    .line 104
    iput-object v0, p0, Lcom/chipsea/view/gif/GifImageView;->animationThread:Ljava/lang/Thread;

    .line 106
    :cond_d
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method
