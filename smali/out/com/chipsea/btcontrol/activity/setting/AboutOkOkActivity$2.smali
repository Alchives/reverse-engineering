.class Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$2;
.super Ljava/lang/Object;
.source "AboutOkOkActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 71
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 74
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->access$200(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    .line 75
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;->access$300(Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;)Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity$2;->this$0:Lcom/chipsea/btcontrol/activity/setting/AboutOkOkActivity;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getVersionName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    const-string v2, "android"

    const-string v3, ""

    invoke-virtual {p1, v2, v0, v3, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->softUpdateCheck(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
