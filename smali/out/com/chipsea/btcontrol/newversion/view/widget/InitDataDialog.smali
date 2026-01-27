.class public Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;
.super Landroid/app/Dialog;
.source "InitDataDialog.java"


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mPercentText:Landroid/widget/TextView;

.field private mProgressBar:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 4

    .line 30
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 31
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->mActivity:Landroid/app/Activity;

    const/4 p1, 0x1

    .line 32
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->requestWindowFeature(I)Z

    .line 33
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$layout;->dialog_init_data:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->setContentView(I)V

    .line 35
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, -0x1

    .line 36
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v0, -0x2

    .line 37
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v0, 0x30

    .line 38
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 39
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 41
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 42
    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->setCanceledOnTouchOutside(Z)V

    .line 43
    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->setCancelable(Z)V

    .line 45
    sget p1, Lcom/leaone/btcontrol/main/R$id;->percent:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->mPercentText:Landroid/widget/TextView;

    .line 46
    sget p1, Lcom/leaone/btcontrol/main/R$id;->progressBar1:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->mProgressBar:Landroid/widget/ProgressBar;

    return-void
.end method


# virtual methods
.method public dismiss()V
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_10

    .line 57
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->mActivity:Landroid/app/Activity;

    :cond_10
    return-void
.end method

.method public setPercent(I)V
    .registers 5

    .line 50
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->mPercentText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/InitDataDialog;->mProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
