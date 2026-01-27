.class Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;
.super Ljava/lang/Object;
.source "HeightSelectDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/HeightSelectDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field cancle:Landroid/view/View;

.field feetView:Lcom/chipsea/view/wheel/WheelView;

.field heightView:Lcom/chipsea/view/wheel/WheelView;

.field inchView:Lcom/chipsea/view/wheel/WheelView;

.field no:Landroid/widget/ImageView;

.field ok:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/view/dialog/HeightSelectDialog;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/HeightSelectDialog;)V
    .registers 2

    .line 149
    iput-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->this$0:Lcom/chipsea/view/dialog/HeightSelectDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
