.class public Lcom/chipsea/view/dialog/BaseDialog;
.super Ljava/lang/Object;
.source "BaseDialog.java"


# instance fields
.field protected context:Landroid/content/Context;

.field protected dialog:Landroid/app/Dialog;

.field protected l:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/chipsea/view/dialog/BaseDialog;->context:Landroid/content/Context;

    .line 26
    new-instance v0, Landroid/app/Dialog;

    sget v1, Lcom/leaone/btcontrol/view_library/R$style;->dialog_style:I

    invoke-direct {v0, p1, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/BaseDialog;->dialog:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .registers 5

    .line 29
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 30
    iget-object v1, p0, Lcom/chipsea/view/dialog/BaseDialog;->context:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 31
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 32
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const v2, 0x3f666666    # 0.9f

    mul-float v0, v0, v2

    float-to-int v0, v0

    const/4 v2, -0x2

    invoke-direct {v1, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 33
    iget-object v0, p0, Lcom/chipsea/view/dialog/BaseDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0, p1, v1}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public dismiss()V
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/chipsea/view/dialog/BaseDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_7

    .line 51
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_7
    return-void
.end method

.method public isShowing()Z
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/chipsea/view/dialog/BaseDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    return v0
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/chipsea/view/dialog/BaseDialog;->l:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public showDialog()V
    .registers 3

    .line 41
    iget-object v0, p0, Lcom/chipsea/view/dialog/BaseDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_18

    .line 42
    iget-object v0, p0, Lcom/chipsea/view/dialog/BaseDialog;->context:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_13

    .line 43
    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 45
    :cond_13
    iget-object v0, p0, Lcom/chipsea/view/dialog/BaseDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_18
    return-void
.end method
