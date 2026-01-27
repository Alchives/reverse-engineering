.class public Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;
.super Landroid/app/Dialog;
.source "NoWindowsDilog.java"


# instance fields
.field public connect:Landroid/widget/TextView;

.field public tipTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 25
    sget v0, Lcom/leaone/btcontrol/main/R$style;->mydialog:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 26
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$layout;->dilog_no_window:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 27
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->initView(Landroid/view/View;)V

    .line 28
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .registers 3

    .line 32
    sget v0, Lcom/leaone/btcontrol/main/R$id;->tip_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->tipTv:Landroid/widget/TextView;

    .line 33
    sget v0, Lcom/leaone/btcontrol/main/R$id;->connect_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;->connect:Landroid/widget/TextView;

    return-void
.end method
