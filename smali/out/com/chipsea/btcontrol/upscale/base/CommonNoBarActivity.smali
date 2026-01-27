.class public Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;
.super Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;
.source "CommonNoBarActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field baseLl:Landroid/widget/LinearLayout;

.field closeIcon:Landroid/widget/ImageView;

.field contentLayout:Landroid/widget/LinearLayout;

.field handBto:Landroid/widget/TextView;

.field topRl:Landroid/widget/RelativeLayout;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;-><init>()V

    return-void
.end method

.method private initView()V
    .registers 2

    .line 35
    sget v0, Lcom/leaone/btcontrol/main/R$id;->closeIcon:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->closeIcon:Landroid/widget/ImageView;

    .line 36
    sget v0, Lcom/leaone/btcontrol/main/R$id;->handBto:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->handBto:Landroid/widget/TextView;

    .line 37
    sget v0, Lcom/leaone/btcontrol/main/R$id;->contentLayout:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->contentLayout:Landroid/widget/LinearLayout;

    .line 38
    sget v0, Lcom/leaone/btcontrol/main/R$id;->base_ll:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->baseLl:Landroid/widget/LinearLayout;

    .line 39
    sget v0, Lcom/leaone/btcontrol/main/R$id;->top_ll:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->topRl:Landroid/widget/RelativeLayout;

    .line 40
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->closeIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 41
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->handBto:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public judgeNetWork()Z
    .registers 2

    .line 84
    invoke-static {p0}, Lcom/chipsea/code/util/NetWorkUtil;->judgeNetWork(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->closeIcon:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_8

    .line 65
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onFinish(Landroid/view/View;)V

    goto :goto_13

    .line 66
    :cond_8
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->handBto:Landroid/widget/TextView;

    if-ne p1, v0, :cond_10

    .line 67
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onHandClick(Landroid/view/View;)V

    goto :goto_13

    .line 69
    :cond_10
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->onOtherClick(Landroid/view/View;)V

    :goto_13
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 28
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->onCreate(Landroid/os/Bundle;)V

    .line 29
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_common_no_bar:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->setContentView(I)V

    .line 30
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->initView()V

    return-void
.end method

.method protected onHandClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method protected onOtherClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method protected setBaseLlBg(I)V
    .registers 4

    .line 57
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->baseLl:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    return-void
.end method

.method protected setCloseVisibity(I)V
    .registers 3

    .line 45
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->closeIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method protected setContentSubView(I)V
    .registers 5

    .line 80
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->contentLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 81
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->contentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method protected setHandBtoColor(I)V
    .registers 4

    .line 54
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->handBto:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method protected setHandBtoStr(Ljava/lang/String;)V
    .registers 3

    .line 51
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->handBto:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected setHandBtoVisibity(I)V
    .registers 3

    .line 48
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->handBto:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method protected setTopRlBg(I)V
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/base/CommonNoBarActivity;->topRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    return-void
.end method
