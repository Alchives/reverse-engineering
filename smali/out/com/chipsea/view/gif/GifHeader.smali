.class public Lcom/chipsea/view/gif/GifHeader;
.super Ljava/lang/Object;
.source "GifHeader.java"


# instance fields
.field bgColor:I

.field bgIndex:I

.field currentFrame:Lcom/chipsea/view/gif/GifFrame;

.field frameCount:I

.field frames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/view/gif/GifFrame;",
            ">;"
        }
    .end annotation
.end field

.field gct:[I

.field gctFlag:Z

.field gctSize:I

.field height:I

.field loopCount:I

.field pixelAspect:I

.field status:I

.field width:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/chipsea/view/gif/GifHeader;->gct:[I

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/chipsea/view/gif/GifHeader;->status:I

    .line 33
    iput v0, p0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/gif/GifHeader;->frames:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getHeight()I
    .registers 2

    .line 58
    iget v0, p0, Lcom/chipsea/view/gif/GifHeader;->height:I

    return v0
.end method

.method public getNumFrames()I
    .registers 2

    .line 66
    iget v0, p0, Lcom/chipsea/view/gif/GifHeader;->frameCount:I

    return v0
.end method

.method public getStatus()I
    .registers 2

    .line 73
    iget v0, p0, Lcom/chipsea/view/gif/GifHeader;->status:I

    return v0
.end method

.method public getWidth()I
    .registers 2

    .line 62
    iget v0, p0, Lcom/chipsea/view/gif/GifHeader;->width:I

    return v0
.end method
