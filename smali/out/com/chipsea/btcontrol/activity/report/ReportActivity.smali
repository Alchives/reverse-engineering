.class public Lcom/chipsea/btcontrol/activity/report/ReportActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "ReportActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ReportActivity"


# instance fields
.field private crurrentF:Landroidx/fragment/app/Fragment;

.field private curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

.field private curRoleInfo:Lcom/chipsea/mode/RoleInfo;

.field private dataAdapter:Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;

.field private dataMap:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private httpsGetable:Z

.field private index:I

.field private mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

.field private mFragmentManager:Landroidx/fragment/app/FragmentManager;

.field private mFragments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

.field private roleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

.field private start:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 44
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    const/4 v0, 0x1

    .line 59
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->httpsGetable:Z

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)Lcom/chipsea/mode/RoleDataInfo;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    return-object p0
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/activity/report/ReportActivity;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/mode/RoleDataInfo;
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    return-object p1
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)J
    .registers 3

    .line 44
    iget-wide v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->start:J

    return-wide v0
.end method

.method static synthetic access$302(Lcom/chipsea/btcontrol/activity/report/ReportActivity;Z)Z
    .registers 2

    .line 44
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->httpsGetable:Z

    return p1
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)V
    .registers 1

    .line 44
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->update()V

    return-void
.end method

