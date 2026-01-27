.class public Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;
.super Lcom/chipsea/btcontrol/helper/HeadParm;
.source "NewDynamicFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DynamicStateSet"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;


# direct methods
.method public constructor <init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V
    .registers 2

    .line 596
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Lcom/chipsea/btcontrol/helper/HeadParm;-><init>()V

    return-void
.end method


# virtual methods
.method public onBLEStateClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onHeadImgeClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onHistotyClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onMatchClick(Landroid/view/View;)V
    .registers 5

    .line 624
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    iget-object v1, v1, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->instance:Landroid/app/Activity;

    const-class v2, Lcom/chipsea/btcontrol/activity/report/WeightMatchingActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v1, 0x3ea

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public onMenuClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onRoleAdd(Landroid/view/View;)V
    .registers 5

    .line 618
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$DynamicStateSet;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-virtual {v1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/chipsea/btcontrol/newversion/view/activity/RepetActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onShare(Landroid/view/View;)V
    .registers 2

    return-void
.end method
