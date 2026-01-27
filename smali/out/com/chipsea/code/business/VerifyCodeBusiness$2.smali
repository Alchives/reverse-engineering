.class Lcom/chipsea/code/business/VerifyCodeBusiness$2;
.super Ljava/util/TimerTask;
.source "VerifyCodeBusiness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/VerifyCodeBusiness;->startTimer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field sum:I

.field final synthetic this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/VerifyCodeBusiness;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$2;->this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    const/16 p1, 0xb4

    .line 57
    iput p1, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$2;->sum:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 60
    :goto_0
    iget v0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$2;->sum:I

    const/4 v1, 0x1

    if-ltz v0, :cond_34

    iget-object v0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$2;->this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;

    invoke-static {v0}, Lcom/chipsea/code/business/VerifyCodeBusiness;->access$100(Lcom/chipsea/code/business/VerifyCodeBusiness;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_34

    const-wide/16 v2, 0x3e8

    .line 62
    :try_start_13
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 63
    iget v0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$2;->sum:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$2;->sum:I

    .line 64
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x0

    .line 65
    iput v1, v0, Landroid/os/Message;->what:I

    .line 66
    iget v1, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$2;->sum:I

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 67
    iget-object v1, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$2;->this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;

    iget-object v1, v1, Lcom/chipsea/code/business/VerifyCodeBusiness;->timeHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_2e
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_2e} :catch_2f

    goto :goto_0

    :catch_2f
    move-exception v0

    .line 69
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 72
    :cond_34
    iget-object v0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness$2;->this$0:Lcom/chipsea/code/business/VerifyCodeBusiness;

    iget-object v0, v0, Lcom/chipsea/code/business/VerifyCodeBusiness;->timeHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
