.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;
.super Ljava/lang/Object;
.source "NewDynamicFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->showWeightAddDialog()V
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

    .line 455
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 458
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1700(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/view/dialog/STWeightSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->getStValue()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1700(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/view/dialog/STWeightSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->getLbValue()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 459
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->ST2KG(Ljava/lang/String;)F

    move-result v0

    .line 460
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1102(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Z)Z

    .line 461
    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v1, v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1202(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;F)F

    .line 462
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1302(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 463
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    const/16 v0, 0x19

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1402(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;B)B

    .line 464
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$9;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1800(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    return-void
.end method
