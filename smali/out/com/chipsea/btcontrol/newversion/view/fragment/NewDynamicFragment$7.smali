.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;
.super Ljava/lang/Object;
.source "NewDynamicFragment.java"

# interfaces
.implements Lcom/chipsea/code/listener/OnGridItemClicklisenter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V
    .registers 2

    .line 359
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Lcom/chipsea/mode/RoleInfo;I)V
    .registers 6

    .line 363
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1100(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Z

    move-result p2

    if-eqz p2, :cond_1e

    .line 364
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1200(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)F

    move-result v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1300(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1400(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)B

    move-result v2

    invoke-static {p2, v0, v1, v2, p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1500(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;FLjava/lang/String;BLcom/chipsea/mode/RoleInfo;)V

    goto :goto_43

    .line 366
    :cond_1e
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$102(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleInfo;

    .line 367
    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-virtual {p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 368
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$000(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->clearData()V

    .line 369
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$100(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/mode/RoleInfo;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$200(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Lcom/chipsea/mode/RoleInfo;Z)V

    .line 372
    :goto_43
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1600(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$7;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$100(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/mode/RoleInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->getHeightDistribution(J)V

    return-void
.end method
