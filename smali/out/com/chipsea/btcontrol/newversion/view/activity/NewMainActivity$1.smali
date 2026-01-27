.class Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$1;
.super Ljava/lang/Object;
.source "NewMainActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->tokenCheck()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

.field final synthetic val$business:Lcom/chipsea/btcontrol/helper/HttpsBusiness;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;Lcom/chipsea/btcontrol/helper/HttpsBusiness;)V
    .registers 3

    .line 122
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$1;->this$0:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    iput-object p2, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$1;->val$business:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    const/16 p1, 0x69

    if-ne p2, p1, :cond_9

    .line 130
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$1;->val$business:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->showTokenDialog()V

    :cond_9
    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 3

    return-void
.end method
