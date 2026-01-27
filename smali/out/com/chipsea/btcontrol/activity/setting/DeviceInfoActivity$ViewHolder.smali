.class Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field companyInfoList:Landroid/widget/ListView;

.field logo:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;)V
    .registers 3

    .line 94
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;)V

    return-void
.end method
