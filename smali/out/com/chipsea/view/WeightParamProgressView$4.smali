.class Lcom/chipsea/view/WeightParamProgressView$4;
.super Ljava/lang/Object;
.source "WeightParamProgressView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/WeightParamProgressView;->setProgress5(FFFFFFF)V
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

.field final synthetic val$point5:F

.field final synthetic val$point6:F


# direct methods
.method constructor <init>(Lcom/chipsea/view/WeightParamProgressView;FFFFFFF)V
    .registers 9

    .line 299
    iput-object p1, p0, Lcom/chipsea/view/WeightParamProgressView$4;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    iput p2, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$bmi:F

    iput p3, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point1:F

    iput p4, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point2:F

    iput p5, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point3:F

    iput p6, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point4:F

    iput p7, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point5:F

    iput p8, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point6:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 302
    iget-object v0, p0, Lcom/chipsea/view/WeightParamProgressView$4;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    iget v1, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$bmi:F

    iget v2, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point1:F

    iget v3, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point2:F

    iget v4, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point3:F

    iget v5, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point4:F

    iget v6, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point5:F

    iget v7, p0, Lcom/chipsea/view/WeightParamProgressView$4;->val$point6:F

    .line 303
    invoke-static {v0}, Lcom/chipsea/view/WeightParamProgressView;->access$100(Lcom/chipsea/view/WeightParamProgressView;)I

    move-result v8

    div-int/lit8 v8, v8, 0x5

    int-to-float v8, v8

    .line 302
    invoke-static/range {v0 .. v8}, Lcom/chipsea/view/WeightParamProgressView;->access$400(Lcom/chipsea/view/WeightParamProgressView;FFFFFFFF)F

    move-result v0

    .line 304
    iget-object v1, p0, Lcom/chipsea/view/WeightParamProgressView$4;->this$0:Lcom/chipsea/view/WeightParamProgressView;

    invoke-virtual {v1}, Lcom/chipsea/view/WeightParamProgressView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/chipsea/view/WeightParamProgressView;->setProgress(Landroid/content/Context;F)V

    return-void
.end method
