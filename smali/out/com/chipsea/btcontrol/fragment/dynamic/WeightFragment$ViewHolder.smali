.class Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;
.super Ljava/lang/Object;
.source "WeightFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field goalUnit:Lcom/chipsea/view/text/CustomTextView;

.field goalValue:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;

.field weightUnit:Lcom/chipsea/view/text/CustomTextView;

.field weightValue:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;)V
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$1;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/dynamic/WeightFragment;)V

    return-void
.end method
