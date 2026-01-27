.class Lcom/chipsea/btcontrol/fragment/SettingFragment$1;
.super Ljava/lang/Object;
.source "SettingFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/SettingFragment;->initValue()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/fragment/SettingFragment;)V
    .registers 2

    .line 80
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 83
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancelAllAlarm(Landroid/content/Context;)V

    .line 84
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->loginOut()V

    .line 85
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    const-class v1, Lcom/chipsea/btcontrol/activity/account/LogonActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 86
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->startActivity(Landroid/content/Intent;)V

    .line 88
    invoke-static {}, Lcom/chipsea/code/business/ActivityBusiness;->getInstance()Lcom/chipsea/code/business/ActivityBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/business/ActivityBusiness;->finishAllActivity()V

    .line 89
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$1;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/SettingFragment;->instance:Landroid/app/Activity;

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method