.method private initValue()V
    .registers 3

    .line 109
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-eqz v0, :cond_10

    .line 110
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/chipsea/code/engine/DataEngine;->findRole(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curRoleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 111
    :cond_10
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->getDataMap()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->dataMap:Ljava/util/List;

    .line 112
    new-instance v0, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->dataMap:Ljava/util/List;

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->dataAdapter:Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;

    .line 113
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->gridView:Landroid/widget/GridView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->dataAdapter:Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 114
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->name:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->date:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chipsea/code/util/TimeUtil;->formatReportDate(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initView()V
    .registers 4

    .line 119
    invoke-static {p0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->roleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    .line 120
    new-instance v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportActivity;Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    .line 121
    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_back:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->back:Landroid/widget/ImageView;

    .line 122
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_share:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->share:Landroid/widget/ImageView;

    .line 123
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_left:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->left:Landroid/widget/ImageView;

    .line 124
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_right:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->right:Landroid/widget/ImageView;

    .line 125
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_date:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->date:Lcom/chipsea/view/text/CustomTextView;

    .line 126
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_cur_name:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->name:Lcom/chipsea/view/text/CustomTextView;

    .line 127
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_delete:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->delete:Landroid/widget/ImageView;

    .line 128
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_scrollview:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->scrollView:Landroid/widget/ScrollView;

    .line 129
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_gridview:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/GridView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->gridView:Landroid/widget/GridView;

    .line 130
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->gridView:Landroid/widget/GridView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setFocusable(Z)V

    .line 132
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->delete:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->back:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->share:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->left:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->right:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->gridView:Landroid/widget/GridView;

    new-instance v2, Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;

    invoke-direct {v2, p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 153
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 154
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 155
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "DynamicFragment"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 157
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    .line 158
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragments:Ljava/util/ArrayList;

    .line 159
    new-instance v2, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;

    invoke-direct {v2}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;-><init>()V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragments:Ljava/util/ArrayList;

    new-instance v2, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;

    invoke-direct {v2}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;-><init>()V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_f7

    .line 162
    iput v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->index:I

    goto :goto_fa

    :cond_f7
    const/4 v0, 0x1

    .line 164
    iput v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->index:I

    .line 166
    :goto_fa
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragments:Ljava/util/ArrayList;

    iget v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->crurrentF:Landroidx/fragment/app/Fragment;

    .line 167
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 168
    sget v1, Lcom/leaone/btcontrol/main/R$id;->report_data_fragment:I

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->crurrentF:Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 169
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private onDataLast()V
    .registers 10

    .line 261
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->roleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    if-nez v0, :cond_43

    .line 262
    iget-boolean v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->httpsGetable:Z

    if-eqz v1, :cond_43

    const/4 v0, 0x0

    .line 263
    iput-boolean v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->httpsGetable:Z

    .line 264
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getTimestamp(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->start:J

    .line 265
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v3

    const/16 v4, 0xa

    const-wide/16 v5, 0x0

    iget-wide v7, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->start:J

    invoke-virtual/range {v2 .. v8}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->getRoleData(IIJJ)V

    .line 266
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    new-instance v1, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity$3;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void

    .line 298
    :cond_43
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 299
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->update()V

    return-void
.end method

.method private onDataNext()V
    .registers 4

    .line 304
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->roleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->findNextRoleDataByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 306
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportEarlyData:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->showToast(I)V

    return-void

    .line 309
    :cond_1a
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 310
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->update()V

    return-void
.end method

.method private update()V
    .registers 3

    .line 337
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->dataAdapter:Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;

    if-eqz v0, :cond_24

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v1, :cond_9

    goto :goto_24

    .line 339
    :cond_9
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->getDataMap()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/adapter/ReportDataAdapter;->update(Ljava/util/List;)V

    .line 340
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->switchContent()V

    .line 341
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->date:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chipsea/code/util/TimeUtil;->formatReportDate(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_24
    :goto_24
    return-void
.end method


# virtual methods
.method public getCurDataInfo()Lcom/chipsea/mode/RoleDataInfo;
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    return-object v0
.end method

.method public getCurRoleInfo()Lcom/chipsea/mode/RoleInfo;
    .registers 2

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curRoleInfo:Lcom/chipsea/mode/RoleInfo;

    return-object v0
.end method

.method public getDataMap()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 198
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-eqz v0, :cond_d

    .line 199
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1, v0, v2}, Lcom/chipsea/code/engine/DataEngine;->onRoleDateItem(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRoles()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->findRoleALL()Ljava/util/ArrayList;

    move-result-object v0

    .line 206
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curRoleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    const-wide/16 v0, 0x1f4

    .line 219
    invoke-static {v0, v1}, Lcom/chipsea/code/util/ScreenUtils;->isFastClick(J)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 222
    :cond_9
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->back:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_14

    .line 223
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->finish()V

    goto/16 :goto_99

    .line 224
    :cond_14
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->share:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_25

    .line 225
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {p1, p0, v0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->onShare(Landroid/app/Activity;Landroid/widget/ScrollView;)V

    goto/16 :goto_99

    .line 226
    :cond_25
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->left:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_34

    .line 227
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez p1, :cond_30

    return-void

    .line 229
    :cond_30
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->onDataLast()V

    goto :goto_99

    .line 230
    :cond_34
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->right:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_43

    .line 231
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez p1, :cond_3f

    return-void

    .line 233
    :cond_3f
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->onDataNext()V

    goto :goto_99

    .line 234
    :cond_43
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->delete:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_99

    .line 235
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez p1, :cond_4e

    return-void

    :cond_4e
    const-string p1, "yyyy-MM-dd HH:mm:ss"

    .line 237
    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->getCurrentTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chipsea/code/util/TimeUtil;->getGapDays(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x7

    cmp-long p1, v0, v2

    if-lez p1, :cond_6a

    .line 239
    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportUnDelete:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->showToast(I)V

    goto :goto_99

    .line 241
    :cond_6a
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    if-nez p1, :cond_8a

    .line 242
    new-instance p1, Lcom/chipsea/view/dialog/TipDialog;

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mHolder:Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$ViewHolder;->gridView:Landroid/widget/GridView;

    invoke-virtual {v0}, Landroid/widget/GridView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    mul-float v0, v0, v1

    float-to-int v0, v0

    const/4 v1, -0x2

    invoke-direct {p1, p0, v0, v1}, Lcom/chipsea/view/dialog/TipDialog;-><init>(Landroid/content/Context;II)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    .line 243
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportDeleteTip:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/dialog/TipDialog;->setText(I)V

    .line 246
    :cond_8a
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/TipDialog;->showDialog()V

    .line 247
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    new-instance v0, Lcom/chipsea/btcontrol/activity/report/ReportActivity$2;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity$2;-><init>(Lcom/chipsea/btcontrol/activity/report/ReportActivity;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/view/dialog/TipDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_99
    :goto_99
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 65
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 66
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_report:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->setContentView(I)V

    .line 67
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->initView()V

    .line 68
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->initValue()V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 73
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onDestroy()V

    .line 74
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    if-eqz v0, :cond_d

    .line 75
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/TipDialog;->dismiss()V

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    .line 78
    :cond_d
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragments:Ljava/util/ArrayList;

    if-eqz v0, :cond_2a

    const/4 v0, 0x0

    .line 79
    :goto_12
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2a

    .line 80
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragments:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/Fragment;

    if-eqz v1, :cond_27

    .line 82
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    :cond_27
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_2a
    return-void
.end method

.method protected onLeft()V
    .registers 3

    .line 316
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-wide/16 v0, 0x1f4

    .line 318
    invoke-static {v0, v1}, Lcom/chipsea/code/util/ScreenUtils;->isFastClick(J)Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    .line 321
    :cond_e
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->onDataNext()V

    return-void
.end method

.method protected onRight()V
    .registers 3

    .line 327
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-wide/16 v0, 0x1f4

    .line 329
    invoke-static {v0, v1}, Lcom/chipsea/code/util/ScreenUtils;->isFastClick(J)Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    .line 332
    :cond_e
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->onDataLast()V

    return-void
.end method

.method public switchContent()V
    .registers 4

    .line 178
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->curDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v0

    float-to-int v0, v0

    if-gtz v0, :cond_13

    .line 180
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragments:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    goto :goto_1c

    .line 182
    :cond_13
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragments:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    :goto_1c
    if-eqz v0, :cond_49

    .line 185
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    .line 186
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 187
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v2

    if-nez v2, :cond_3a

    .line 188
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->crurrentF:Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/main/R$id;->report_data_fragment:I

    .line 189
    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    goto :goto_47

    .line 191
    :cond_3a
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->crurrentF:Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 193
    :goto_47
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/report/ReportActivity;->crurrentF:Landroidx/fragment/app/Fragment;

    :cond_49
    return-void
.end method
