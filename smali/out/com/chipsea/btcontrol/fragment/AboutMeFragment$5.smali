.class Lcom/chipsea/btcontrol/fragment/AboutMeFragment$5;
.super Ljava/lang/Object;
.source "AboutMeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onHeadPhotoDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)V
    .registers 2

    .line 247
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$5;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 250
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$5;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$700(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/HeadPhotoDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->getMode()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_2c

    .line 251
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 252
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    const-string v3, "tmp_image.jpg"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "output"

    .line 254
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 255
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$5;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-virtual {v1, p1, v0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_4b

    .line 256
    :cond_2c
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$5;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$700(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/HeadPhotoDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->getMode()I

    move-result p1

    if-ne p1, v0, :cond_4b

    .line 257
    new-instance p1, Landroid/content/Intent;

    const/4 v0, 0x0

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "image/*"

    .line 258
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 259
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$5;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_4b
    :goto_4b
    return-void
.end method
