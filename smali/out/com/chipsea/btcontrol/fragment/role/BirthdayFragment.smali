.class public Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;
.super Landroidx/fragment/app/Fragment;
.source "BirthdayFragment.java"

# interfaces
.implements Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;
    }
.end annotation


# static fields
.field private static day:Ljava/lang/String;

.field private static month:Ljava/lang/String;

.field private static year:Ljava/lang/String;


# instance fields
.field private dateAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

.field private mParentView:Landroid/view/View;

.field private mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

.field private monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method public static getDate()Ljava/lang/String;
    .registers 4

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->year:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    .line 55
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0xa

    if-ge v2, v3, :cond_39

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    .line 56
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3b

    :cond_39
    sget-object v2, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    :goto_3b
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->day:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private initRootView()V
    .registers 7

    const-string v0, "2000"

    .line 62
    sput-object v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->year:Ljava/lang/String;

    const-string v0, "06"

    .line 63
    sput-object v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    const-string v0, "07"

    .line 64
    sput-object v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->day:Ljava/lang/String;

    .line 65
    new-instance v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    .line 67
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->birthday_year:I

    .line 68
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->yearView:Lcom/chipsea/view/wheel/WheelView;

    .line 69
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    const/16 v2, 0x76c

    const/16 v3, 0x834

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 v1, 0x5

    .line 70
    invoke-virtual {v0, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->yearView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v3, 0x64

    invoke-direct {p0, v0, v2, v3}, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 72
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->yearView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    .line 75
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mParentView:Landroid/view/View;

    sget v3, Lcom/leaone/btcontrol/main/R$id;->birthday_month:I

    .line 76
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/chipsea/view/wheel/WheelView;

    iput-object v2, v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->monthView:Lcom/chipsea/view/wheel/WheelView;

    .line 77
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    const/4 v3, 0x1

    const/16 v4, 0xc

    invoke-direct {v0, v2, v3, v4}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    .line 78
    invoke-virtual {v0, v3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 79
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->monthView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    invoke-direct {p0, v0, v2, v1}, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 80
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->monthView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->birthday_day:I

    .line 84
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->dateView:Lcom/chipsea/view/wheel/WheelView;

    .line 85
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->year:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "-"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    .line 87
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0xa

    if-ge v4, v5, :cond_b3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_b5

    :cond_b3
    sget-object v4, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    :goto_b5
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "-01"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 86
    invoke-static {v2}, Lcom/chipsea/code/util/TimeUtil;->getDaysWithDate(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v3, v2}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->dateAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 v1, 0x3

    .line 89
    invoke-virtual {v0, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 90
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->dateView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->dateAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v2, 0xb

    invoke-direct {p0, v0, v1, v2}, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 91
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->dateView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 106
    invoke-virtual {p1, v0}, Lcom/chipsea/view/wheel/WheelView;->setBackgroundColor(I)V

    .line 107
    invoke-virtual {p1, p2}, Lcom/chipsea/view/wheel/WheelView;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 109
    invoke-virtual {p1, p3}, Lcom/chipsea/view/wheel/WheelView;->setSelection(I)V

    const/4 p1, -0x1

    const-string v0, "#A0ffffff"

    .line 110
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, p3, p1, v0}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 41
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_birthday:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mParentView:Landroid/view/View;

    .line 42
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    .line 43
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->initRootView()V

    .line 44
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mParentView:Landroid/view/View;

    return-object p1
.end method

.method public onItemSelected(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/view/View;IJ)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/view/wheel/TosAdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 116
    iget-object p4, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->yearView:Lcom/chipsea/view/wheel/WheelView;

    const-string p5, "-01"

    const-string v0, "0"

    const/16 v1, 0xa

    const-string v2, "-"

    const-string v3, "#A0ffffff"

    const/4 v4, -0x1

    if-ne p1, p4, :cond_70

    .line 117
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    invoke-virtual {p1, p3, v4, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 118
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 p3, 0x5

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 119
    check-cast p2, Landroid/widget/TextView;

    .line 120
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->year:Ljava/lang/String;

    .line 121
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->dateAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->year:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object p3, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    .line 122
    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    if-ge p3, v1, :cond_59

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    sget-object p4, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_5b

    :cond_59
    sget-object p3, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    :goto_5b
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 121
    invoke-static {p2}, Lcom/chipsea/code/util/TimeUtil;->getDaysWithDate(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setDateRanger(I)V

    goto/16 :goto_f5

    .line 124
    :cond_70
    iget-object p4, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->monthView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_d4

    .line 125
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    invoke-virtual {p1, p3, v4, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 126
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 127
    check-cast p2, Landroid/widget/TextView;

    .line 128
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    .line 129
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->dateAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->year:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object p3, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    .line 130
    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    if-ge p3, v1, :cond_be

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    sget-object p4, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_c0

    :cond_be
    sget-object p3, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->month:Ljava/lang/String;

    :goto_c0
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 129
    invoke-static {p2}, Lcom/chipsea/code/util/TimeUtil;->getDaysWithDate(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setDateRanger(I)V

    goto :goto_f5

    .line 132
    :cond_d4
    iget-object p4, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->dateView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_f5

    .line 133
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->dateAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    invoke-virtual {p1, p3, v4, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 134
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->dateAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 p3, 0x3

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 135
    check-cast p2, Landroid/widget/TextView;

    .line 136
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;->day:Ljava/lang/String;

    :cond_f5
    :goto_f5
    return-void
.end method

.method public onNothingSelected(Lcom/chipsea/view/wheel/TosAdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/view/wheel/TosAdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
