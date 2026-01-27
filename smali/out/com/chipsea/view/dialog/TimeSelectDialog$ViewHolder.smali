.class Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;
.super Ljava/lang/Object;
.source "TimeSelectDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/TimeSelectDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field hourView:Lcom/chipsea/view/wheel/WheelView;

.field minuteView:Lcom/chipsea/view/wheel/WheelView;

.field no:Landroid/widget/ImageView;

.field ok:Landroid/widget/ImageView;

.field stateButton:Landroid/widget/RelativeLayout;

.field final synthetic this$0:Lcom/chipsea/view/dialog/TimeSelectDialog;

.field timeState:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/TimeSelectDialog;)V
    .registers 2

    .line 116
    iput-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->this$0:Lcom/chipsea/view/dialog/TimeSelectDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
