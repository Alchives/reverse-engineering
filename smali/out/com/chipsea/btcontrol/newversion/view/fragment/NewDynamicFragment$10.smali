.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$10;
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

    .line 470
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$10;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 473
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$10;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1102(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Z)Z

    .line 474
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$10;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1900(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/view/dialog/WeightAddDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->getValue()F

    move-result v0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1202(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;F)F

    .line 475
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$10;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1900(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/view/dialog/WeightAddDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->getScaleValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1302(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 476
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$10;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1900(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)Lcom/chipsea/view/dialog/WeightAddDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->getScaleProperty()B

    move-result v0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1402(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;B)B

    .line 477
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment$10;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;->access$1800(Lcom/chipsea/btcontrol/newversion/view/fragment/NewDynamicFragment;)V

    return-void
.end method
