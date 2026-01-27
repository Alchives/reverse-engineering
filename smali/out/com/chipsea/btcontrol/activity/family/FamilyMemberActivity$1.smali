.class Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$1;
.super Ljava/lang/Object;
.source "FamilyMemberActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->onSTWeightSelectDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)V
    .registers 2

    .line 155
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 158
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->access$100(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/STWeightSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->getStValue()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->access$100(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/STWeightSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->getLbValue()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 159
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->ST2KG(Ljava/lang/String;)F

    move-result p1

    .line 160
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "weight_goal"

    invoke-static {v0, v1, p1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->access$200(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
