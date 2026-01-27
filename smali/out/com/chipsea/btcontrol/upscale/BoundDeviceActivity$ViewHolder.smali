.class Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;
.super Ljava/lang/Object;
.source "BoundDeviceActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field animtor:Landroid/widget/ImageView;

.field bluetooth_state:Landroid/widget/TextView;

.field research:Landroid/widget/TextView;

.field state1Layout:Landroid/widget/LinearLayout;

.field state2Layout:Landroid/widget/LinearLayout;

.field sure:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

.field tip:Landroid/widget/TextView;

.field unit:Landroid/widget/TextView;

.field value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)V
    .registers 2

    .line 215
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$ViewHolder;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
