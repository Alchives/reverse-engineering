.class Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;
.super Ljava/lang/Object;
.source "ScaleFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field fateValue:Lcom/chipsea/view/text/CustomTextView;

.field reachCount:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;

.field tip:Lcom/chipsea/view/text/CustomTextView;

.field unReachCount:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;)V
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$1;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/dynamic/ScaleFragment;)V

    return-void
.end method
