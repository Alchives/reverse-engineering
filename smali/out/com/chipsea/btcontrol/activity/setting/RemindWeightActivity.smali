.class public Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "RemindWeightActivity.java"

# interfaces
.implements Lcom/chipsea/view/button/SwitchButton$OnChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$AlarmReceiver;,
        Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;
    }
.end annotation


# instance fields
.field private endTimeInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RemindeWeightTimeInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mHttpsBusiness:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

.field private mTimeSelectDialog:Lcom/chipsea/view/dialog/TimeSelectDialog;

.field private mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

.field private one:Lcom/chipsea/mode/RemindeWeightTimeInfo;

.field private remindWeightDBUtil:Lcom/chipsea/code/db/RemindWeightDBUtil;

.field private startTimeInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RemindeWeightTimeInfo;",
            ">;"
        }
    .end annotation
.end field

.field private three:Lcom/chipsea/mode/RemindeWeightTimeInfo;

.field private timeId:I

.field private two:Lcom/chipsea/mode/RemindeWeightTimeInfo;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->timeId:I

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;)Lcom/chipsea/view/dialog/TimeSelectDialog;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mTimeSelectDialog:Lcom/chipsea/view/dialog/TimeSelectDialog;

    return-object p0
.end method

.method private closeTimeSelectDialog()V
    .registers 2

    .line 255
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mTimeSelectDialog:Lcom/chipsea/view/dialog/TimeSelectDialog;

    if-eqz v0, :cond_a

    .line 256
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->dismiss()V

    const/4 v0, 0x0

    .line 257
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mTimeSelectDialog:Lcom/chipsea/view/dialog/TimeSelectDialog;

    :cond_a
    return-void
.end method

.method private initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V
    .registers 7

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 131
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getRemind_time()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getIs_open()I

    move-result p2

    const/4 v1, 0x1

    if-nez p2, :cond_1a

    if-eqz p4, :cond_1f

    const/4 p2, 0x0

    .line 134
    invoke-virtual {p4, p2}, Lcom/chipsea/view/button/SwitchButton;->setChecked(Z)V

    goto :goto_1f

    :cond_1a
    if-eqz p4, :cond_1f

    .line 139
    invoke-virtual {p4, v1}, Lcom/chipsea/view/button/SwitchButton;->setChecked(Z)V

    .line 143
    :cond_1f
    :goto_1f
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result p2

    const-string p4, " "

    if-ne p2, v1, :cond_2b

    .line 144
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_56

    .line 147
    :cond_2b
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getSat_open()I

    move-result p2

    if-ne p2, v1, :cond_3e

    .line 148
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    sget p1, Lcom/leaone/btcontrol/main/R$string;->everyDay:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_56

    .line 150
    :cond_3e
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getMon_open()I

    move-result p2

    if-ne p2, v1, :cond_56

    .line 151
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getSat_open()I

    move-result p1

    if-nez p1, :cond_56

    .line 152
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    sget p1, Lcom/leaone/btcontrol/main/R$string;->monToFri:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    :cond_56
    :goto_56
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initAlarmState()V
    .registers 5

    .line 106
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->remindWeightDBUtil:Lcom/chipsea/code/db/RemindWeightDBUtil;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    .line 107
    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    .line 106
    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RemindWeightDBUtil;->findWeightRemindAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->startTimeInfos:Ljava/util/ArrayList;

    .line 108
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_19

    return-void

    .line 111
    :cond_19
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->startTimeInfos:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->one:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 112
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->startTimeInfos:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->two:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 113
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->startTimeInfos:Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->three:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 114
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->one:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state1:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v3, v3, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch1:Lcom/chipsea/view/button/SwitchButton;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->two:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time2:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v3, v3, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch2:Lcom/chipsea/view/button/SwitchButton;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->three:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time3:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state3:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v3, v3, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch3:Lcom/chipsea/view/button/SwitchButton;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V

    return-void
.end method

