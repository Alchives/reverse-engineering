.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$5;
.super Ljava/lang/Object;
.source "NewDynamicFragment.java"

# interfaces
.implements Lcom/chipsea/view/complexlistview/LRecyclerView$OnLReclerLoad;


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

    .line 288
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$5;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadMore()V
    .registers 4

    .line 292
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$5;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$900(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/view/complexlistview/LRecyclerView;

    move-result-object v0

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLoadState(I)V

    .line 294
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$5;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1000(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$200(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Lcom/chipsea/mode/RoleInfo;Z)V

    return-void
.end method
