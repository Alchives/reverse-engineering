.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$1;
.super Ljava/lang/Object;
.source "NewDynamicFragment.java"

# interfaces
.implements Lcom/chipsea/btcontrol/newversion/intface/LoadDataCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->initValue()V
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

    .line 180
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 190
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    sget p2, Lcom/leaone/btcontrol/main/R$string;->homeInitDataError:I

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->print(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .registers 4

    .line 184
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$000(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->clearData()V

    .line 185
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$100(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$200(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Lcom/chipsea/mode/RoleInfo;Z)V

    return-void
.end method
