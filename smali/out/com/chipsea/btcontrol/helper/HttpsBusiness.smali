.class public Lcom/chipsea/btcontrol/helper/HttpsBusiness;
.super Lcom/chipsea/code/business/ApiImpl;
.source "HttpsBusiness.java"


# instance fields
.field private context:Landroid/content/Context;

.field private mTokenDialog:Lcom/chipsea/view/dialog/TokenDialog;

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 39
    invoke-direct {p0, p1}, Lcom/chipsea/code/business/ApiImpl;-><init>(Landroid/content/Context;)V

    .line 40
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->context:Landroid/content/Context;

    const-string v0, "window"

    .line 41
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 42
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->width:I

    .line 43
    new-instance v0, Lcom/chipsea/view/dialog/TokenDialog;

    iget v1, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->width:I

    int-to-float v1, v1

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-direct {v0, p1, v1, v2}, Lcom/chipsea/view/dialog/TokenDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->mTokenDialog:Lcom/chipsea/view/dialog/TokenDialog;

    .line 45
    new-instance v1, Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;

    invoke-direct {v1, p0, p1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;-><init>(Lcom/chipsea/btcontrol/helper/HttpsBusiness;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/TokenDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/helper/HttpsBusiness;)Lcom/chipsea/view/dialog/TokenDialog;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->mTokenDialog:Lcom/chipsea/view/dialog/TokenDialog;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/helper/HttpsBusiness;)Landroid/content/Context;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->context:Landroid/content/Context;

    return-object p0
.end method

.method private show(I)V
    .registers 4

    .line 100
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/chipsea/btcontrol/helper/HttpsBusiness$2;

    invoke-direct {v1, p0, p1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness$2;-><init>(Lcom/chipsea/btcontrol/helper/HttpsBusiness;I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onShare(Landroid/app/Activity;Landroid/widget/ScrollView;)V
    .registers 3

    if-eqz p2, :cond_7

    .line 91
    invoke-static {p2}, Lcom/chipsea/code/util/ScreenUtils;->oneKeyShoot(Landroid/widget/ScrollView;)Ljava/lang/String;

    move-result-object p2

    goto :goto_b

    .line 93
    :cond_7
    invoke-static {p1}, Lcom/chipsea/code/util/ScreenUtils;->oneKeyShoot(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p2

    .line 95
    :goto_b
    invoke-static {p1, p2}, Lcom/chipsea/code/util/NewShareUtil;->toShare(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method protected onTokenOver()V
    .registers 5

    .line 63
    invoke-super {p0}, Lcom/chipsea/code/business/ApiImpl;->onTokenOver()V

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->mTokenDialog:Lcom/chipsea/view/dialog/TokenDialog;

    if-nez v0, :cond_1a

    .line 65
    new-instance v0, Lcom/chipsea/view/dialog/TokenDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->context:Landroid/content/Context;

    iget v2, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->width:I

    int-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v3, -0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/dialog/TokenDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->mTokenDialog:Lcom/chipsea/view/dialog/TokenDialog;

    .line 68
    :cond_1a
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->context:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_2d

    .line 69
    check-cast v0, Landroid/app/Activity;

    .line 70
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2d

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->mTokenDialog:Lcom/chipsea/view/dialog/TokenDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/TokenDialog;->showDialog()V

    :cond_2d
    return-void
.end method

.method public showTokenDialog()V
    .registers 2

    .line 77
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->mTokenDialog:Lcom/chipsea/view/dialog/TokenDialog;

    if-eqz v0, :cond_7

    .line 78
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/TokenDialog;->showDialog()V

    :cond_7
    return-void
.end method
