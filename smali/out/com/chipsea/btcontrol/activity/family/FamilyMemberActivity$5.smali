.class Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$5;
.super Ljava/lang/Object;
.source "FamilyMemberActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->onHeadPhotoDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)V
    .registers 2

    .line 331
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 334
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->access$700(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/HeadPhotoDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->getMode()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_1c

    .line 335
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/chipsea/code/util/FileUtil;->PATH_PICTURE:Ljava/lang/String;

    const-string v3, "tmp_image.jpg"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v1, v0}, Lcom/chipsea/code/util/FileUtil;->startActionCapture(Landroid/app/Activity;Ljava/io/File;I)V

    goto :goto_3b

    .line 338
    :cond_1c
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-static {p1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->access$700(Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;)Lcom/chipsea/view/dialog/HeadPhotoDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/HeadPhotoDialog;->getMode()I

    move-result p1

    if-ne p1, v0, :cond_3b

    .line 339
    new-instance p1, Landroid/content/Intent;

    const/4 v0, 0x0

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "image/*"

    .line 340
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 341
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity$5;->this$0:Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_3b
    :goto_3b
    return-void
.end method
