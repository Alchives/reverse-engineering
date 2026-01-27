.class Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;
.super Ljava/lang/Object;
.source "DeviceFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/DeviceFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field back:Landroid/widget/ImageView;

.field info:Landroid/widget/RelativeLayout;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

.field titleLl:Landroid/widget/LinearLayout;

.field unbound:Landroid/widget/RelativeLayout;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/DeviceFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/DeviceFragment;Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;)V
    .registers 3

    .line 64
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)V

    return-void
.end method
