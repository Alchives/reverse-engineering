.class Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1$1;
.super Ljava/lang/Object;
.source "AboutOkOkActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;

.field final synthetic val$appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;Lcom/chipsea/mode/json/JsonAppUpdateInfo;)V
    .registers 3

    .line 51
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1$1;->this$1:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;

    iput-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1$1;->val$appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 54
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1$1;->this$1:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    const-class v1, Lcom/chipsea/btcontrol/service/UpdataServer;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 55
    sget v0, Lcom/leaone/btcontrol/main/R$string;->appName:I

    const-string v1, "titleId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 56
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1$1;->val$appInfo:Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    const-string v1, "JsonAppUpdateInfo"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 57
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1$1;->this$1:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method
