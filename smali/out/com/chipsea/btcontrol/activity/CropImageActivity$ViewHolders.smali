.class Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;
.super Ljava/lang/Object;
.source "CropImageActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/activity/CropImageActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolders"
.end annotation


# instance fields
.field cancle:Lcom/chipsea/view/text/CustomTextView;

.field cropImageView:Lcom/chipsea/view/CropImageView;

.field sure:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/CropImageActivity;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/activity/CropImageActivity;)V
    .registers 2

    .line 113
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;->this$0:Lcom/chipsea/btcontrol/activity/CropImageActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/activity/CropImageActivity;Lcom/chipsea/btcontrol/activity/CropImageActivity$1;)V
    .registers 3

    .line 113
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/activity/CropImageActivity$ViewHolders;-><init>(Lcom/chipsea/btcontrol/activity/CropImageActivity;)V

    return-void
.end method
