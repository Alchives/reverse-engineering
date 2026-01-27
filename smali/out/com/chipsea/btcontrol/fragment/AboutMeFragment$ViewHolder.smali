.class Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;
.super Ljava/lang/Object;
.source "AboutMeFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/AboutMeFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field aboutList:Landroid/widget/ListView;

.field backButton:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;Lcom/chipsea/btcontrol/fragment/AboutMeFragment$1;)V
    .registers 3

    .line 72
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)V

    return-void
.end method
