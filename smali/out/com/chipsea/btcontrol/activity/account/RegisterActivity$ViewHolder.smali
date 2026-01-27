.class Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;
.super Ljava/lang/Object;
.source "RegisterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/account/RegisterActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field ensurePwd:Lcom/chipsea/view/edit/CustomEditText;

.field password:Lcom/chipsea/view/edit/CustomEditText;

.field phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

.field privacyCb:Landroid/widget/CheckBox;

.field privacyTv:Landroid/widget/TextView;

.field register:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/account/RegisterActivity;

.field yinsiCtv:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/account/RegisterActivity;)V
    .registers 2

    .line 192
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/account/RegisterActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/account/RegisterActivity;Lcom/chipsea/btcontrol/activity/account/RegisterActivity$1;)V
    .registers 3

    .line 192
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/account/RegisterActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/account/RegisterActivity;)V

    return-void
.end method
