.class Lcom/chipsea/view/adapter/DynamicWeightAdapter$3;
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


# direct methods
.method constructor <init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V
    .registers 2

    .line 528
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$3;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 531
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$3;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-static {v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->access$500(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Lcom/chipsea/code/listener/OnswipeItemClicklisenter;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 532
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$3;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-static {v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->access$500(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Lcom/chipsea/code/listener/OnswipeItemClicklisenter;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/chipsea/code/listener/OnswipeItemClicklisenter;->onItemClick(I)V

    :cond_21
    return-void
.end method
