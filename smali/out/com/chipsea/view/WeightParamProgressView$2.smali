.class Lcom/chipsea/view/WeightParamProgressView$2;
.super Ljava/lang/Object;
.source "WeightParamProgressView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/WeightParamProgressView;->setProgress3(FFFFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/WeightParamProgressView;

.field final synthetic val$bmi:F

.field final synthetic val$point1:F

.field final synthetic val$point2:F

.field final synthetic val$point3:F

.field final synthetic val$point4:F


# direct methods
.method constructor <init>(Lcom/chipsea/view/WeightParamProgressView;FFFFF)V
    .registers 7

    .line 263
    iput-object p1, p0, Lcom/chipsea/view/WeightParamProgressView$2;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    iput p2, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$bmi:F

    iput p3, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$point1:F

    iput p4, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$point2:F

    iput p5, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$point3:F

    iput p6, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$point4:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 266
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView$2;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    iget v1, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$bmi:F

    iget v2, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$point1:F

    iget v3, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$point2:F

    iget v4, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$point3:F

    iget v5, p0, Lcom/chipsea/view/WeightParamProgressView$2;->val$point4:F

    .line 267
    invoke-static {v0}, Lcom/chipsea/view/WeightParamProgressView;->access$100(Lcom/chipsea/view/WeightParamProgressView;)I

    move-result v6

    div-int/lit8 v6, v6, 0x3

    int-to-float v6, v6

    .line 266
    invoke-static/range {v0 .. v6}, Lcom/chipsea/view/WeightParamProgressView;->access$200(Lcom/chipsea/view/WeightParamProgressView;FFFFFF)F

    move-result v0

    .line 268
    iget-object v1, p0, Lcom/chipsea/view/WeightParamProgressView$2;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    invoke-virtual {v1}, Lcom/chipsea/view/WeightParamProgressView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/chipsea/view/WeightParamProgressView;->setProgress(Landroid/content/Context;F)V

    return-void
.end method
