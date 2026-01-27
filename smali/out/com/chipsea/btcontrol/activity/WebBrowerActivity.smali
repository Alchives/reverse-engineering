.class public Lcom/chipsea/btcontrol/activity/WebBrowerActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "WebBrowerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;
    }
.end annotation


# static fields
.field private static final APP_CACAHE_DIRNAME:Ljava/lang/String; = "/webcache"

.field private static final TAG:Ljava/lang/String; = "WebBrowerActivity"

.field public static final WEB_INTENT_FLAG:Ljava/lang/String; = "webUrl"


# instance fields
.field private mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

.field private webUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    const-string v0, ""

    .line 21
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->webUrl:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)V
    .registers 1

    .line 16
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->setProgressBar()V

    return-void
.end method

.method private initView()V
    .registers 3

    .line 43
    new-instance v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    .line 44
    sget v1, Lcom/leaone/btcontrol/main/R$id;->webView:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    .line 45
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->web_progressbar:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->progressBar:Landroid/webkit/WebView;

    .line 46
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->progressBar:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 47
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->progressBar:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 48
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->web_failed:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->loadFailedView:Landroid/widget/ImageView;

    .line 49
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->loadFailedView:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->initWebView()V

    .line 51
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->webUrl:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->loadUrl(Ljava/lang/String;)V

    .line 52
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    new-instance v1, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method private initWebView()V
    .registers 4

    .line 114
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const-string v2, "utf-8"

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDefaultTextEncodingName(Ljava/lang/String;)V

    .line 116
    invoke-static {p0}, Lcom/chipsea/code/util/NetWorkUtil;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 117
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 121
    :cond_2b
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 123
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/webcache"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cacheDirPath="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebBrowerActivity"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private setProgressBar()V
    .registers 9

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->progressBar:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 98
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v2, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->progressBar:Landroid/webkit/WebView;

    const/4 v3, 0x0

    const-string v4, "<HTML><body style=\'background-color: transparent\'><div style=\'background-color: transparent\' align=center><IMG style=\'background-color: transparent\' src=\'file:///android_asset/load.gif\'/></div></body></html>"

    const-string v5, "text/html"

    const-string v6, "UTF-8"

    const/4 v7, 0x0

    .line 99
    invoke-virtual/range {v2 .. v7}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->loadFailedView:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method protected loadUrl(Ljava/lang/String;)V
    .registers 4

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "URL: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebBrowerActivity"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 32
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 33
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "webUrl"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_10

    return-void

    .line 37
    :cond_10
    sget v0, Lcom/leaone/btcontrol/main/R$layout;->activity_web_brower:I

    const/4 v1, 0x1

    aget-object v1, p1, v1

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->setContentSubView(ILjava/lang/String;)V

    const/4 v0, 0x0

    .line 38
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->webUrl:Ljava/lang/String;

    .line 39
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->initView()V

    return-void
.end method

.method protected onDestroy()V
    .registers 1

    .line 109
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onDestroy()V

    return-void
.end method

.method protected onOtherClick(Landroid/view/View;)V
    .registers 2

    .line 135
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    if-eqz p1, :cond_9

    .line 136
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->webUrl:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->loadUrl(Ljava/lang/String;)V

    :cond_9
    return-void
.end method
