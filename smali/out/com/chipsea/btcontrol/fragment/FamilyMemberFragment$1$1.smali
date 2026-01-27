.class Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;
.super Ljava/lang/Object;
.source "FamilyMemberFragment.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;)V
    .registers 2

    .line 174
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 188
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget-object p2, p2, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-virtual {p2, p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->print(Ljava/lang/String;)V

    .line 189
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->access$300(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 4

    .line 177
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->access$300(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)V

    .line 178
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->access$100(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget p2, p2, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->val$position:I

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    const/4 p2, 0x1

    .line 179
    invoke-virtual {p1, p2}, Lcom/chipsea/mode/RoleInfo;->setCurrent_state(I)V

    .line 180
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget-object p2, p2, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-static {p2}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->access$400(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chipsea/code/engine/DataEngine;->clearRoleAndRoleData(Lcom/chipsea/mode/RoleInfo;)V

    .line 181
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->access$100(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget p2, p2, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->val$position:I

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 182
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->access$500(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->notifyDataSetChanged()V

    .line 183
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;->this$1:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    iget-object p2, p2, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->deleted:I

    invoke-virtual {p2, v0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->print(Ljava/lang/String;)V

    return-void
.end method
