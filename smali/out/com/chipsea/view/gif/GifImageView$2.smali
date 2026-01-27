.class Lcom/chipsea/view/gif/GifImageView$2;
.super Ljava/lang/Object;
.source "GifImageView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/gif/GifImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/gif/GifImageView;


# direct methods
.method constructor <init>(Lcom/chipsea/view/gif/GifImageView;)V
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/chipsea/view/gif/GifImageView$2;->this$0:Lcom/chipsea/view/gif/GifImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 36
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView$2;->this$0:Lcom/chipsea/view/gif/GifImageView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chipsea/view/gif/GifImageView;->access$002(Lcom/chipsea/view/gif/GifImageView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 37
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView$2;->this$0:Lcom/chipsea/view/gif/GifImageView;

    invoke-static {v0, v1}, Lcom/chipsea/view/gif/GifImageView;->access$102(Lcom/chipsea/view/gif/GifImageView;Lcom/chipsea/view/gif/GifDecoder;)Lcom/chipsea/view/gif/GifDecoder;

    .line 38
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView$2;->this$0:Lcom/chipsea/view/gif/GifImageView;

    invoke-static {v0, v1}, Lcom/chipsea/view/gif/GifImageView;->access$202(Lcom/chipsea/view/gif/GifImageView;Ljava/lang/Thread;)Ljava/lang/Thread;

    .line 39
    iget-object v0, p0, Lcom/chipsea/view/gif/GifImageView$2;->this$0:Lcom/chipsea/view/gif/GifImageView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chipsea/view/gif/GifImageView;->access$302(Lcom/chipsea/view/gif/GifImageView;Z)Z

    return-void
.end method
