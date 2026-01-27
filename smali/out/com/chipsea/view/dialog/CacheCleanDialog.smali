.class public Lcom/chipsea/view/dialog/CacheCleanDialog;
.super Landroid/widget/PopupWindow;
.source "CacheCleanDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;
    }
.end annotation


# static fields
.field private static max:I = 0x5


# instance fields
.field handler:Landroid/os/Handler;

.field private index:I

.field private mContext:Landroid/content/Context;

.field private ok:Landroid/widget/ImageView;

.field private pointLayout:Landroid/widget/LinearLayout;

.field private pointList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private timer:Ljava/util/Timer;

.field private tip:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 32
    invoke-direct {p0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 59
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->timer:Ljava/util/Timer;

    const/4 v0, 0x0

    .line 60
    iput v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->index:I

    .line 62
    new-instance v1, Landroid/os/Handler;

    new-instance v2, Lcom/chipsea/view/dialog/CacheCleanDialog$2;

    invoke-direct {v2, p0}, Lcom/chipsea/view/dialog/CacheCleanDialog$2;-><init>(Lcom/chipsea/view/dialog/CacheCleanDialog;)V

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->handler:Landroid/os/Handler;

    .line 33
    iput-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->mContext:Landroid/content/Context;

    .line 34
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v1, Lcom/leaone/btcontrol/view_library/R$layout;->item_clean_dialog:I

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 36
    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->setContentView(Landroid/view/View;)V

    const/4 v1, -0x1

    .line 37
    invoke-virtual {p0, v1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->setWidth(I)V

    .line 38
    invoke-virtual {p0, v1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->setHeight(I)V

    .line 39
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v1}, Lcom/chipsea/view/dialog/CacheCleanDialog;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x1

    .line 40
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->setOutsideTouchable(Z)V

    .line 41
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->setFocusable(Z)V

    .line 42
    new-instance v0, Lcom/chipsea/view/dialog/CacheCleanDialog$1;

    invoke-direct {v0, p0}, Lcom/chipsea/view/dialog/CacheCleanDialog$1;-><init>(Lcom/chipsea/view/dialog/CacheCleanDialog;)V

    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointList:Ljava/util/List;

    .line 49
    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->clean_ok:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->ok:Landroid/widget/ImageView;

    .line 50
    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->clean_tip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->tip:Lcom/chipsea/view/text/CustomTextView;

    .line 51
    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->clean_point_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointLayout:Landroid/widget/LinearLayout;

    .line 52
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointList:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->clean_point1:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointList:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->clean_point2:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointList:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->clean_point3:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointList:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->clean_point4:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    iget-object p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->tip:Lcom/chipsea/view/text/CustomTextView;

    sget v0, Lcom/leaone/btcontrol/view_library/R$string;->cleaning:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/view/dialog/CacheCleanDialog;)Ljava/util/Timer;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->timer:Ljava/util/Timer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/view/dialog/CacheCleanDialog;)Landroid/widget/LinearLayout;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/view/dialog/CacheCleanDialog;)Landroid/widget/ImageView;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->ok:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/view/dialog/CacheCleanDialog;)Lcom/chipsea/view/text/CustomTextView;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->tip:Lcom/chipsea/view/text/CustomTextView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/view/dialog/CacheCleanDialog;)Ljava/util/List;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chipsea/view/dialog/CacheCleanDialog;)I
    .registers 1

    .line 23
    iget p0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->index:I

    return p0
.end method

.method static synthetic access$502(Lcom/chipsea/view/dialog/CacheCleanDialog;I)I
    .registers 2

    .line 23
    iput p1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->index:I

    return p1
.end method

.method static synthetic access$508(Lcom/chipsea/view/dialog/CacheCleanDialog;)I
    .registers 3

    .line 23
    iget v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->index:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->index:I

    return v0
.end method

.method static synthetic access$600()I
    .registers 1

    .line 23
    sget v0, Lcom/chipsea/view/dialog/CacheCleanDialog;->max:I

    return v0
.end method

.method static synthetic access$610()I
    .registers 2

    .line 23
    sget v0, Lcom/chipsea/view/dialog/CacheCleanDialog;->max:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Lcom/chipsea/view/dialog/CacheCleanDialog;->max:I

    return v0
.end method


# virtual methods
.method public start()V
    .registers 5

    const/4 v0, 0x0

    .line 93
    iput v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->index:I

    const/4 v1, 0x5

    .line 94
    sput v1, Lcom/chipsea/view/dialog/CacheCleanDialog;->max:I

    .line 95
    iget-object v1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$drawable;->clean_round_box_on:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 96
    iget-object v1, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->pointLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 97
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->ok:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 98
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->timer:Ljava/util/Timer;

    new-instance v1, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;

    invoke-direct {v1, p0}, Lcom/chipsea/view/dialog/CacheCleanDialog$CleanTask;-><init>(Lcom/chipsea/view/dialog/CacheCleanDialog;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method public stop()V
    .registers 2

    .line 102
    iget-object v0, p0, Lcom/chipsea/view/dialog/CacheCleanDialog;->timer:Ljava/util/Timer;

    if-eqz v0, :cond_7

    .line 103
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 104
    :cond_7
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/CacheCleanDialog;->dismiss()V

    return-void
.end method
