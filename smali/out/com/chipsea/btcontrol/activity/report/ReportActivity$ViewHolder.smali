.class Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;
.super Ljava/lang/Object;
.source "ReportActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/report/ReportActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field back:Landroid/widget/ImageView;

.field date:Lcom/chipsea/view/text/CustomTextView;

.field delete:Landroid/widget/ImageView;

.field gridView:Landroid/widget/GridView;

.field left:Landroid/widget/ImageView;

.field name:Lcom/chipsea/view/text/CustomTextView;

.field right:Landroid/widget/ImageView;

.field scrollView:Landroid/widget/ScrollView;

.field share:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)V
    .registers 2

    .line 210
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/activity/report/ReportActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/report/ReportActivity;Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;)V
    .registers 3

    .line 210
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)V

    return-void
.end method
