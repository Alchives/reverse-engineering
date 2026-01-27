.class Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;
.super Ljava/lang/Object;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/account/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field forgetPasswod:Lcom/chipsea/view/text/CustomTextView;

.field login:Lcom/chipsea/view/text/CustomTextView;

.field password:Lcom/chipsea/view/edit/CustomEditText;

.field phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

.field register:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/account/LoginActivity;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/account/LoginActivity;)V
    .registers 2

    .line 143
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/account/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/account/LoginActivity;Lcom/chipsea/btcontrol/activity/account/LoginActivity$1;)V
    .registers 3

    .line 143
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/account/LoginActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/account/LoginActivity;)V

    return-void
.end method
