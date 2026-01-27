.class public Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "FamilyMemberActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lcom/chipsea/code/listener/ApiImplListener;
.implements Lcom/chipsea/code/listener/OnChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;
    }
.end annotation


# static fields
.field private static final FLAG_ABLUM:I = 0x0

.field public static final FLAG_ABLUM_NAME:Ljava/lang/String; = "ablum"

.field private static final FLAG_PHOTO:I = 0x1

.field public static final FLAG_PHOTO_NAME:Ljava/lang/String; = "photo"

.field public static final FLAG_PICTURE_INTENT:Ljava/lang/String; = "picture"

.field private static final FLAG_RESULT:I = 0x2

.field private static final FLAG_ROLE:I = 0x3

.field private static final TAG:Ljava/lang/String; = "FamilyMemberActivity"


# instance fields
.field private imageUri:Landroid/net/Uri;

.field private mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

.field private mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mCurInfo:Lcom/chipsea/mode/RoleInfo;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

.field private mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

.field private mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

.field private mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

.field private mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 48
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;-><init>()V

    .line 174
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    const-string v2, "tmp_image.jpg"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->imageUri:Landroid/net/Uri;

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/STWeightSelectDialog;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->upLoadRole(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/HeightSelectDialog;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/mode/RoleInfo;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/DateSelectDialog;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/NickNameDialog;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/HeadPhotoDialog;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    return-object p0
.end method

.method private cancel()V
    .registers 2

    .line 353
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    if-eqz v0, :cond_7

    .line 354
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->dismiss()V

    .line 356
    :cond_7
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    if-eqz v0, :cond_e

    .line 357
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/NickNameDialog;->dismiss()V

    .line 359
    :cond_e
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    if-eqz v0, :cond_15

    .line 360
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/DateSelectDialog;->dismiss()V

    .line 362
    :cond_15
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    if-eqz v0, :cond_1c

    .line 363
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/HeightSelectDialog;->dismiss()V

    .line 365
    :cond_1c
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->closeLoadDialog()V

    return-void
.end method

.method private closeLoadDialog()V
    .registers 2

    .line 379
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_7

    .line 380
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->dismiss()V

    :cond_7
    return-void
.end method

.method public static getBitmapFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Landroid/graphics/Bitmap;
    .registers 2

    .line 255
    :try_start_0
    invoke-static {p1, p0}, Landroid/provider/MediaStore$Images$Media;->getBitmap(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 259
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private initValue()V
    .registers 3

    .line 96
    new-instance v0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;-><init>(Landroid/content/Context;Lcom/chipsea/mode/RoleInfo;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;->aboutList:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 98
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->setOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V

    .line 99
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 100
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 101
    invoke-static {p0}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    return-void
.end method

.method private initView()V
    .registers 3

    .line 105
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 106
    new-instance v0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    .line 107
    sget v1, Lcom/leaone/btcontrol/main/R$id;->about_me_listview:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;->aboutList:Landroid/widget/ListView;

    .line 108
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;->aboutList:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 109
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;->aboutList:Landroid/widget/ListView;

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->setTouchView(Landroid/view/View;)V

    return-void
.end method

.method private onDateSelectDialog()V
    .registers 5

    const/4 v0, 0x0

    .line 293
    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    .line 294
    new-instance v0, Lcom/chipsea/view/dialog/DateSelectDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/chipsea/view/dialog/DateSelectDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    .line 295
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;->aboutList:Landroid/widget/ListView;

    const/16 v2, 0x50

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/chipsea/view/dialog/DateSelectDialog;->showAtLocation(Landroid/view/View;III)V

    .line 296
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    new-instance v1, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$3;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$3;-><init>(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/DateSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onHeadPhotoDialog()V
    .registers 4

    .line 325
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    if-nez v0, :cond_1b

    .line 326
    new-instance v0, Lcom/chipsea/view/dialog/HeadPhotoDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;->aboutList:Landroid/widget/ListView;

    .line 327
    invoke-virtual {v1}, Landroid/widget/ListView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-direct {v0, p0, v1, v2}, Lcom/chipsea/view/dialog/HeadPhotoDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    .line 330
    :cond_1b
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->showDialog()V

    .line 331
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    new-instance v1, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$5;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$5;-><init>(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onHeightSelectDialog()V
    .registers 5

    .line 266
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getLengthUnit()I

    move-result v0

    const/4 v1, 0x0

    .line 268
    iput-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    const/4 v1, 0x0

    const/16 v2, 0x578

    if-ne v0, v2, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 274
    :goto_11
    new-instance v2, Lcom/chipsea/view/dialog/HeightSelectDialog;

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    invoke-direct {v2, p0, v3, v0}, Lcom/chipsea/view/dialog/HeightSelectDialog;-><init>(Landroid/content/Context;II)V

    iput-object v2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    .line 275
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;->aboutList:Landroid/widget/ListView;

    const/16 v3, 0x50

    invoke-virtual {v2, v0, v3, v1, v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->showAtLocation(Landroid/view/View;III)V

    .line 277
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    new-instance v1, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$2;-><init>(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onNickNameDialog()V
    .registers 4

    .line 307
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    if-nez v0, :cond_1b

    .line 308
    new-instance v0, Lcom/chipsea/view/dialog/NickNameDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;->aboutList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-direct {v0, p0, v1, v2}, Lcom/chipsea/view/dialog/NickNameDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    .line 311
    :cond_1b
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/NickNameDialog;->setText(Ljava/lang/String;)V

    .line 312
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/NickNameDialog;->showDialog()V

    .line 313
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    new-instance v1, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$4;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$4;-><init>(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/NickNameDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onSTWeightSelectDialog()V
    .registers 5

    .line 151
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v1

    const-string v2, ""

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    .line 152
    new-instance v1, Lcom/chipsea/view/dialog/STWeightSelectDialog;

    sget v2, Lcom/chipsea/view/dialog/STWeightSelectDialog;->MODE_EDIT_TARGET_WEIGHT:I

    iget-object v3, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1, p0, v0, v2, v3}, Lcom/chipsea/view/dialog/STWeightSelectDialog;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/chipsea/mode/RoleInfo;)V

    iput-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    .line 153
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$ViewHolder;->aboutList:Landroid/widget/ListView;

    const/16 v2, 0x50

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->showAtLocation(Landroid/view/View;III)V

    .line 155
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    new-instance v1, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onWeightGoal()V
    .registers 4

    .line 167
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 168
    sget-object v1, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const/4 v1, 0x3

    .line 169
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 170
    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->overridePendingTransition(II)V

    return-void
.end method

.method private show(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 349
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private upLoadRole(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 144
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    if-eqz v0, :cond_9

    .line 145
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    .line 146
    :cond_9
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateRole(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public OnChanged(Landroid/view/View;I)V
    .registers 5

    .line 370
    sget-object p1, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "sex"

    const/4 v0, 0x1

    if-ne p2, v0, :cond_23

    const-string p2, "\u7537"

    .line 372
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->upLoadRole(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    :cond_23
    const-string p2, "\u5973"

    .line 374
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->upLoadRole(Ljava/lang/String;Ljava/lang/String;)V

    :goto_28
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    .line 179
    invoke-super {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_a1

    const-string p2, "tmp_image.jpg"

    const-string v0, "picture"

    const/4 v1, 0x2

    if-eqz p1, :cond_6e

    const/4 v2, 0x1

    if-eq p1, v2, :cond_58

    if-eq p1, v1, :cond_2a

    const/4 p2, 0x3

    if-eq p1, p2, :cond_17

    goto/16 :goto_a1

    .line 232
    :cond_17
    sget-object p1, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    .line 233
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    .line 234
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    if-eqz p2, :cond_a1

    .line 235
    invoke-virtual {p2, p1}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->updata(Lcom/chipsea/mode/RoleInfo;)V

    goto/16 :goto_a1

    .line 225
    :cond_2a
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->imageUri:Landroid/net/Uri;

    if-eqz p1, :cond_a1

    .line 226
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    .line 227
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object p3, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p3}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateIcon(ILjava/lang/String;)V

    goto :goto_a1

    .line 189
    :cond_58
    sget-object p1, Lcom/chipsea/code/util/FileUtil;->uri:Landroid/net/Uri;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->imageUri:Landroid/net/Uri;

    if-eqz p1, :cond_a1

    .line 191
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/chipsea/btcontrol/activity/CropImageActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "photo"

    .line 193
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 194
    invoke-virtual {p0, p1, v1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_a1

    :cond_6e
    if-eqz p3, :cond_a1

    .line 203
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 204
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    .line 203
    invoke-static {p1, p3}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->getBitmapFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_a1

    .line 206
    invoke-static {p1}, Lcom/chipsea/code/util/ImageUtil;->comp(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 208
    sget-object v2, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    invoke-static {p3, v2, p2}, Lcom/chipsea/code/util/ImageUtil;->savePhotoToSDCard(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_92

    .line 211
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_92

    .line 212
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 214
    :cond_92
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/chipsea/btcontrol/activity/CropImageActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "ablum"

    .line 216
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 217
    invoke-virtual {p0, p1, v1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_a1
    :goto_a1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 80
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 81
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    sget-object v0, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    .line 83
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_about_me:I

    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->setContentSubView(ILjava/lang/String;)V

    .line 84
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->initView()V

    .line 85
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->initValue()V

    return-void
.end method

.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 445
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->closeLoadDialog()V

    .line 446
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->show(Ljava/lang/String;)V

    .line 447
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    if-eqz p1, :cond_f

    .line 448
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->updata(Lcom/chipsea/mode/RoleInfo;)V

    :cond_f
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    if-eqz p3, :cond_2f

    const/4 p1, 0x1

    if-eq p3, p1, :cond_2b

    const/4 p1, 0x3

    if-eq p3, p1, :cond_27

    const/4 p1, 0x4

    if-eq p3, p1, :cond_23

    const/4 p1, 0x5

    if-eq p3, p1, :cond_f

    goto :goto_32

    .line 128
    :cond_f
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result p1

    const/16 p2, 0x57b

    if-ne p1, p2, :cond_1f

    .line 130
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->onSTWeightSelectDialog()V

    goto :goto_32

    .line 132
    :cond_1f
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->onWeightGoal()V

    goto :goto_32

    .line 125
    :cond_23
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->onHeightSelectDialog()V

    goto :goto_32

    .line 122
    :cond_27
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->onDateSelectDialog()V

    goto :goto_32

    .line 119
    :cond_2b
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->onNickNameDialog()V

    goto :goto_32

    .line 116
    :cond_2f
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->onHeadPhotoDialog()V

    :goto_32
    return-void
.end method

.method public onPause()V
    .registers 1

    .line 90
    invoke-super {p0}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onPause()V

    .line 91
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->cancel()V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 4

    .line 386
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->closeLoadDialog()V

    .line 387
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    if-nez v0, :cond_e

    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    if-eq p2, v0, :cond_e

    return-void

    .line 390
    :cond_e
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 391
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 392
    const-class v0, Lcom/chipsea/mode/json/JsonRoleInfo;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonRoleInfo;

    .line 393
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getModify_time()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    .line 394
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_40

    .line 395
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    .line 396
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    if-eqz p2, :cond_40

    .line 397
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, v0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->updata(Lcom/chipsea/mode/RoleInfo;)V

    .line 400
    :cond_40
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getHeight()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_5d

    .line 401
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getHeight()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    .line 402
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    if-eqz p2, :cond_5d

    .line 403
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, v0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->updata(Lcom/chipsea/mode/RoleInfo;)V

    .line 406
    :cond_5d
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getNickname()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_73

    .line 407
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    .line 408
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getNickname()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->setTitle(Ljava/lang/String;)V

    .line 411
    :cond_73
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getWeight_goal()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_8f

    .line 412
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getWeight_goal()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    .line 413
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    if-eqz p2, :cond_8f

    .line 414
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, v0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->updata(Lcom/chipsea/mode/RoleInfo;)V

    .line 418
    :cond_8f
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_a7

    .line 419
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_path(Ljava/lang/String;)V

    .line 420
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    if-eqz p2, :cond_a7

    .line 421
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2, v0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->updata(Lcom/chipsea/mode/RoleInfo;)V

    .line 425
    :cond_a7
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getSex()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_bf

    .line 426
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getSex()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    .line 427
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    if-eqz p1, :cond_bf

    .line 428
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->updata(Lcom/chipsea/mode/RoleInfo;)V

    .line 432
    :cond_bf
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u4fee\u6539\u540e\u7684\u89d2\u8272\u4fe1\u606f:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "role"

    invoke-static {p2, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, p2}, Lcom/chipsea/code/engine/DataEngine;->updateRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 435
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    .line 436
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    if-ne p2, p1, :cond_101

    .line 437
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, p2}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    :cond_101
    return-void
.end method
