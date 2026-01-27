.class Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;
.super Ljava/lang/Object;
.source "SettingFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/SettingFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field otherTv:Landroid/widget/TextView;

.field settingList:Landroid/widget/ListView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

.field title:Landroid/widget/TextView;

.field titleLl:Landroid/widget/LinearLayout;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/SettingFragment;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/SettingFragment;Lcom/chipsea/btcontrol/fragment/SettingFragment$1;)V
    .registers 3

    .line 44
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/SettingFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/SettingFragment;)V

    return-void
.end method
