.class Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;
.super Ljava/lang/Object;
.source "DateSelectDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/DateSelectDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field cancle:Landroid/view/View;

.field dayView:Lcom/chipsea/view/wheel/WheelView;

.field monthView:Lcom/chipsea/view/wheel/WheelView;

.field no:Landroid/widget/ImageView;

.field ok:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/view/dialog/DateSelectDialog;

.field yearView:Lcom/chipsea/view/wheel/WheelView;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/DateSelectDialog;)V
    .registers 2

    .line 113
    iput-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->this$0:Lcom/chipsea/view/dialog/DateSelectDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
