.class public Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "SimpleActivity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 23
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, -0x1

    .line 24
    invoke-static {p0, p1}, Lcom/chipsea/code/util/ScreenUtils;->setScreenFullStyle(Landroid/app/Activity;I)V

    return-void
.end method

.method public onFinish(Landroid/view/View;)V
    .registers 3

    .line 50
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->finish()V

    .line 51
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->overridePendingTransition(II)V

    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 34
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 29
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    return-void
.end method

.method public showToast(I)V
    .registers 3

    const/4 v0, 0x0

    .line 58
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    return-void
.end method

.method public showToast(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 54
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    return-void
.end method

.method public startActivity(Landroid/content/Intent;)V
    .registers 3

    .line 39
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    .line 40
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->overridePendingTransition(II)V

    return-void
.end method

.method public startActivityForResult(Landroid/content/Intent;I)V
    .registers 3

    .line 45
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 46
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget p2, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/upscale/base/SimpleActivity;->overridePendingTransition(II)V

    return-void
.end method
