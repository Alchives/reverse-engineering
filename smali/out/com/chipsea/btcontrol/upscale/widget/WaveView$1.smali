.class Lcom/chipsea/btcontrol/upscale/widget/WaveView$1;
.super Ljava/lang/Object;
.source "WaveView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/upscale/widget/WaveView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/widget/WaveView;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)V
    .registers 2

    .line 67
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView$1;->this$0:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 70
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView$1;->this$0:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->access$000(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView$1;->this$0:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->access$100(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)Landroid/animation/ValueAnimator;

    .line 72
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView$1;->this$0:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->invalidate()V

    .line 73
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView$1;->this$0:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->access$200(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView$1;->this$0:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    invoke-static {v2}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->access$300(Lcom/chipsea/btcontrol/upscale/widget/WaveView;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/btcontrol/upscale/widget/WaveView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_21
    return-void
.end method
