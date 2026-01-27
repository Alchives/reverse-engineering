.class Lcom/chipsea/view/WeightParamProgressView$1;
.super Ljava/lang/Object;
.source "WeightParamProgressView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/WeightParamProgressView;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/WeightParamProgressView;


# direct methods
.method constructor <init>(Lcom/chipsea/view/WeightParamProgressView;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lcom/chipsea/view/WeightParamProgressView$1;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .registers 4

    .line 86
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView$1;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    invoke-static {v0}, Lcom/chipsea/view/WeightParamProgressView;->access$000(Lcom/chipsea/view/WeightParamProgressView;)Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressPoint:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 87
    iget-object v1, p0, Lcom/chipsea/view/WeightParamProgressView$1;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    invoke-static {v1}, Lcom/chipsea/view/WeightParamProgressView;->access$000(Lcom/chipsea/view/WeightParamProgressView;)Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressFL:Landroid/widget/LinearLayout;

    .line 88
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 89
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 90
    iget-object v1, p0, Lcom/chipsea/view/WeightParamProgressView$1;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    invoke-static {v1}, Lcom/chipsea/view/WeightParamProgressView;->access$000(Lcom/chipsea/view/WeightParamProgressView;)Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    move-result-object v2

    iget-object v2, v2, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressFL:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v2

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr v2, v0

    invoke-static {v1, v2}, Lcom/chipsea/view/WeightParamProgressView;->access$102(Lcom/chipsea/view/WeightParamProgressView;I)I

    .line 92
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView$1;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    invoke-static {v0}, Lcom/chipsea/view/WeightParamProgressView;->access$000(Lcom/chipsea/view/WeightParamProgressView;)Lcom/chipsea/view/WeightParamProgressView$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/view/WeightParamProgressView$ViewHolder;->progressFL:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->invalidate()V

    .line 93
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView$1;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    invoke-virtual {v0}, Lcom/chipsea/view/WeightParamProgressView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    const/4 v0, 0x1

    return v0
.end method
