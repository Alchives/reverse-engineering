.class public Lcom/chipsea/code/business/DelayTimer;
.super Ljava/lang/Object;
.source "DelayTimer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;
    }
.end annotation


# static fields
.field public static final EVENT_CLICK_CALID:I = 0x100


# instance fields
.field private handler:Landroid/os/Handler;

.field private mTimer:Ljava/util/Timer;

.field private mTimerTask:Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .registers 3

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/chipsea/code/business/DelayTimer;->handler:Landroid/os/Handler;

    .line 18
    new-instance p1, Ljava/util/Timer;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/Timer;-><init>(Z)V

    iput-object p1, p0, Lcom/chipsea/code/business/DelayTimer;->mTimer:Ljava/util/Timer;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/code/business/DelayTimer;)Landroid/os/Handler;
    .registers 1

    .line 9
    iget-object p0, p0, Lcom/chipsea/code/business/DelayTimer;->handler:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public cancel()V
    .registers 2

    .line 30
    iget-object v0, p0, Lcom/chipsea/code/business/DelayTimer;->mTimerTask:Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;

    if-eqz v0, :cond_7

    .line 31
    invoke-virtual {v0}, Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;->cancel()Z

    :cond_7
    return-void
.end method

.method public check(J)V
    .registers 5

    .line 22
    iget-object v0, p0, Lcom/chipsea/code/business/DelayTimer;->mTimer:Ljava/util/Timer;

    if-eqz v0, :cond_13

    .line 23
    invoke-virtual {p0}, Lcom/chipsea/code/business/DelayTimer;->cancel()V

    .line 24
    new-instance v0, Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;

    invoke-direct {v0, p0}, Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;-><init>(Lcom/chipsea/code/business/DelayTimer;)V

    iput-object v0, p0, Lcom/chipsea/code/business/DelayTimer;->mTimerTask:Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;

    .line 25
    iget-object v1, p0, Lcom/chipsea/code/business/DelayTimer;->mTimer:Ljava/util/Timer;

    invoke-virtual {v1, v0, p1, p2}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    :cond_13
    return-void
.end method
