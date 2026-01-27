.class Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;
.super Landroid/database/DataSetObserver;
.source "TosAdapterView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/wheel/TosAdapterView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AdapterDataSetObserver"
.end annotation


# instance fields
.field private mInstanceState:Landroid/os/Parcelable;

.field final synthetic this$0:Lcom/chipsea/view/wheel/TosAdapterView;


# direct methods
.method constructor <init>(Lcom/chipsea/view/wheel/TosAdapterView;)V
    .registers 2

    .line 927
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    const/4 p1, 0x0

    .line 929
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->mInstanceState:Landroid/os/Parcelable;

    return-void
.end method


# virtual methods
.method public clearSavedState()V
    .registers 2

    const/4 v0, 0x0

    .line 978
    iput-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->mInstanceState:Landroid/os/Parcelable;

    return-void
.end method

.method public onChanged()V
    .registers 3

    .line 933
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mDataChanged:Z

    .line 934
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    iget v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mItemCount:I

    iput v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldItemCount:I

    .line 935
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v1

    invoke-interface {v1}, Landroid/widget/Adapter;->getCount()I

    move-result v1

    iput v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mItemCount:I

    .line 940
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    invoke-interface {v0}, Landroid/widget/Adapter;->hasStableIds()Z

    move-result v0

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->mInstanceState:Landroid/os/Parcelable;

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    iget v0, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldItemCount:I

    if-nez v0, :cond_3e

    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    iget v0, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mItemCount:I

    if-lez v0, :cond_3e

    .line 943
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->mInstanceState:Landroid/os/Parcelable;

    invoke-static {v0, v1}, Lcom/chipsea/view/wheel/TosAdapterView;->access$000(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/os/Parcelable;)V

    const/4 v0, 0x0

    .line 944
    iput-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->mInstanceState:Landroid/os/Parcelable;

    goto :goto_43

    .line 946
    :cond_3e
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->rememberSyncState()V

    .line 948
    :goto_43
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->checkFocus()V

    .line 949
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->requestLayout()V

    return-void
.end method

.method public onInvalidated()V
    .registers 6

    .line 954
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mDataChanged:Z

    .line 956
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    invoke-interface {v0}, Landroid/widget/Adapter;->hasStableIds()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 960
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-static {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->access$100(Lcom/chipsea/view/wheel/TosAdapterView;)Landroid/os/Parcelable;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->mInstanceState:Landroid/os/Parcelable;

    .line 964
    :cond_19
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    iget v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mItemCount:I

    iput v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldItemCount:I

    .line 965
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mItemCount:I

    .line 966
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    const/4 v2, -0x1

    iput v2, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    .line 967
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    const-wide/high16 v3, -0x8000000000000000L

    iput-wide v3, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedRowId:J

    .line 968
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    iput v2, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedPosition:I

    .line 969
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    iput-wide v3, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedRowId:J

    .line 970
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    iput-boolean v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mNeedSync:Z

    .line 971
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->checkSelectionChanged()V

    .line 973
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->checkFocus()V

    .line 974
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->requestLayout()V

    return-void
.end method
