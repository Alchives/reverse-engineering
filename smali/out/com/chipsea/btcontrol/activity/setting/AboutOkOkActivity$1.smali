.class Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;
.super Ljava/lang/Object;
.source "AboutOkOkActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)V
    .registers 2

    .line 37
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 63
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->access$000(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)V

    .line 64
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-virtual {p2, p1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 8

    .line 40
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->access$000(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)V

    .line 41
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 42
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 43
    const-class v0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    .line 44
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->settingAppUpdateTestHas:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->getVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\n"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->settingAppUpdateTime:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->getUpgrade_time()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 45
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->access$100(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)Lcom/chipsea/view/dialog/TipDialog;

    move-result-object v0

    if-nez v0, :cond_76

    .line 46
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    new-instance v1, Lcom/chipsea/view/dialog/TipDialog;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {v2}, Lcom/chipsea/code/util/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3f4ccccd    # 0.8f

    mul-float v3, v3, v4

    float-to-int v3, v3

    const/4 v4, -0x2

    invoke-direct {v1, v2, v3, v4}, Lcom/chipsea/view/dialog/TipDialog;-><init>(Landroid/content/Context;II)V

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->access$102(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;Lcom/chipsea/view/dialog/TipDialog;)Lcom/chipsea/view/dialog/TipDialog;

    .line 48
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->access$100(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)Lcom/chipsea/view/dialog/TipDialog;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/chipsea/view/dialog/TipDialog;->setText(Ljava/lang/String;)V

    .line 50
    :cond_76
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->access$100(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)Lcom/chipsea/view/dialog/TipDialog;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/view/dialog/TipDialog;->showDialog()V

    .line 51
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {p2}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->access$100(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)Lcom/chipsea/view/dialog/TipDialog;

    move-result-object p2

    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1$1;

    invoke-direct {v0, p0, p1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1$1;-><init>(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$1;Lcom/chipsea/mode/json/JsonAppUpdateInfo;)V

    invoke-virtual {p2, v0}, Lcom/chipsea/view/dialog/TipDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
