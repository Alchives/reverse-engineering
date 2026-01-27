.class Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;
.super Ljava/lang/Object;
.source "STWeightSelectDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/STWeightSelectDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field cancle:Landroid/view/View;

.field lbView:Lcom/chipsea/view/wheel/WheelView;

.field no:Landroid/widget/ImageView;

.field ok:Landroid/widget/ImageView;

.field stView:Lcom/chipsea/view/wheel/WheelView;

.field standarUnit:Lcom/chipsea/view/text/CustomTextView;

.field standarWeighttValue:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/view/dialog/STWeightSelectDialog;


# direct methods
.method constructor <init>(Lcom/chipsea/view/dialog/STWeightSelectDialog;)V
    .registers 2

    .line 218
    iput-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->this$0:Lcom/chipsea/view/dialog/STWeightSelectDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
