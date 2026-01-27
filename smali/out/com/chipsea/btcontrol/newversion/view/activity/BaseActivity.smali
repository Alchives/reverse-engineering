.class public abstract Lcom/chipsea/btcontrol/newversion/view/activity/BaseActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "BaseActivity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public atActivty(Ljava/lang/Class;)V
    .registers 3

    .line 37
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 p1, 0x2

    .line 38
    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/BaseActivity;->setResult(ILandroid/content/Intent;)V

    .line 39
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/BaseActivity;->finish()V

    return-void
.end method

.method public hidTitle()V
    .registers 2

    const/4 v0, 0x1

    .line 24
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/BaseActivity;->supportRequestWindowFeature(I)Z

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 19
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/activity/BaseActivity;->hidTitle()V

    return-void
.end method

.method public print(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 28
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public toActivty(Ljava/lang/Class;)V
    .registers 3

    .line 32
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 33
    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/BaseActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
