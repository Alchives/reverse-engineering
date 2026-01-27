.class Lcom/chipsea/view/adapter/DynamicWeightAdapter$2;
.super Ljava/lang/Object;
.source "DynamicWeightAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/adapter/DynamicWeightAdapter;->onRoleData(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;I)V
    .registers 3

    .line 520
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$2;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    iput p2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$2;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 523
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$2;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-virtual {p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->closeOpenedSwipeItemLayout()V

    .line 524
    iget-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$2;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    iget v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$2;->val$position:I

    invoke-static {p1, v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->access$400(Lcom/chipsea/view/adapter/DynamicWeightAdapter;I)V

    return-void
.end method
