.class public Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;
.super Landroidx/fragment/app/Fragment;
.source "NewSupportFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private leaoneURL:Ljava/lang/String;

.field private other:Landroid/widget/ImageButton;

.field private otherTv:Landroid/widget/TextView;

.field private title:Landroid/widget/TextView;

.field private titleLl:Landroid/widget/LinearLayout;

.field private view:Landroid/view/View;

.field private webView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const-string v0, "http://www.tookok.cn/qa/leaone/question.html"

    .line 38
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->leaoneURL:Ljava/lang/String;

    return-void
.end method

.method private initView()V
    .registers 6

    .line 50
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->view:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->title_tv:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->title:Landroid/widget/TextView;

    .line 51
    sget v1, Lcom/leaone/btcontrol/main/R$string;->rd_support_tv:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->view:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->other_ib:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->other:Landroid/widget/ImageButton;

    .line 53
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->view:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->editer_tv:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->otherTv:Landroid/widget/TextView;

    const/16 v1, 0x8

    .line 54
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 55
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->other:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 56
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->other:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->reload:I

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 57
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->other:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->view:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->title_ll:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->titleLl:Landroid/widget/LinearLayout;

    .line 60
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/ScreenUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x6

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 62
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x1

    new-array v3, v2, [Landroid/widget/TextView;

    iget-object v4, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->title:Landroid/widget/TextView;

    aput-object v4, v3, v1

    invoke-static {v0, v3}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setNumTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->view:Landroid/view/View;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->support_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    .line 65
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 66
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    sget-object v1, Landroid/webkit/WebSettings$LayoutAlgorithm;->SINGLE_COLUMN:Landroid/webkit/WebSettings$LayoutAlgorithm;

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLayoutAlgorithm(Landroid/webkit/WebSettings$LayoutAlgorithm;)V

    .line 67
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 70
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 72
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/NetWorkUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/NetWorkUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/NetWorkUtil;->isNetworkConnected()Z

    move-result v0

    if-eqz v0, :cond_c4

    .line 73
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    goto :goto_cd

    .line 75
    :cond_c4
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 78
    :goto_cd
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->isJp()Z

    move-result v0

    if-eqz v0, :cond_e0

    const-string v0, "http://www.tookok.cn/qa/leaone/jp/question.html"

    .line 79
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->leaoneURL:Ljava/lang/String;

    goto :goto_105

    .line 80
    :cond_e0
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->isRussia()Z

    move-result v0

    if-eqz v0, :cond_f3

    const-string v0, "http://www.tookok.cn/qa/leaone/ru/question.html"

    .line 81
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->leaoneURL:Ljava/lang/String;

    goto :goto_105

    .line 82
    :cond_f3
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->isKo()Z

    move-result v0

    if-eqz v0, :cond_105

    const-string v0, "http://www.tookok.cn/qa/leaone/ko/question.html"

    .line 83
    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->leaoneURL:Ljava/lang/String;

    .line 86
    :cond_105
    :goto_105
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->leaoneURL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    new-instance v1, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment$1;-><init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 105
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->other:Landroid/widget/ImageButton;

    if-ne p1, v0, :cond_9

    .line 106
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->reload()V

    :cond_9
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 44
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->new_fragment_support:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->view:Landroid/view/View;

    .line 45
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->initView()V

    .line 46
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->view:Landroid/view/View;

    return-object p1
.end method
