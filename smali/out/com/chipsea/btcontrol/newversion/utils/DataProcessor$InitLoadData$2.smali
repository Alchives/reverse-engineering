.class Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$2;
.super Ljava/lang/Object;
.source "DataProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->loadData(Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)V
    .registers 2

    .line 79
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$2;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 81
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$2;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$200(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$102(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;Lcom/chipsea/code/engine/DataEngine;)Lcom/chipsea/code/engine/DataEngine;

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$2;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$100(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor;->access$302(Lcom/chipsea/mode/AccountInfo;)Lcom/chipsea/mode/AccountInfo;

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$2;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$100(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->findRoleALL()Ljava/util/ArrayList;

    move-result-object v0

    .line 85
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 86
    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$2;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-wide/16 v4, 0x1

    invoke-virtual {v3, v0, v4, v5, v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->syncRoleData(Ljava/util/List;JLjava/lang/Long;)V

    return-void
.end method