.method private initView()V
    .registers 3

    .line 56
    invoke-static {p0}, Lcom/chipsea/code/db/RemindWeightDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RemindWeightDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->remindWeightDBUtil:Lcom/chipsea/code/db/RemindWeightDBUtil;

    .line 57
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    .line 59
    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;-><init>(Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    .line 60
    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_item_1:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item1:Landroid/widget/RelativeLayout;

    .line 61
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_item_2:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item2:Landroid/widget/RelativeLayout;

    .line 62
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_item_3:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item3:Landroid/widget/RelativeLayout;

    .line 63
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_time_1:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time1:Landroid/widget/TextView;

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_time_2:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time2:Landroid/widget/TextView;

    .line 65
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_time_3:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time3:Landroid/widget/TextView;

    .line 66
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_state_1:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state1:Landroid/widget/TextView;

    .line 67
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_state_2:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state2:Landroid/widget/TextView;

    .line 68
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_state_3:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state3:Landroid/widget/TextView;

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_switch_1:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/button/SwitchButton;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch1:Lcom/chipsea/view/button/SwitchButton;

    .line 70
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_switch_2:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/button/SwitchButton;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch2:Lcom/chipsea/view/button/SwitchButton;

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->remind_weight_switch_3:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/button/SwitchButton;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch3:Lcom/chipsea/view/button/SwitchButton;

    .line 74
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item1:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item2:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item3:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch1:Lcom/chipsea/view/button/SwitchButton;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/button/SwitchButton;->setOnChangedListener(Lcom/chipsea/view/button/SwitchButton$OnChangedListener;)V

    .line 78
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch2:Lcom/chipsea/view/button/SwitchButton;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/button/SwitchButton;->setOnChangedListener(Lcom/chipsea/view/button/SwitchButton$OnChangedListener;)V

    .line 79
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch3:Lcom/chipsea/view/button/SwitchButton;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/button/SwitchButton;->setOnChangedListener(Lcom/chipsea/view/button/SwitchButton$OnChangedListener;)V

    .line 81
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mHttpsBusiness:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 82
    new-instance v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method private showTimeSelectDialog(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 268
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->closeTimeSelectDialog()V

    .line 269
    new-instance v0, Lcom/chipsea/view/dialog/TimeSelectDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item1:Landroid/widget/RelativeLayout;

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/chipsea/view/dialog/TimeSelectDialog;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mTimeSelectDialog:Lcom/chipsea/view/dialog/TimeSelectDialog;

    .line 270
    new-instance p1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$2;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$2;-><init>(Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;)V

    invoke-virtual {v0, p1}, Lcom/chipsea/view/dialog/TimeSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mTimeSelectDialog:Lcom/chipsea/view/dialog/TimeSelectDialog;

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p2, p2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item1:Landroid/widget/RelativeLayout;

    const/16 v0, 0x50

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, v1}, Lcom/chipsea/view/dialog/TimeSelectDialog;->showAtLocation(Landroid/view/View;III)V

    return-void
.end method


# virtual methods
.method public OnChanged(Lcom/chipsea/view/button/SwitchButton;Z)V
    .registers 7

    .line 177
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch1:Lcom/chipsea/view/button/SwitchButton;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-ne p1, v0, :cond_45

    .line 178
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->one:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    if-eqz p2, :cond_2b

    .line 180
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 181
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->one:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p2

    invoke-static {p0, p2}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 182
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->one:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p2

    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result v0

    .line 183
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getRemind_time()Ljava/lang/String;

    move-result-object v1

    .line 182
    invoke-static {p0, p2, v0, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->sendAlarmBroadcast(Landroid/content/Context;IILjava/lang/String;)V

    goto :goto_37

    .line 185
    :cond_2b
    invoke-virtual {p1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 186
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->one:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p2

    invoke-static {p0, p2}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 188
    :goto_37
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p2, p2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time1:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state1:Landroid/widget/TextView;

    invoke-direct {p0, p1, p2, v0, v3}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V

    :goto_42
    move-object v3, p1

    goto/16 :goto_c6

    .line 189
    :cond_45
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch2:Lcom/chipsea/view/button/SwitchButton;

    if-ne p1, v0, :cond_85

    .line 190
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->two:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    if-eqz p2, :cond_6d

    .line 192
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 193
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->two:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p2

    invoke-static {p0, p2}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 194
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->two:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p2

    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result v0

    .line 195
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getRemind_time()Ljava/lang/String;

    move-result-object v1

    .line 194
    invoke-static {p0, p2, v0, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->sendAlarmBroadcast(Landroid/content/Context;IILjava/lang/String;)V

    goto :goto_79

    .line 197
    :cond_6d
    invoke-virtual {p1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 198
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->two:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p2

    invoke-static {p0, p2}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 200
    :goto_79
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p2, p2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time2:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state2:Landroid/widget/TextView;

    invoke-direct {p0, p1, p2, v0, v3}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V

    goto :goto_42

    .line 201
    :cond_85
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch3:Lcom/chipsea/view/button/SwitchButton;

    if-ne p1, v0, :cond_c6

    .line 202
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->three:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    if-eqz p2, :cond_ad

    .line 204
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 205
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->three:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p2

    invoke-static {p0, p2}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 206
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->three:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p2

    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getOnce_open()I

    move-result v0

    .line 207
    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getRemind_time()Ljava/lang/String;

    move-result-object v1

    .line 206
    invoke-static {p0, p2, v0, v1}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->sendAlarmBroadcast(Landroid/content/Context;IILjava/lang/String;)V

    goto :goto_b9

    .line 209
    :cond_ad
    invoke-virtual {p1, v2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 210
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->three:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p2

    invoke-static {p0, p2}, Lcom/chipsea/btcontrol/helper/AlarmBusiness;->cancleAlarmBroadcast(Landroid/content/Context;I)V

    .line 212
    :goto_b9
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p2, p2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time3:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state3:Landroid/widget/TextView;

    invoke-direct {p0, p1, p2, v0, v3}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V

    goto/16 :goto_42

    .line 214
    :cond_c6
    :goto_c6
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->remindWeightDBUtil:Lcom/chipsea/code/db/RemindWeightDBUtil;

    invoke-virtual {p1, v3}, Lcom/chipsea/code/db/RemindWeightDBUtil;->modifyWeightRemind(Lcom/chipsea/mode/RemindeWeightTimeInfo;)I

    .line 216
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->remindWeightDBUtil:Lcom/chipsea/code/db/RemindWeightDBUtil;

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    .line 217
    invoke-virtual {p2}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result p2

    .line 216
    invoke-virtual {p1, p2}, Lcom/chipsea/code/db/RemindWeightDBUtil;->findWeightRemindAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->endTimeInfos:Ljava/util/ArrayList;

    .line 218
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mHttpsBusiness:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p2, p1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateRemind(Ljava/util/ArrayList;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 50
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_remind_weight:I

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingWeightTip:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->setContentSubView(II)V

    .line 52
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initView()V

    return-void
.end method

.method public onOtherClick(Landroid/view/View;)V
    .registers 4

    .line 224
    sget v0, Lcom/leaone/btcontrol/main/R$string;->justOne:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 225
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item1:Landroid/widget/RelativeLayout;

    if-ne p1, v1, :cond_28

    const/4 p1, 0x0

    .line 226
    iput p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->timeId:I

    .line 227
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time1:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 228
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state1:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6e

    .line 229
    :cond_28
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item2:Landroid/widget/RelativeLayout;

    if-ne p1, v1, :cond_4a

    const/4 p1, 0x1

    .line 230
    iput p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->timeId:I

    .line 231
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 232
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6e

    .line 233
    :cond_4a
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->item3:Landroid/widget/RelativeLayout;

    if-ne p1, v1, :cond_6c

    const/4 p1, 0x2

    .line 234
    iput p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->timeId:I

    .line 235
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time3:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 236
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state3:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6e

    :cond_6c
    const-string p1, "00:00"

    .line 238
    :goto_6e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_7a

    .line 239
    sget v0, Lcom/leaone/btcontrol/main/R$string;->justOne:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 241
    :cond_7a
    invoke-direct {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->showTimeSelectDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 246
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onPause()V

    .line 247
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->closeTimeSelectDialog()V

    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 97
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onResume()V

    .line 99
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarmState()V

    return-void
.end method

.method public onTimeSelect(Ljava/lang/Object;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 282
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 283
    new-instance v0, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RemindeWeightTimeInfo;-><init>()V

    .line 284
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setAccount_id(I)V

    const/4 v1, 0x0

    .line 285
    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setRemind_time(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 286
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 287
    aget-object v2, p1, v1

    sget v3, Lcom/leaone/btcontrol/main/R$string;->justOne:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 288
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setOnce_open(I)V

    goto :goto_7c

    .line 289
    :cond_3b
    aget-object v2, p1, v1

    sget v3, Lcom/leaone/btcontrol/main/R$string;->everyDay:I

    invoke-virtual {p0, v3}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5f

    .line 290
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setMon_open(I)V

    .line 291
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setTue_open(I)V

    .line 292
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setWed_open(I)V

    .line 293
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setThu_open(I)V

    .line 294
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setFri_open(I)V

    .line 295
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setSat_open(I)V

    .line 296
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setSun_open(I)V

    goto :goto_7c

    .line 297
    :cond_5f
    aget-object p1, p1, v1

    sget v2, Lcom/leaone/btcontrol/main/R$string;->monToFri:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7c

    .line 298
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setMon_open(I)V

    .line 299
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setTue_open(I)V

    .line 300
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setWed_open(I)V

    .line 301
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setThu_open(I)V

    .line 302
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setFri_open(I)V

    .line 304
    :cond_7c
    :goto_7c
    iget p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->timeId:I

    if-eqz p1, :cond_bc

    if-eq p1, v1, :cond_a1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_86

    goto :goto_d6

    .line 318
    :cond_86
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->three:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setId(I)V

    .line 319
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->three:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 320
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time3:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state3:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch3:Lcom/chipsea/view/button/SwitchButton;

    invoke-direct {p0, v0, p1, v1, v2}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V

    goto :goto_d6

    .line 312
    :cond_a1
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->two:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setId(I)V

    .line 313
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->two:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 314
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time2:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state2:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch2:Lcom/chipsea/view/button/SwitchButton;

    invoke-direct {p0, v0, p1, v1, v2}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V

    goto :goto_d6

    .line 306
    :cond_bc
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->one:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setId(I)V

    .line 307
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->one:Lcom/chipsea/mode/RemindeWeightTimeInfo;

    .line 308
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->time1:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->state1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->mViewholder:Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity$Viewholder;->switch1:Lcom/chipsea/view/button/SwitchButton;

    invoke-direct {p0, v0, p1, v1, v2}, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->initAlarm(Lcom/chipsea/mode/RemindeWeightTimeInfo;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/chipsea/view/button/SwitchButton;)V

    .line 326
    :goto_d6
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/RemindWeightActivity;->remindWeightDBUtil:Lcom/chipsea/code/db/RemindWeightDBUtil;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/db/RemindWeightDBUtil;->modifyWeightRemind(Lcom/chipsea/mode/RemindeWeightTimeInfo;)I

    return-void
.end method
