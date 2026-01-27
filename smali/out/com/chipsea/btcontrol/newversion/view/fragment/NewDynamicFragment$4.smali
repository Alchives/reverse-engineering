.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;
.super Landroid/content/BroadcastReceiver;
.source "NewDynamicFragment.java"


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

    .line 250
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 253
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ACTION_DELETE"

    .line 254
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b3

    const-string v0, "ACTION_ADD"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto/16 :goto_b3

    :cond_16
    const-string v0, "ACTION_DATA_FINSH"

    .line 259
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c6

    .line 260
    invoke-static {}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$500()Ljava/lang/String;

    move-result-object p1

    const-string v0, "++++\u6570\u636e\u66f4\u65b0+++"

    invoke-static {p1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "CURE_INFO"

    .line 261
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    const-string v0, "CURE_DATA"

    .line 262
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lcom/chipsea/mode/RoleDataInfo;

    .line 263
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$000(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->clearData()V

    .line 265
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$200(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Lcom/chipsea/mode/RoleInfo;Z)V

    .line 266
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getTimestamp(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$602(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;J)J

    .line 267
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$600(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$700(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c6

    .line 268
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    if-ne p1, v0, :cond_c6

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    .line 269
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p1

    if-eqz p1, :cond_c6

    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$800(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/code/business/NewGoogleFit;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/business/NewGoogleFit;->isGoogleFitEnable()Z

    move-result p1

    if-eqz p1, :cond_c6

    .line 270
    invoke-static {}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$500()Ljava/lang/String;

    move-result-object p1

    const-string v0, "++BluetoothUpScaleActivity\u4e0a\u4f20\u5230\u670d\u52a1\u5668+"

    invoke-static {p1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$800(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/code/business/NewGoogleFit;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/business/NewGoogleFit;->buildFitnessBody(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 272
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$600(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$702(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;J)J

    goto :goto_c6

    .line 257
    :cond_b3
    :goto_b3
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$000(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->clearData()V

    .line 258
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$4;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$100(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/mode/RoleInfo;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$200(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Lcom/chipsea/mode/RoleInfo;Z)V

    :cond_c6
    :goto_c6
    return-void
.end method
