.class Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;
.super Landroid/database/DataSetObserver;
.source "ZrcAdapterView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lzrc/widget/ZrcAdapterView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AdapterDataSetObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lzrc/widget/ZrcAdapterView;


# direct methods
.method constructor <init>(Lzrc/widget/ZrcAdapterView;)V
    .registers 2

    .line 253
    iput-object p1, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .registers 3

    .line 256
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lzrc/widget/ZrcAdapterView;->mDataChanged:Z

    .line 257
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    iget v1, v0, Lzrc/widget/ZrcAdapterView;->mItemCount:I

    iput v1, v0, Lzrc/widget/ZrcAdapterView;->mOldItemCount:I

    .line 258
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v1

    invoke-interface {v1}, Landroid/widget/Adapter;->getCount()I

    move-result v1

    iput v1, v0, Lzrc/widget/ZrcAdapterView;->mItemCount:I

    .line 259
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAdapterView;->checkFocus()V

    .line 260
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAdapterView;->requestLayout()V

    return-void
.end method

.method public onInvalidated()V
    .registers 3

    .line 265
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lzrc/widget/ZrcAdapterView;->mDataChanged:Z

    .line 266
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    iget v1, v0, Lzrc/widget/ZrcAdapterView;->mItemCount:I

    iput v1, v0, Lzrc/widget/ZrcAdapterView;->mOldItemCount:I

    .line 267
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    const/4 v1, 0x0

    iput v1, v0, Lzrc/widget/ZrcAdapterView;->mItemCount:I

    .line 268
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAdapterView;->checkFocus()V

    .line 269
    iget-object v0, p0, Lzrc/widget/ZrcAdapterView$AdapterDataSetObserver;->this$0:Lzrc/widget/ZrcAdapterView;

    invoke-virtual {v0}, Lzrc/widget/ZrcAdapterView;->requestLayout()V

    return-void
.end method
