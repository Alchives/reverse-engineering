.class public Lcom/chipsea/btcontrol/activity/CropImageActivity;
.super Landroid/app/Activity;
.source "CropImageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;
    }
.end annotation


# instance fields
.field private imageUri:Landroid/net/Uri;

.field private mViewHolders:Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 27
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/chipsea/code/util/FileUtil;->PICTURE_TMP_IMAGE_PATH:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->imageUri:Landroid/net/Uri;

    return-void
.end method

.method public static getBitmapFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Landroid/graphics/Bitmap;
    .registers 2

    .line 102
    :try_start_0
    invoke-static {p1, p0}, Landroid/provider/MediaStore$Images$Media;->getBitmap(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 105
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private init()V
    .registers 5

    .line 37
    new-instance v0, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;-><init>(Lcom/chipsea/btcontrol/activity/CropImageActivity;Lcom/chipsea/btcontrol/activity/CropImageActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->mViewHolders:Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;

    .line 38
    sget v2, Lcom/leaone/btcontrol/main/R$id;->cropimage:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/chipsea/view/CropImageView;

    iput-object v2, v0, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;->cropImageView:Lcom/chipsea/view/CropImageView;

    .line 39
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->mViewHolders:Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->sure:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/chipsea/view/text/CustomTextView;

    iput-object v2, v0, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;->sure:Lcom/chipsea/view/text/CustomTextView;

    .line 40
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->mViewHolders:Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->cancle:I

    invoke-virtual {p0, v2}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/chipsea/view/text/CustomTextView;

    iput-object v2, v0, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;->cancle:Lcom/chipsea/view/text/CustomTextView;

    .line 41
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->mViewHolders:Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;->sure:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 42
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->mViewHolders:Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;->cancle:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 44
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "picture"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ad

    const-string v2, "photo"

    .line 60
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_86

    .line 61
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->imageUri:Landroid/net/Uri;

    .line 62
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 61
    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->getBitmapFromUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 63
    sget-object v1, Lcom/chipsea/code/util/FileUtil;->PICTURE_TMP_IMAGE_PATH:Ljava/lang/String;

    .line 64
    invoke-static {v1}, Lcom/chipsea/code/util/ImageUtil;->readPictureDegree(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x5a

    if-eq v1, v2, :cond_72

    const/16 v2, 0x10e

    if-ne v1, v2, :cond_65

    goto :goto_72

    .line 73
    :cond_65
    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v1

    .line 74
    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getScreenHeight(Landroid/content/Context;)I

    move-result v2

    .line 72
    invoke-static {v0, v1, v2}, Lcom/chipsea/code/util/ImageUtil;->zoomBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_82

    .line 67
    :cond_72
    :goto_72
    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getScreenHeight(Landroid/content/Context;)I

    move-result v2

    .line 68
    invoke-static {p0}, Lcom/chipsea/code/util/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v3

    .line 66
    invoke-static {v0, v2, v3}, Lcom/chipsea/code/util/ImageUtil;->zoomBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 69
    invoke-static {v1, v2}, Lcom/chipsea/code/util/ImageUtil;->rotaingImageView(ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 76
    :goto_82
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_ad

    :cond_86
    const-string v2, "ablum"

    .line 77
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ad

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "tmp_image.jpg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 81
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 87
    :cond_ad
    :goto_ad
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 88
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->mViewHolders:Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;

    iget-object v1, v1, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;->cropImageView:Lcom/chipsea/view/CropImageView;

    const/16 v2, 0x12c

    invoke-virtual {v1, v0, v2, v2}, Lcom/chipsea/view/CropImageView;->setDrawable(Landroid/graphics/drawable/Drawable;II)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 121
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->mViewHolders:Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;->sure:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_22

    .line 122
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity;->mViewHolders:Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;

    iget-object p1, p1, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;->cropImageView:Lcom/chipsea/view/CropImageView;

    invoke-virtual {p1}, Lcom/chipsea/view/CropImageView;->getCropImage()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_22

    .line 124
    invoke-static {p1}, Lcom/chipsea/code/util/ImageUtil;->comp(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 125
    sget-object v1, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    const-string v2, "tmp_image.jpg"

    invoke-static {v0, v1, v2}, Lcom/chipsea/code/util/ImageUtil;->savePhotoToSDCard(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p1, -0x1

    .line 127
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->setResult(I)V

    .line 130
    :cond_22
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 31
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 32
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_crop_image:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->setContentView(I)V

    .line 33
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/CropImageActivity;->init()V

    return-void
.end method
