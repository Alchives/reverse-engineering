.class public Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "DeviceInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;
    }
.end annotation


# instance fields
.field private api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mPrefsUtil:Lcom/chipsea/code/business/ScaleParser;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;)Lcom/chipsea/code/business/ScaleParser;
    .registers 1

    .line 27
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mPrefsUtil:Lcom/chipsea/code/business/ScaleParser;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;Lcom/chipsea/mode/ProductInfo;Ljava/lang/String;)V
    .registers 3

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->setProductInfo(Lcom/chipsea/mode/ProductInfo;Ljava/lang/String;)V

    return-void
.end method

.method private getProduct()V
    .registers 4

    .line 55
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mPrefsUtil:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v1}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->getProductInfo(ILjava/lang/String;)V

    .line 56
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    new-instance v1, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 89
    invoke-static {p0}, Lcom/chipsea/code/util/NetWorkUtil;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 90
    invoke-direct {p0, v2, v2}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->setProductInfo(Lcom/chipsea/mode/ProductInfo;Ljava/lang/String;)V

    :cond_23
    return-void
.end method

.method private initView()V
    .registers 3

    .line 43
    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;

    .line 44
    sget v1, Lcom/leaone/btcontrol/main/R$id;->company_logo:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;->logo:Landroid/widget/ImageView;

    .line 45
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->company_info:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;->companyInfoList:Landroid/widget/ListView;

    .line 47
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->getProduct()V

    return-void
.end method

.method private setProductInfo(Lcom/chipsea/mode/ProductInfo;Ljava/lang/String;)V
    .registers 6

    if-nez p1, :cond_75

    .line 103
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mPrefsUtil:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {p1}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result p1

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mPrefsUtil:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->getProductMap()Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonProductInfo;

    if-eqz p1, :cond_49

    .line 105
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonProductInfo;->getLogo_path()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    goto :goto_49

    .line 108
    :cond_3c
    invoke-static {p0}, Lcom/chipsea/code/util/CacheUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/CacheUtil;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonProductInfo;->getLogo_path()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/CacheUtil;->getImageFromFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_53

    .line 106
    :cond_49
    :goto_49
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->device_info:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 110
    :goto_53
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;->logo:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    if-nez p1, :cond_62

    .line 112
    new-instance p1, Lcom/chipsea/mode/ProductInfo;

    invoke-direct {p1}, Lcom/chipsea/mode/ProductInfo;-><init>()V

    goto :goto_75

    .line 114
    :cond_62
    invoke-static {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v0

    if-eqz v0, :cond_71

    .line 115
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonProductInfo;->getZh()Lcom/chipsea/mode/ProductInfo;

    move-result-object p1

    goto :goto_75

    .line 117
    :cond_71
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonProductInfo;->getEn()Lcom/chipsea/mode/ProductInfo;

    move-result-object p1

    .line 121
    :cond_75
    :goto_75
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;->companyInfoList:Landroid/widget/ListView;

    new-instance v1, Lcom/chipsea/btcontrol/adapter/ProductInfoAdapter;

    invoke-direct {v1, p0, p1}, Lcom/chipsea/btcontrol/adapter/ProductInfoAdapter;-><init>(Landroid/content/Context;Lcom/chipsea/mode/ProductInfo;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    if-eqz p2, :cond_8c

    .line 124
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$ViewHolder;->logo:Landroid/widget/ImageView;

    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->device_info:I

    invoke-static {p1, p2, v0}, Lcom/chipsea/code/business/ImageBusiness;->setProduct(Landroid/widget/ImageView;Ljava/lang/String;I)V

    :cond_8c
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 35
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 36
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_device_info:I

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingDeviceInfo:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->setContentSubView(ILjava/lang/String;)V

    .line 37
    invoke-static {p0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->mPrefsUtil:Lcom/chipsea/code/business/ScaleParser;

    .line 38
    new-instance p1, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {p1, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->api:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 39
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->initView()V

    return-void
.end method
