.class public Lcom/chipsea/btcontrol/activity/setting/LiencesActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "LiencesActivity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 15
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 16
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_lience:I

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settinglicenseAndSecarit:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/LiencesActivity;->setContentSubView(II)V

    .line 17
    sget p1, Lcom/leaone/btcontrol/main/R$id;->license:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/LiencesActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    .line 18
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 19
    invoke-static {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->getHtml()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
