.class Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;
.super Ljava/lang/Object;
.source "HeightFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/role/HeightFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field feetView:Lcom/chipsea/view/wheel/WheelView;

.field heightView:Lcom/chipsea/view/wheel/WheelView;

.field inchView:Lcom/chipsea/view/wheel/WheelView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/role/HeightFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/fragment/role/HeightFragment;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/role/HeightFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
