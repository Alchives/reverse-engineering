.class Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$2;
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

    .line 109
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 112
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$500(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)Lcom/chipsea/view/dialog/WeightAddDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->getValue()F

    move-result v0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$102(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;F)F

    .line 113
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$500(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)Lcom/chipsea/view/dialog/WeightAddDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->getScaleValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$202(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 114
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$500(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)Lcom/chipsea/view/dialog/WeightAddDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/WeightAddDialog;->getScaleProperty()B

    move-result v0

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$302(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;B)B

    .line 115
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;->access$400(Lcom/chipsea/btcontrol/upscale/UpScaleFirstActivity;)V

    return-void
.end method
