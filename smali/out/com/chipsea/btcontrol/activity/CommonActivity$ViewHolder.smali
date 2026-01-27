.class public Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;
.super Ljava/lang/Object;
.source "CommonActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/CommonActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewHolder"
.end annotation


# instance fields
.field back:Landroid/widget/ImageView;

.field contentLinearLayout:Landroid/widget/LinearLayout;

.field parentView:Landroid/widget/LinearLayout;

.field rightText:Lcom/chipsea/view/text/CustomTextView;

.field public sildingFinishLayout:Lcom/chipsea/view/SildingFinishLayout;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/CommonActivity;

.field title:Lcom/chipsea/view/text/CustomTextView;

.field titleLayout:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Lcom/chipsea/btcontrol/activity/CommonActivity;)V
    .registers 2

    .line 46
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/CommonActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/CommonActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
