.class public Lcom/chipsea/btcontrol/activity/TrendActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "TrendActivity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 15
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 16
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_trend:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/TrendActivity;->setContentView(I)V

    return-void
.end method
