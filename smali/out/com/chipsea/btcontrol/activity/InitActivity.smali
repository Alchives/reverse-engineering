.class public Lcom/chipsea/btcontrol/activity/InitActivity;
.super Landroid/app/Activity;
.source "InitActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "InitActivity"

.field private static final TIME_OUT:I = 0x7d0


# instance fields
.field private boot:Landroid/widget/ImageView;

.field private isKeyBack:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/activity/InitActivity;)Z
    .registers 1

    .line 31
    iget-boolean p0, p0, Lcom/chipsea/btcontrol/activity/InitActivity;->isKeyBack:Z

    return p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/InitActivity;Z)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/InitActivity;->toActivity(Z)V

    return-void
.end method

.method private init()V
    .registers 1

    .line 192
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/InitActivity;->setBootImage()V

    return-void
.end method

.method private setBootImage()V
    .registers 6

    .line 85
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isBluetoothBounded()Z

    move-result v0

    if-eqz v0, :cond_87

    .line 86
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getProductMap()Ljava/util/Map;

    move-result-object v0

    const-string v1, "/"

    const-string v2, ""

    if-eqz v0, :cond_61

    .line 89
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 90
    invoke-static {p0}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/json/JsonProductInfo;

    if-eqz v0, :cond_61

    .line 92
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cbootimg-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonProductInfo;->getCompany_id()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 93
    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getScreenMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_62

    :cond_61
    move-object v0, v2

    .line 96
    :goto_62
    invoke-static {p0}, Lcom/chipsea/code/util/NetWorkUtil;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_70

    .line 98
    new-instance v3, Lcom/chipsea/code/business/ImageBusiness;

    invoke-direct {v3, p0}, Lcom/chipsea/code/business/ImageBusiness;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v0}, Lcom/chipsea/code/business/ImageBusiness;->getImage(Ljava/lang/String;)V

    .line 100
    :cond_70
    invoke-static {p0}, Lcom/chipsea/code/util/CacheUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/CacheUtil;

    move-result-object v3

    .line 102
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/chipsea/code/util/CacheUtil;->getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_88

    .line 104
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/chipsea/code/util/CacheUtil;->getImageFromFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_88

    :cond_87
    const/4 v4, 0x0

    :cond_88
    :goto_88
    if-eqz v4, :cond_9f

    .line 108
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/InitActivity;->boot:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 109
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/chipsea/btcontrol/activity/InitActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/InitActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/InitActivity;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_a3

    :cond_9f
    const/4 v0, 0x0

    .line 118
    invoke-direct {p0, v0}, Lcom/chipsea/btcontrol/activity/InitActivity;->toActivity(Z)V

    :goto_a3
    return-void
.end method

.method private toActivity(Z)V
    .registers 5

    .line 164
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    .line 166
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 171
    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 172
    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->hasMainRole()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 173
    const-class v0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-virtual {v1, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    goto :goto_26

    .line 175
    :cond_1b
    const-class v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;

    invoke-virtual {v1, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    goto :goto_26

    .line 178
    :cond_21
    const-class v0, Lcom/chipsea/btcontrol/activity/account/LogonActivity;

    invoke-virtual {v1, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 181
    :goto_26
    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/InitActivity;->startActivity(Landroid/content/Intent;)V

    .line 182
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/InitActivity;->finish()V

    if-eqz p1, :cond_35

    .line 184
    sget p1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/InitActivity;->overridePendingTransition(II)V

    :cond_35
    return-void
.end method


# virtual methods
.method public initBoot()V
    .registers 4

    const-string v0, "/leaone/download/"

    .line 65
    invoke-static {v0}, Lcom/chipsea/code/util/FileUtil;->isFileExist(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 66
    sget-object v1, Lcom/chipsea/btcontrol/activity/InitActivity;->TAG:Ljava/lang/String;

    const-string v2, "\u76ee\u5f55\u4e0d\u5b58\u5728,\u51c6\u5907\u521b\u5efa..."

    invoke-static {v1, v2}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-static {v0}, Lcom/chipsea/code/util/FileUtil;->createSDDir(Ljava/lang/String;)Ljava/lang/String;

    :cond_12
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 39
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 40
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_init:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/InitActivity;->setContentView(I)V

    .line 41
    sget p1, Lcom/leaone/btcontrol/main/R$id;->boot_img:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/InitActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/InitActivity;->boot:Landroid/widget/ImageView;

    .line 43
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/InitActivity;->initBoot()V

    .line 44
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p1

    if-eqz p1, :cond_30

    .line 46
    invoke-static {p0}, Lcom/chipsea/btcontrol/newversion/utils/Account;->getInstance(Landroid/content/Context;)Lcom/chipsea/btcontrol/newversion/utils/Account;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/newversion/utils/Account;->isCurrentAccountDataLoaded()Z

    move-result p1

    if-eqz p1, :cond_30

    .line 49
    invoke-static {p0}, Lcom/chipsea/code/business/SyncBusiness;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/SyncBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/business/SyncBusiness;->syncRoleData()V

    :cond_30
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-ne p1, v0, :cond_b

    const/4 p1, 0x1

    .line 125
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/activity/InitActivity;->isKeyBack:Z

    const/4 p2, 0x0

    .line 126
    invoke-static {p2}, Ljava/lang/System;->exit(I)V

    return p1

    .line 129
    :cond_b
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .registers 1

    .line 134
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 135
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/InitActivity;->init()V

    return-void
.end method
