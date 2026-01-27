.class Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;
.super Landroid/webkit/WebViewClient;
.source "WebBrowerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    .line 61
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 62
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->access$100(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    move-result-object p1

    if-eqz p1, :cond_18

    .line 63
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->access$100(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->progressBar:Landroid/webkit/WebView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    :cond_18
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 4

    .line 70
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 71
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->access$100(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    move-result-object p1

    if-eqz p1, :cond_10

    .line 72
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->access$200(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)V

    :cond_10
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 79
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->access$100(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    move-result-object p1

    if-eqz p1, :cond_39

    .line 80
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->access$100(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->webView:Landroid/webkit/WebView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 81
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->access$100(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->progressBar:Landroid/webkit/WebView;

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 82
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->access$100(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->loadFailedView:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 83
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity;->access$100(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->loadFailedView:Landroid/widget/ImageView;

    sget p2, Lcom/leaone/btcontrol/main/R$mipmap;->web_refresh:I

    .line 84
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_39
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 3

    .line 55
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 56
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
