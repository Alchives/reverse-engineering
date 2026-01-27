.class public Lcom/chipsea/btcontrol/activity/PushWebBrowerActivity;
.super Lcom/chipsea/btcontrol/activity/WebBrowerActivity;
.source "PushWebBrowerActivity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-ne p1, v0, :cond_e

    .line 21
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_e

    .line 22
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/PushWebBrowerActivity;->finish()V

    const/4 p1, 0x1

    return p1

    .line 25
    :cond_e
    invoke-super {p0, p1, p2}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 12
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->onNewIntent(Landroid/content/Intent;)V

    const-string v0, "webUrl"

    .line 13
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_11

    const/4 v0, 0x0

    .line 15
    aget-object p1, p1, v0

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/PushWebBrowerActivity;->loadUrl(Ljava/lang/String;)V

    :cond_11
    return-void
.end method
