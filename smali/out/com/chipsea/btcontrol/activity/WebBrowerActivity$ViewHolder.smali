.class Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;
.super Ljava/lang/Object;
.source "WebBrowerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/WebBrowerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field loadFailedView:Landroid/widget/ImageView;

.field progressBar:Landroid/webkit/WebView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

.field webView:Landroid/webkit/WebView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)V
    .registers 2

    .line 24
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/WebBrowerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;Lcom/chipsea/btcontrol/activity/WebBrowerActivity$1;)V
    .registers 3

    .line 24
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/WebBrowerActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/WebBrowerActivity;)V

    return-void
.end method
