.class Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;
.super Ljava/lang/Object;
.source "DetailFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field detailName:Landroid/widget/TextView;

.field detailNameExplain:Landroid/widget/TextView;

.field standardProgress:Lcom/chipsea/view/WeightParamProgressView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;)V
    .registers 2

    .line 23
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$1;)V
    .registers 3

    .line 23
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/dynamic/DetailFragment;)V

    return-void
.end method
