.class Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;
.super Ljava/lang/Object;
.source "WeightAddDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/dialog/WeightAddDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field addUnit:Lcom/chipsea/view/text/CustomTextView;

.field cancel:Landroid/widget/ImageView;

.field rulerWheel:Lcom/chipsea/view/ruler/RulerWheel;

.field sure:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/view/dialog/WeightAddDialog;

.field value:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/view/dialog/WeightAddDialog;)V
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->this$0:Lcom/chipsea/view/dialog/WeightAddDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/view/dialog/WeightAddDialog;Lcom/chipsea/view/dialog/WeightAddDialog$1;)V
    .registers 3

    .line 33
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/WeightAddDialog;)V

    return-void
.end method
