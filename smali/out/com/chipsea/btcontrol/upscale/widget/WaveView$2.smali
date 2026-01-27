.class Lcom/chipsea/btcontrol/upscale/widget/WaveView$2;
.super Ljava/lang/Object;
.source "WaveView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/widget/WaveView;->newWaveAnimator()Landroid/animation/ValueAnimator;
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

    .line 127
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/WaveView$2;->this$0:Lcom/chipsea/btcontrol/upscale/widget/WaveView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 2

    return-void
.end method
