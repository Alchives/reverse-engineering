.class Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;
.super Ljava/lang/Object;
.source "PwdChangDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/PwdChangDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field account:Lcom/chipsea/view/text/CustomTextView;

.field cancel:Landroid/widget/ImageView;

.field head:Lcom/chipsea/view/CircleImageView;

.field newPwd:Lcom/chipsea/view/edit/CustomEditText;

.field oldPwd:Lcom/chipsea/view/edit/CustomEditText;

.field sure:Lcom/chipsea/view/text/CustomTextView;

.field surePwd:Lcom/chipsea/view/edit/CustomEditText;

.field final synthetic this$0:Lcom/chipsea/view/dialog/PwdChangDialog;


# direct methods
.method private constructor <init>(Lcom/chipsea/view/dialog/PwdChangDialog;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;->this$0:Lcom/chipsea/view/dialog/PwdChangDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/view/dialog/PwdChangDialog;Lcom/chipsea/view/dialog/PwdChangDialog$1;)V
    .registers 3

    .line 31
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/PwdChangDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/PwdChangDialog;)V

    return-void
.end method
