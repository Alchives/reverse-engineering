.class Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;
.super Ljava/util/TimerTask;
.source "DelayTimer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/code/business/DelayTimer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CheckTimerTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/business/DelayTimer;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/DelayTimer;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;->this$0:Lcom/chipsea/code/business/DelayTimer;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 38
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/16 v1, 0x100

    .line 39
    iput v1, v0, Landroid/os/Message;->what:I

    .line 40
    iget-object v1, p0, Lcom/chipsea/code/business/DelayTimer$CheckTimerTask;->this$0:Lcom/chipsea/code/business/DelayTimer;

    invoke-static {v1}, Lcom/chipsea/code/business/DelayTimer;->access$000(Lcom/chipsea/code/business/DelayTimer;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
