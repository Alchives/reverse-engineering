.class Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment$1;
.super Landroid/webkit/WebViewClient;
.source "NewSupportFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/fragment/NewSupportFragment;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 5

    .line 96
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V

    const-string p2, "<html><body></body></html>"

    const-string p3, "text/html"

    const-string v0, "UTF-8"

    .line 97
    invoke-virtual {p1, p2, p3, v0}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 3

    .line 90
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
