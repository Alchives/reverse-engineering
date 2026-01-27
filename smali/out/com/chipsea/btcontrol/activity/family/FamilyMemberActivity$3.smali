.class Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$3;
.super Ljava/lang/Object;
.source "FamilyMemberActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->onDateSelectDialog()V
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

    .line 296
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 299
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->access$500(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/DateSelectDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/DateSelectDialog;->getDate()Ljava/lang/String;

    move-result-object p1

    .line 300
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->access$400(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 301
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$3;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    const-string v1, "birthday"

    invoke-static {v0, v1, p1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->access$200(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;Ljava/lang/String;Ljava/lang/String;)V

    :cond_21
    return-void
.end method
