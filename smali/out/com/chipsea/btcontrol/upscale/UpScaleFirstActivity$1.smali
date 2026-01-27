.class Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;
.super Ljava/lang/Object;
.source "UpScaleFirstActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->showWeightAddDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)V
    .registers 2

    .line 95
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 98
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$000(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)Lcom/chipsea/view/dialog/STWeightSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->getStValue()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$000(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)Lcom/chipsea/view/dialog/STWeightSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->getLbValue()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 99
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->ST2KG(Ljava/lang/String;)F

    move-result v0

    .line 100
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {v1, v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$102(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;F)F

    .line 101
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$202(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 102
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    const/16 v0, 0x19

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$302(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;B)B

    .line 103
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$400(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)V

    return-void
.end method
