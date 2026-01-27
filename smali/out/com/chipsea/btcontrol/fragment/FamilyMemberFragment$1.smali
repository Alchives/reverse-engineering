.class Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;
.super Ljava/lang/Object;
.source "FamilyMemberFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->onDeleteDialog(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;I)V
    .registers 3

    .line 167
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    iput p2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 171
    new-instance p1, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    invoke-direct {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    .line 172
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->access$100(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->val$position:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->deleteRole(I)V

    .line 173
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->access$200(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    .line 174
    new-instance v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1$1;-><init>(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method
