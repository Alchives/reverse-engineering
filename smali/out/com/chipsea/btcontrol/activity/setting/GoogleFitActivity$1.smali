.class Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;
.super Ljava/lang/Object;
.source "GoogleFitActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 56
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->access$000(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)Lcom/chipsea/code/business/NewGoogleFit;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/business/NewGoogleFit;->isGoogleFitEnable()Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 57
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->access$000(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)Lcom/chipsea/code/business/NewGoogleFit;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/business/NewGoogleFit;->disConnect()V

    .line 58
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->access$100(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)Lcom/chipsea/view/text/CustomTextView;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingGoogleFit:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 59
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->access$000(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)Lcom/chipsea/code/business/NewGoogleFit;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/chipsea/code/business/NewGoogleFit;->setGoogleFitEnable(Z)V

    goto :goto_3d

    .line 61
    :cond_2b
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->access$200(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    .line 62
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;->access$000(Lcom/chipsea/btcontrol/activity/setting/GoogleFitActivity;)Lcom/chipsea/code/business/NewGoogleFit;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/business/NewGoogleFit;->connect()V

    :goto_3d
    return-void
.end method
