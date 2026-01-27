.class Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;
.super Ljava/lang/Object;
.source "UnboundDeviceFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field about:Landroid/widget/TextView;

.field back:Landroid/widget/ImageView;

.field bound:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;

.field titleLl:Landroid/widget/LinearLayout;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;)V
    .registers 2

    .line 43
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$1;)V
    .registers 3

    .line 43
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/UnboundDeviceFragment;)V

    return-void
.end method
