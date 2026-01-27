.class Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;
.super Ljava/lang/Object;
.source "ForgetPwdActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field getVerificationCode:Lcom/chipsea/view/text/CustomTextView;

.field password:Lcom/chipsea/view/edit/CustomEditText;

.field phoneNumber:Lcom/chipsea/view/edit/CustomEditText;

.field submit:Lcom/chipsea/view/text/CustomTextView;

.field surePassword:Lcom/chipsea/view/edit/CustomEditText;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;

.field verificationCode:Lcom/chipsea/view/edit/CustomEditText;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;)V
    .registers 2

    .line 152
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$1;)V
    .registers 3

    .line 152
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/account/ForgetPwdActivity;)V

    return-void
.end method
