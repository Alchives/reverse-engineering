.class public abstract Lcom/chipsea/btcontrol/helper/HeadParm;
.super Ljava/lang/Object;
.source "HeadParm.java"


# instance fields
.field currentImge:I

.field headViewSet:Lcom/chipsea/btcontrol/helper/HeadViewSet;

.field msg:Ljava/lang/String;

.field state:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCurrentImge()I
    .registers 2

    .line 39
    iget v0, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->currentImge:I

    return v0
.end method

.method public getHeadViewSet()Lcom/chipsea/btcontrol/helper/HeadViewSet;
    .registers 2

    .line 47
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->headViewSet:Lcom/chipsea/btcontrol/helper/HeadViewSet;

    return-object v0
.end method

.method public getMsg()Ljava/lang/String;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->msg:Ljava/lang/String;

    return-object v0
.end method

.method public getState()I
    .registers 2

    .line 23
    iget v0, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->state:I

    return v0
.end method

.method public abstract onBLEStateClick(Landroid/view/View;)V
.end method

.method public abstract onHeadImgeClick(Landroid/view/View;)V
.end method

.method public abstract onHistotyClick(Landroid/view/View;)V
.end method

.method public abstract onMatchClick(Landroid/view/View;)V
.end method

.method public abstract onMenuClick(Landroid/view/View;)V
.end method

.method public abstract onRoleAdd(Landroid/view/View;)V
.end method

.method public abstract onShare(Landroid/view/View;)V
.end method

.method public setBluetoothState(ILjava/lang/String;I)V
    .registers 5

    .line 16
    iput p1, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->state:I

    .line 17
    iput-object p2, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->msg:Ljava/lang/String;

    .line 18
    iput p3, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->currentImge:I

    .line 19
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->headViewSet:Lcom/chipsea/btcontrol/helper/HeadViewSet;

    if-eqz v0, :cond_d

    invoke-virtual {v0, p1, p2, p3}, Lcom/chipsea/btcontrol/helper/HeadViewSet;->setBLEState(ILjava/lang/String;I)V

    :cond_d
    return-void
.end method

.method public setCurrentImge(I)V
    .registers 2

    .line 43
    iput p1, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->currentImge:I

    return-void
.end method

.method public setHeadViewSet(Lcom/chipsea/btcontrol/helper/HeadViewSet;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->headViewSet:Lcom/chipsea/btcontrol/helper/HeadViewSet;

    return-void
.end method

.method public setMsg(Ljava/lang/String;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->msg:Ljava/lang/String;

    return-void
.end method

.method public setState(I)V
    .registers 2

    .line 27
    iput p1, p0, Lcom/chipsea/btcontrol/helper/HeadParm;->state:I

    return-void
.end method
