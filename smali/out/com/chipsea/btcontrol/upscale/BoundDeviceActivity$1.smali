.class Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;
.super Ljava/lang/Object;
.source "BoundDeviceActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->onBound(Lcom/chipsea/mode/ScaleInfo;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

.field final synthetic val$tip:I

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;Ljava/lang/String;I)V
    .registers 4

    .line 176
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    iput-object p2, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->val$value:Ljava/lang/String;

    iput p3, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->val$tip:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 179
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    if-eqz v0, :cond_b1

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_b1

    .line 182
    :cond_c
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$000(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    .line 183
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$100(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)V

    .line 184
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$200(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)V

    .line 185
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$002(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;Z)Z

    .line 187
    :cond_24
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->val$value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 188
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->value:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->unit:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->unit:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 191
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->value:Landroid/widget/TextView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->jiantou_scale:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 192
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->tip:Landroid/widget/TextView;

    iget v1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->val$tip:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_b1

    .line 194
    :cond_6c
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->unit:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 195
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->unit:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 196
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->value:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 197
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->value:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->val$value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$1;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$300(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->tip:Landroid/widget/TextView;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->tutorialBoundTip:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    :cond_b1
    :goto_b1
    return-void
.end method
