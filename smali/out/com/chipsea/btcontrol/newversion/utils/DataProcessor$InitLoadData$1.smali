.class Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$1;
.super Landroid/os/Handler;
.source "DataProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;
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

    .line 58
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$1;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 61
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_a

    .line 62
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData$1;->this$0:Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;->access$000(Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$InitLoadData;)V

    :cond_a
    return-void
.end method
