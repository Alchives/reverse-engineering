.class public Lcom/chipsea/code/business/VerifyCodeBusiness;
.super Ljava/lang/Object;
.source "VerifyCodeBusiness.java"


# static fields
.field private static final TIME_END:I = 0x1

.field private static final TIME_SEND:I

.field private static mTimer:Ljava/util/Timer;


# instance fields
.field private mContext:Landroid/app/Activity;

.field private mTextView:Landroid/widget/TextView;

.field timeHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 4

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lcom/chipsea/code/business/VerifyCodeBusiness$1;

    invoke-direct {v0, p0}, Lcom/chipsea/code/business/VerifyCodeBusiness$1;-><init>(Lcom/chipsea/code/business/VerifyCodeBusiness;)V

    iput-object v0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness;->timeHandler:Landroid/os/Handler;

    .line 24
    iput-object p1, p0, Lcom/chipsea/code/business/VerifyCodeBusiness;->mContext:Landroid/app/Activity;

    .line 25
    iput-object p2, p0, Lcom/chipsea/code/business/VerifyCodeBusiness;->mTextView:Landroid/widget/TextView;

    .line 26
    new-instance p1, Ljava/util/Timer;

    invoke-direct {p1}, Ljava/util/Timer;-><init>()V

    sput-object p1, Lcom/chipsea/code/business/VerifyCodeBusiness;->mTimer:Ljava/util/Timer;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/code/business/VerifyCodeBusiness;)Landroid/widget/TextView;
    .registers 1

    .line 15
    iget-object p0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness;->mTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/code/business/VerifyCodeBusiness;)Landroid/app/Activity;
    .registers 1

    .line 15
    iget-object p0, p0, Lcom/chipsea/code/business/VerifyCodeBusiness;->mContext:Landroid/app/Activity;

    return-object p0
.end method


# virtual methods
.method public cancelTask()V
    .registers 2

    .line 47
    sget-object v0, Lcom/chipsea/code/business/VerifyCodeBusiness;->mTimer:Ljava/util/Timer;

    if-eqz v0, :cond_7

    .line 48
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    :cond_7
    return-void
.end method

.method public startTimer()V
    .registers 5

    .line 56
    sget-object v0, Lcom/chipsea/code/business/VerifyCodeBusiness;->mTimer:Ljava/util/Timer;

    new-instance v1, Lcom/chipsea/code/business/VerifyCodeBusiness$2;

    invoke-direct {v1, p0}, Lcom/chipsea/code/business/VerifyCodeBusiness$2;-><init>(Lcom/chipsea/code/business/VerifyCodeBusiness;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method
