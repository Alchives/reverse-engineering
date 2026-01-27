.class Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;
.super Ljava/lang/Object;
.source "UpScaleFirstActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/OnGridItemClicklisenter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)V
    .registers 2

    .line 149
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Lcom/chipsea/mode/RoleInfo;I)V
    .registers 6

    .line 152
    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {p2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$100(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)F

    move-result v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$200(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {v2}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$300(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)B

    move-result v2

    invoke-virtual {p2, v0, v1, v2, p1}, Lcom/chipsea/code/engine/DataEngine;->onAddWeight(FLjava/lang/String;BLcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    .line 153
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 154
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "ACTION_DATA_FINSH"

    .line 155
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "CURE_INFO"

    .line 156
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 157
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 158
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->finish()V

    .line 159
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$3;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$600(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method
