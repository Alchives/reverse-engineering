.class public Lcom/chipsea/btcontrol/fragment/AboutMeFragment;
.super Lcom/chipsea/btcontrol/fragment/LazyFragment;
.source "AboutMeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lcom/chipsea/code/listener/ApiImplListener;
.implements Lcom/chipsea/code/listener/OnChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;
    }
.end annotation


# static fields
.field private static final FLAG_ABLUM:I = 0x0

.field public static final FLAG_ABLUM_NAME:Ljava/lang/String; = "ablum"

.field private static final FLAG_PHOTO:I = 0x1

.field public static final FLAG_PHOTO_NAME:Ljava/lang/String; = "photo"

.field public static final FLAG_PICTURE_INTENT:Ljava/lang/String; = "picture"

.field private static final FLAG_RESULT:I = 0x2

.field private static final TAG:Ljava/lang/String; = "AboutMeFragment"


# instance fields
.field private imageUri:Landroid/net/Uri;

.field private mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

.field private mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

.field private mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

.field private mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

.field private mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

.field private mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

.field private mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 47
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/LazyFragment;-><init>()V

    .line 355
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    const-string v2, "tmp_image.jpg"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->imageUri:Landroid/net/Uri;

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/STWeightSelectDialog;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->upLoadRole(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/HeightSelectDialog;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/mode/RoleInfo;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/DateSelectDialog;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/NickNameDialog;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/HeadPhotoDialog;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    return-object p0
.end method

.method private cancel()V
    .registers 2

    .line 274
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->closeLoadDailog()V

    .line 275
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    if-eqz v0, :cond_a

    .line 276
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->dismiss()V

    .line 278
    :cond_a
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    if-eqz v0, :cond_11

    .line 279
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/NickNameDialog;->dismiss()V

    .line 281
    :cond_11
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    if-eqz v0, :cond_18

    .line 282
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/DateSelectDialog;->dismiss()V

    .line 284
    :cond_18
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    if-eqz v0, :cond_1f

    .line 285
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/HeightSelectDialog;->dismiss()V

    :cond_1f
    return-void
.end method

.method private closeLoadDailog()V
    .registers 2

    .line 300
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_7

    .line 301
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->dismiss()V

    :cond_7
    return-void
.end method

.method public static getBitmapFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Landroid/graphics/Bitmap;
    .registers 2

    .line 429
    :try_start_0
    invoke-static {p1, p0}, Landroid/provider/MediaStore$Images$Media;->getBitmap(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 433
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private initValue()V
    .registers 4

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 98
    new-instance v0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v0, v1, v2}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;-><init>(Landroid/content/Context;Lcom/chipsea/mode/RoleInfo;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    .line 99
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->aboutList:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 100
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->setOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V

    .line 101
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-direct {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 102
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    return-void
.end method

.method private initView()V
    .registers 4

    .line 106
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 107
    new-instance v0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;Lcom/chipsea/btcontrol/fragment/AboutMeFragment$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    .line 108
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->about_me_listview:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->aboutList:Landroid/widget/ListView;

    .line 109
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->about_me_back:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->backButton:Landroid/widget/ImageView;

    .line 110
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->backButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->aboutList:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 112
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-static {v0}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    return-void
.end method

.method private onDateSelectDialog()V
    .registers 5

    const/4 v0, 0x0

    .line 201
    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    .line 202
    new-instance v0, Lcom/chipsea/view/dialog/DateSelectDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chipsea/view/dialog/DateSelectDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    .line 203
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->aboutList:Landroid/widget/ListView;

    const/16 v2, 0x50

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/chipsea/view/dialog/DateSelectDialog;->showAtLocation(Landroid/view/View;III)V

    .line 204
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDateSelectDialog:Lcom/chipsea/view/dialog/DateSelectDialog;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$3;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$3;-><init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/DateSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onHeadPhotoDialog()V
    .registers 5

    .line 241
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    if-nez v0, :cond_1d

    .line 242
    new-instance v0, Lcom/chipsea/view/dialog/HeadPhotoDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->aboutList:Landroid/widget/ListView;

    .line 243
    invoke-virtual {v2}, Landroid/widget/ListView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v3, -0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/dialog/HeadPhotoDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    .line 246
    :cond_1d
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->showDialog()V

    .line 247
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeadPhotoDialog:Lcom/chipsea/view/dialog/HeadPhotoDialog;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$5;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$5;-><init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onHeightSelectDialog()V
    .registers 6

    .line 174
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getLengthUnit()I

    move-result v0

    const/4 v1, 0x0

    .line 176
    iput-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    const/4 v1, 0x0

    const/16 v2, 0x578

    if-ne v0, v2, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 182
    :goto_11
    new-instance v2, Lcom/chipsea/view/dialog/HeightSelectDialog;

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v4

    invoke-direct {v2, v3, v4, v0}, Lcom/chipsea/view/dialog/HeightSelectDialog;-><init>(Landroid/content/Context;II)V

    iput-object v2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    .line 183
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->aboutList:Landroid/widget/ListView;

    const/16 v3, 0x50

    invoke-virtual {v2, v0, v3, v1, v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->showAtLocation(Landroid/view/View;III)V

    .line 185
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mHeightSelectDialog:Lcom/chipsea/view/dialog/HeightSelectDialog;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$2;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$2;-><init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onNickNameDialog()V
    .registers 5

    .line 215
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    if-nez v0, :cond_1d

    .line 216
    new-instance v0, Lcom/chipsea/view/dialog/NickNameDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->aboutList:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v3, -0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/dialog/NickNameDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    .line 219
    :cond_1d
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/NickNameDialog;->setText(Ljava/lang/String;)V

    .line 220
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/NickNameDialog;->showDialog()V

    .line 221
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mNickNameDialog:Lcom/chipsea/view/dialog/NickNameDialog;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$4;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$4;-><init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/NickNameDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onSTWeightSelectDialog()V
    .registers 6

    .line 158
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v1

    const-string v2, ""

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    .line 159
    new-instance v1, Lcom/chipsea/view/dialog/STWeightSelectDialog;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    sget v3, Lcom/chipsea/view/dialog/STWeightSelectDialog;->MODE_EDIT_TARGET_WEIGHT:I

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1, v2, v0, v3, v4}, Lcom/chipsea/view/dialog/STWeightSelectDialog;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/chipsea/mode/RoleInfo;)V

    iput-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    .line 160
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->aboutList:Landroid/widget/ListView;

    const/16 v2, 0x50

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->showAtLocation(Landroid/view/View;III)V

    .line 162
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mStWeightSelectDialog:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$1;-><init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onWeightGoal()V
    .registers 4

    .line 151
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    const-class v2, Lcom/chipsea/btcontrol/activity/family/WeightGoalActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 152
    sget-object v1, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 153
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-virtual {v1, v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->startActivity(Landroid/content/Intent;)V

    .line 154
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v2, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->overridePendingTransition(II)V

    return-void
.end method

.method private show(I)V
    .registers 4

    .line 270
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private show(Ljava/lang/String;)V
    .registers 4

    .line 266
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private upLoadRole(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 235
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    .line 236
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    if-eqz v0, :cond_12

    .line 237
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateRole(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_12
    return-void
.end method


# virtual methods
.method public OnChanged(Landroid/view/View;I)V
    .registers 5

    .line 291
    sget-object p1, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->TAG:Ljava/lang/String;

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

    .line 293
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->upLoadRole(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    :cond_23
    const-string p2, "\u5973"

    .line 295
    invoke-direct {p0, p1, p2}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->upLoadRole(Ljava/lang/String;Ljava/lang/String;)V

    :goto_28
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    .line 360
    invoke-super {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/fragment/LazyFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 361
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->closeLoadDailog()V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_93

    const-string p2, "tmp_image.jpg"

    const-string v0, "picture"

    const/4 v1, 0x2

    if-eqz p1, :cond_5a

    const/4 p3, 0x1

    if-eq p1, p3, :cond_44

    if-eq p1, v1, :cond_17

    goto/16 :goto_93

    .line 405
    :cond_17
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->imageUri:Landroid/net/Uri;

    if-eqz p1, :cond_93

    .line 406
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/LoadDialog;->show()V

    .line 407
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    iget-object p3, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p3}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateIcon(ILjava/lang/String;)V

    .line 409
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mApi:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p1, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    goto :goto_93

    .line 371
    :cond_44
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->imageUri:Landroid/net/Uri;

    if-eqz p1, :cond_93

    .line 372
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    const-class p3, Lcom/chipsea/btcontrol/activity/CropImageActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "photo"

    .line 374
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 375
    invoke-virtual {p0, p1, v1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_93

    .line 382
    :cond_5a
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->imageUri:Landroid/net/Uri;

    if-eqz p1, :cond_93

    .line 383
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iget-object p3, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    .line 384
    invoke-virtual {p3}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    .line 383
    invoke-static {p1, p3}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->getBitmapFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_93

    .line 386
    invoke-static {p1}, Lcom/chipsea/code/util/ImageUtil;->comp(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 388
    sget-object v2, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    invoke-static {p3, v2, p2}, Lcom/chipsea/code/util/ImageUtil;->savePhotoToSDCard(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_82

    .line 391
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_82

    .line 392
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 394
    :cond_82
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    const-class p3, Lcom/chipsea/btcontrol/activity/CropImageActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "ablum"

    .line 396
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 397
    invoke-virtual {p0, p1, v1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_93
    :goto_93
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 117
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    if-nez p1, :cond_4

    :cond_4
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 78
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_about_me:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mParentView:Landroid/view/View;

    .line 79
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    .line 80
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->initView()V

    .line 81
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mParentView:Landroid/view/View;

    return-object p1
.end method

.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 348
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->closeLoadDailog()V

    .line 349
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->show(Ljava/lang/String;)V

    .line 350
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    if-eqz p1, :cond_f

    .line 351
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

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

    if-eqz p3, :cond_31

    const/4 p1, 0x1

    if-eq p3, p1, :cond_2d

    const/4 p1, 0x3

    if-eq p3, p1, :cond_29

    const/4 p1, 0x4

    if-eq p3, p1, :cond_25

    const/4 p1, 0x5

    if-eq p3, p1, :cond_f

    goto :goto_34

    .line 138
    :cond_f
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-static {p1}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result p1

    const/16 p2, 0x57b

    if-ne p1, p2, :cond_21

    .line 140
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onSTWeightSelectDialog()V

    goto :goto_34

    .line 142
    :cond_21
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onWeightGoal()V

    goto :goto_34

    .line 135
    :cond_25
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onHeightSelectDialog()V

    goto :goto_34

    .line 132
    :cond_29
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onDateSelectDialog()V

    goto :goto_34

    .line 129
    :cond_2d
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onNickNameDialog()V

    goto :goto_34

    .line 126
    :cond_31
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onHeadPhotoDialog()V

    :goto_34
    return-void
.end method

.method public onPause()V
    .registers 1

    .line 92
    invoke-super {p0}, Lcom/chipsea/btcontrol/fragment/LazyFragment;->onPause()V

    .line 93
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->cancel()V

    return-void
.end method

.method public onResume()V
    .registers 1

    .line 86
    invoke-super {p0}, Lcom/chipsea/btcontrol/fragment/LazyFragment;->onResume()V

    .line 87
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->initValue()V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 4

    .line 307
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->closeLoadDailog()V

    if-nez p1, :cond_c

    .line 308
    invoke-static {}, Lcom/chipsea/mode/json/JsonRoleInfo;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    if-eq p2, v0, :cond_c

    return-void

    .line 311
    :cond_c
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    .line 312
    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 313
    const-class v0, Lcom/chipsea/mode/json/JsonRoleInfo;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonRoleInfo;

    .line 314
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getModify_time()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    .line 315
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_35

    .line 316
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    .line 318
    :cond_35
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getHeight()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_49

    .line 319
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getHeight()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    .line 321
    :cond_49
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getNickname()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_58

    .line 322
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    .line 325
    :cond_58
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getWeight_goal()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_6b

    .line 326
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getWeight_goal()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    .line 329
    :cond_6b
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_7a

    .line 330
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_path(Ljava/lang/String;)V

    .line 333
    :cond_7a
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getSex()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_8a

    .line 334
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonRoleInfo;->getSex()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    goto :goto_93

    .line 336
    :cond_8a
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mAboutMeAdapter:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    if-eqz p1, :cond_93

    .line 337
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, p2}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->updata(Lcom/chipsea/mode/RoleInfo;)V

    .line 340
    :cond_93
    :goto_93
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, p2}, Lcom/chipsea/code/engine/DataEngine;->setMainRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 341
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, p2}, Lcom/chipsea/code/engine/DataEngine;->updateRole(Lcom/chipsea/mode/RoleInfo;)V

    return-void
.end method
