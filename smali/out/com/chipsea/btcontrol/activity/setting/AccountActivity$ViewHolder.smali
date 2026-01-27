.class Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;
.super Ljava/lang/Object;
.source "AccountActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/setting/AccountActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field account:Lcom/chipsea/view/text/CustomTextView;

.field changePwdButotn:Landroid/widget/LinearLayout;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/setting/AccountActivity;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/setting/AccountActivity;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/setting/AccountActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/setting/AccountActivity;Lcom/chipsea/btcontrol/activity/setting/AccountActivity$1;)V
    .registers 3

    .line 25
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/setting/AccountActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/setting/AccountActivity;)V

    return-void
.end method
