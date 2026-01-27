.class Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;
.super Lcom/chipsea/view/complexlistview/BaseHolder;
.source "HistoryDataAdpter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HistoryDataViewHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chipsea/view/complexlistview/BaseHolder<",
        "Lcom/chipsea/mode/RoleDataInfo;",
        ">;"
    }
.end annotation


# instance fields
.field date:Landroid/widget/TextView;

.field deleteButton:Landroid/widget/ImageView;

.field swipeItemLayout:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

.field tagImg:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

.field time:Lcom/chipsea/view/text/CustomTextView;

.field weightItem:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;Landroid/view/View;)V
    .registers 5

    .line 308
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    .line 309
    invoke-direct {p0, p2}, Lcom/chipsea/view/complexlistview/BaseHolder;-><init>(Landroid/view/View;)V

    .line 310
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    sget p2, Lcom/leaone/btcontrol/main/R$id;->item_history_data_date:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->date:Landroid/widget/TextView;

    .line 311
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    sget p2, Lcom/leaone/btcontrol/main/R$id;->weight_item_tv:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->weightItem:Landroid/widget/TextView;

    .line 312
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    sget p2, Lcom/leaone/btcontrol/main/R$id;->item_history_data_time:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->time:Lcom/chipsea/view/text/CustomTextView;

    .line 313
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    sget p2, Lcom/leaone/btcontrol/main/R$id;->item_history_tag_img:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->tagImg:Landroid/widget/ImageView;

    .line 314
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    sget p2, Lcom/leaone/btcontrol/main/R$id;->item_swipe_delete:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->deleteButton:Landroid/widget/ImageView;

    .line 315
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    sget p2, Lcom/leaone/btcontrol/main/R$id;->swipe_view:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->swipeItemLayout:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    .line 316
    invoke-static {}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->create()Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->swipeItemLayout:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->addBGASwipeItemLayout(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V

    .line 317
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->date:Landroid/widget/TextView;

    const/4 v1, 0x0

    aput-object v0, p2, v1

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->weightItem:Landroid/widget/TextView;

    const/4 v1, 0x1

    aput-object v0, p2, v1

    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setTextTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    return-void
.end method

.method public constructor <init>(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;Landroid/view/ViewGroup;)V
    .registers 6

    .line 305
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$layout;->item_history_data:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;Lcom/chipsea/mode/RoleDataInfo;I)V
    .registers 3

    .line 296
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->onDelete(Lcom/chipsea/mode/RoleDataInfo;I)V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 2

    .line 296
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->expandTag(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method

.method private expandTag(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 3

    .line 365
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->isExpanded()Z

    move-result p1

    if-eqz p1, :cond_e

    .line 366
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->tagImg:Landroid/widget/ImageView;

    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->history_up:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_15

    .line 368
    :cond_e
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->tagImg:Landroid/widget/ImageView;

    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->history_down:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_15
    return-void
.end method

.method private onDelete(Lcom/chipsea/mode/RoleDataInfo;I)V
    .registers 8

    .line 380
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$500(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 381
    :cond_d
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$500(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 382
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->isExpanded()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 383
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$500(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 385
    :cond_25
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$600(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;Lcom/chipsea/mode/RoleDataInfo;)V

    .line 386
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    const/4 p2, 0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_4c

    .line 387
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$100(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/code/db/RoleDataDBUtil;->removeRoleData(JLjava/lang/String;)I

    goto :goto_5c

    .line 389
    :cond_4c
    invoke-virtual {p1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setIsdelete(I)V

    .line 390
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$100(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->modifyRoleDataByTime(Lcom/chipsea/mode/RoleDataInfo;)I

    .line 392
    :goto_5c
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chipsea/code/engine/DataEngine;->parseDeleteRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 394
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {v0}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$700(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    move-result-object v0

    new-array p2, p2, [J

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v2

    aput-wide v2, p2, v1

    invoke-virtual {v0, p2}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->deleteRoleData([J)V

    .line 396
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->notifyDataSetChanged()V

    return-void
.end method


# virtual methods
.method public refreshData(Lcom/chipsea/mode/RoleDataInfo;I)V
    .registers 10

    .line 322
    invoke-super {p0, p1, p2}, Lcom/chipsea/view/complexlistview/BaseHolder;->refreshData(Ljava/lang/Object;I)V

    .line 323
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v0

    .line 325
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {v1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$002(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;I)I

    const-string v1, " "

    .line 326
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 327
    iget-object v3, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {v3}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$100(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget-object v3, v3, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    const-string v4, "zh_CN"

    .line 330
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "-"

    const/4 v5, 0x0

    const-string v6, "/"

    if-nez v3, :cond_5f

    .line 331
    aget-object v2, v2, v5

    invoke-virtual {v2, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 332
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x1

    aget-object v4, v2, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x2

    aget-object v4, v2, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v2, v2, v5

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_65

    .line 334
    :cond_5f
    aget-object v2, v2, v5

    invoke-virtual {v2, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 337
    :goto_65
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;

    invoke-static {v4}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;->access$100(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter;)Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/leaone/btcontrol/main/R$string;->timeName:I

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    const-string v3, "HH:mm"

    .line 338
    invoke-static {v0, v2, v3}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 339
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->date:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->time:Lcom/chipsea/view/text/CustomTextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    .line 343
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 344
    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->weightItem:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 346
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->expandTag(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 347
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->deleteButton:Landroid/widget/ImageView;

    new-instance v1, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$1;-><init>(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;Lcom/chipsea/mode/RoleDataInfo;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 354
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->swipeItemLayout:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    new-instance v1, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder$2;-><init>(Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;Lcom/chipsea/mode/RoleDataInfo;I)V

    invoke-virtual {v0, v1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic refreshData(Ljava/lang/Object;I)V
    .registers 3

    .line 296
    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/HistoryDataAdpter$HistoryDataViewHolder;->refreshData(Lcom/chipsea/mode/RoleDataInfo;I)V

    return-void
.end method
