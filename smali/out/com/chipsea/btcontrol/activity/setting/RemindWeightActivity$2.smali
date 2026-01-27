.class Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$2;
.super Ljava/lang/Object;
.source "RemindWeightActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->showTimeSelectDialog(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;)V
    .registers 2

    .line 270
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 273
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->access$100(Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;)Lcom/chipsea/view/dialog/TimeSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->onTimeSelect(Ljava/lang/Object;)V

    return-void
.end method
