.class Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;
.super Lcom/chipsea/btcontrol/helper/HeadViewSet;
.source "DynamicHeadViewHolder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HeadSet"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)V
    .registers 2

    .line 141
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-direct {p0}, Lcom/chipsea/btcontrol/helper/HeadViewSet;-><init>()V

    return-void
.end method


# virtual methods
.method public lockAnim()V
    .registers 5

    const v0, 0x1010024

    .line 173
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x4

    new-array v2, v1, [F

    fill-array-data v2, :array_34

    const-string v3, "scaleX"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    new-array v1, v1, [F

    .line 174
    fill-array-data v1, :array_40

    const-string v3, "scaleY"

    invoke-static {v0, v3, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 175
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 176
    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const-wide/16 v2, 0x3e8

    .line 177
    invoke-virtual {v1, v2, v3}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 178
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    return-void

    nop

    :array_34
    .array-data 4
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
        0x3f8ccccd    # 1.1f
        0x3f800000    # 1.0f
    .end array-data

    :array_40
    .array-data 4
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
        0x3f8ccccd    # 1.1f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onLockRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 7

    .line 158
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 159
    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    .line 160
    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->setRoleView(Lcom/chipsea/mode/RoleInfo;)V

    if-nez p1, :cond_1b

    .line 162
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {p1, v0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$400(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Landroid/content/Context;)V

    return-void

    .line 166
    :cond_1b
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$502(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Ljava/lang/String;)Ljava/lang/String;

    .line 167
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    sget v2, Lcom/leaone/btcontrol/main/R$string;->reportWeight:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v4}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$500(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$602(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Ljava/lang/String;)Ljava/lang/String;

    .line 168
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->showWeightState(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method

.method public setBLEState(ILjava/lang/String;I)V
    .registers 4

    if-nez p2, :cond_3

    return-void

    .line 184
    :cond_3
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->initMatchText()V

    return-void
.end method

.method public setRoleView(Lcom/chipsea/mode/RoleInfo;)V
    .registers 5

    .line 190
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$700(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$700(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 192
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$800(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/main/R$mipmap;->default_head_image:I

    invoke-static {v0, v1, v2}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 193
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v0, p1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$902(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleInfo;

    return-void
.end method

.method public showWeightState(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 6

    .line 146
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    .line 147
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v1, v0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$002(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Ljava/lang/String;)Ljava/lang/String;

    .line 148
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$102(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;Ljava/lang/String;)Ljava/lang/String;

    .line 149
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$200(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$100(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->access$300(Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder$HeadSet;->this$0:Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/adapter/holder/DynamicHeadViewHolder;->setValue(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method
