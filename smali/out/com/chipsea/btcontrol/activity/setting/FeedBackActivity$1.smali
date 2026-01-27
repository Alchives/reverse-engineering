.class Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$1;
.super Ljava/lang/Object;
.source "FeedBackActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->onOtherClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 62
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;

    invoke-virtual {p2, p1}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 4

    .line 55
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->finish()V

    .line 56
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;

    sget p2, Lcom/leaone/btcontrol/main/R$anim;->slide_left_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_out:I

    invoke-virtual {p1, p2, v0}, Lcom/chipsea/btcontrol/activity/setting/FeedBackActivity;->overridePendingTransition(II)V

    return-void
.end method
