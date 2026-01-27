.class Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$1;
.super Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;
.source "HistoryDataActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;)V
    .registers 2

    .line 83
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/report/HistoryDataActivity;

    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemOffsets(I)Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$Decoration;
    .registers 3

    .line 86
    new-instance p1, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;

    invoke-direct {p1}, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;-><init>()V

    const/16 v0, 0x10

    .line 87
    iput v0, p1, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;->bottom:I

    const-string v0, "#F0F0F0"

    .line 88
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p1, Lcom/chipsea/btcontrol/newversion/view/widget/UniversalItemDecoration$ColorDecoration;->decorationColor:I

    return-object p1
.end method
