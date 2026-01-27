.class Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;
.super Ljava/lang/Object;
.source "HttpsBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/helper/HttpsBusiness;Landroid/content/Context;)V
    .registers 3

    .line 45
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;->this$0:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iput-object p2, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 48
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;->this$0:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->access$000(Lcom/chipsea/btcontrol/helper/HttpsBusiness;)Lcom/chipsea/view/dialog/TokenDialog;

    move-result-object p1

    if-eqz p1, :cond_2e

    .line 49
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;->val$context:Landroid/content/Context;

    const-class v1, Lcom/chipsea/btcontrol/activity/account/LoginActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 50
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 51
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;->val$context:Landroid/content/Context;

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_25

    .line 52
    check-cast p1, Landroid/app/Activity;

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 54
    :cond_25
    iget-object p1, p0, Lcom/chipsea/btcontrol/helper/HttpsBusiness$1;->this$0:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->access$000(Lcom/chipsea/btcontrol/helper/HttpsBusiness;)Lcom/chipsea/view/dialog/TokenDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/TokenDialog;->dismiss()V

    :cond_2e
    return-void
.end method
