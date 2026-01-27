.class Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;
.super Ljava/lang/Object;
.source "ReportDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field back:Landroid/widget/ImageView;

.field bg:Landroid/widget/ImageView;

.field contentLinearLayout:Landroid/widget/LinearLayout;

.field detail:Landroidx/viewpager/widget/ViewPager;

.field point1:Landroid/widget/TextView;

.field point10:Landroid/widget/TextView;

.field point2:Landroid/widget/TextView;

.field point3:Landroid/widget/TextView;

.field point4:Landroid/widget/TextView;

.field point5:Landroid/widget/TextView;

.field point6:Landroid/widget/TextView;

.field point7:Landroid/widget/TextView;

.field point8:Landroid/widget/TextView;

.field point9:Landroid/widget/TextView;

.field sildingFinishLayout:Lcom/chipsea/view/SildingFinishLayout;

.field tag:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

.field title:Lcom/chipsea/view/text/CustomTextView;

.field unit:Lcom/chipsea/view/text/CustomTextView;

.field value:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$1;)V
    .registers 3

    .line 54
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportDetailActivity;)V

    return-void
.end method
