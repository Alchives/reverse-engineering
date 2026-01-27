.class Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;
.super Ljava/lang/Object;
.source "DataProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->finishOne()V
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

    .line 146
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 149
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$500(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I

    move-result v0

    const-string v1, ""

    if-lez v0, :cond_1e

    .line 150
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$600(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->dismiss()V

    .line 151
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$700(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;->onFailure(Ljava/lang/String;I)V

    return-void

    .line 154
    :cond_1e
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$808(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I

    .line 155
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$800(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I

    move-result v0

    int-to-float v0, v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v2}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$900(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v0, v0, v2

    float-to-int v0, v0

    .line 156
    iget-object v2, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v2}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$800(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I

    move-result v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v3}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$900(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)I

    move-result v3

    if-ge v2, v3, :cond_4f

    .line 157
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$600(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->setPercent(I)V

    goto :goto_95

    .line 159
    :cond_4f
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$600(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;

    move-result-object v0

    const/16 v2, 0x64

    invoke-virtual {v0, v2}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->setPercent(I)V

    .line 160
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$200(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/Account;->getInstance(Landroid/content/Context;)Lcom/chipsea/btcontrol/newversion/utils/Account;

    move-result-object v0

    .line 161
    invoke-static {}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor;->access$300()Lcom/chipsea/mode/AccountInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    int-to-long v2, v2

    .line 162
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/Account;->setLoadFinishedAccounts(Ljava/lang/String;)V

    .line 163
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$700(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;

    move-result-object v0

    const-string v1, "Success"

    invoke-interface {v0, v1}, Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;->onSuccess(Ljava/lang/Object;)V

    .line 164
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$4;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$600(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->dismiss()V

    :goto_95
    return-void
.end method
