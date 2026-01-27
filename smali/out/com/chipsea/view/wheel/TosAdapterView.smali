.class public abstract Lcom/chipsea/view/wheel/TosAdapterView;
.super Landroid/view/ViewGroup;
.source "TosAdapterView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;,
        Lcom/chipsea/view/wheel/TosAdapterView$AdapterDataSetObserver;,
        Lcom/chipsea/view/wheel/TosAdapterView$AdapterContextMenuInfo;,
        Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;,
        Lcom/chipsea/view/wheel/TosAdapterView$OnItemDoubleClickListener;,
        Lcom/chipsea/view/wheel/TosAdapterView$OnItemLongClickListener;,
        Lcom/chipsea/view/wheel/TosAdapterView$OnItemClickListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/widget/Adapter;",
        ">",
        "Landroid/view/ViewGroup;"
    }
.end annotation


# static fields
.field public static final INVALID_POSITION:I = -0x1

.field public static final INVALID_ROW_ID:J = -0x8000000000000000L

.field public static final ITEM_VIEW_TYPE_HEADER_OR_FOOTER:I = -0x2

.field public static final ITEM_VIEW_TYPE_IGNORE:I = -0x1

.field static final SYNC_FIRST_POSITION:I = 0x1

.field static final SYNC_MAX_DURATION_MILLIS:I = 0x64

.field static final SYNC_SELECTED_POSITION:I


# instance fields
.field mBlockLayoutRequests:Z

.field mDataChanged:Z

.field private mDesiredFocusableInTouchModeState:Z

.field private mDesiredFocusableState:Z

.field private mEmptyView:Landroid/view/View;

.field mFirstPosition:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field mInLayout:Z

.field mItemCount:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field private mLayoutHeight:I

.field mNeedSync:Z

.field mNextSelectedPosition:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field mNextSelectedRowId:J

.field mOldItemCount:I

.field mOldSelectedPosition:I

.field mOldSelectedRowId:J

.field mOnItemClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemClickListener;

.field mOnItemDoubleClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemDoubleClickListener;

.field mOnItemLongClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemLongClickListener;

.field mOnItemSelectedListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;

.field mSelectedPosition:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field mSelectedRowId:J

.field private mSelectionNotifier:Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chipsea/view/wheel/TosAdapterView<",
            "TT;>.SelectionNotifier;"
        }
    .end annotation
.end field

.field mSpecificTop:I

.field mSyncHeight:J

.field mSyncMode:I

.field mSyncPosition:I

.field mSyncRowId:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 232
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 64
    iput p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    const-wide/high16 v0, -0x8000000000000000L

    .line 81
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncRowId:J

    .line 91
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNeedSync:Z

    .line 123
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mInLayout:Z

    const/4 v2, -0x1

    .line 154
    iput v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedPosition:I

    .line 160
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedRowId:J

    .line 166
    iput v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    .line 172
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedRowId:J

    .line 204
    iput v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedPosition:I

    .line 209
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedRowId:J

    .line 229
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mBlockLayoutRequests:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    .line 236
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 64
    iput p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    const-wide/high16 v0, -0x8000000000000000L

    .line 81
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncRowId:J

    .line 91
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNeedSync:Z

    .line 123
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mInLayout:Z

    const/4 p2, -0x1

    .line 154
    iput p2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedPosition:I

    .line 160
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedRowId:J

    .line 166
    iput p2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    .line 172
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedRowId:J

    .line 204
    iput p2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedPosition:I

    .line 209
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedRowId:J

    .line 229
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mBlockLayoutRequests:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    .line 240
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 64
    iput p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    const-wide/high16 p2, -0x8000000000000000L

    .line 81
    iput-wide p2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncRowId:J

    .line 91
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNeedSync:Z

    .line 123
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mInLayout:Z

    const/4 v0, -0x1

    .line 154
    iput v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedPosition:I

    .line 160
    iput-wide p2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedRowId:J

    .line 166
    iput v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    .line 172
    iput-wide p2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedRowId:J

    .line 204
    iput v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedPosition:I

    .line 209
    iput-wide p2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedRowId:J

    .line 229
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mBlockLayoutRequests:Z

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/os/Parcelable;)V
    .registers 2

    .line 47
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAdapterView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/view/wheel/TosAdapterView;)Landroid/os/Parcelable;
    .registers 1

    .line 47
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/view/wheel/TosAdapterView;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->fireOnSelected()V

    return-void
.end method

.method private fireOnSelected()V
    .registers 8

    .line 1023
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemSelectedListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;

    if-nez v0, :cond_5

    return-void

    .line 1026
    :cond_5
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getSelectedItemPosition()I

    move-result v4

    if-ltz v4, :cond_1e

    .line 1028
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getSelectedView()Landroid/view/View;

    move-result-object v3

    .line 1029
    iget-object v1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemSelectedListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;

    .line 1030
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    invoke-interface {v0, v4}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v5

    move-object v2, p0

    .line 1029
    invoke-interface/range {v1 .. v6}, Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;->onItemSelected(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/view/View;IJ)V

    goto :goto_23

    .line 1032
    :cond_1e
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemSelectedListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;

    invoke-interface {v0, p0}, Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;->onNothingSelected(Lcom/chipsea/view/wheel/TosAdapterView;)V

    :goto_23
    return-void
.end method

.method private updateEmptyStatus(Z)V
    .registers 8

    .line 846
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->isInFilterMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    :cond_8
    const/16 v0, 0x8

    if-eqz p1, :cond_34

    .line 851
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mEmptyView:Landroid/view/View;

    if-eqz p1, :cond_17

    .line 852
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 853
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAdapterView;->setVisibility(I)V

    goto :goto_1a

    .line 857
    :cond_17
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosAdapterView;->setVisibility(I)V

    .line 863
    :goto_1a
    iget-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mDataChanged:Z

    if-eqz p1, :cond_3e

    const/4 v1, 0x0

    .line 873
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getTop()I

    move-result v3

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getRight()I

    move-result v4

    .line 874
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getBottom()I

    move-result v5

    move-object v0, p0

    .line 873
    invoke-virtual/range {v0 .. v5}, Lcom/chipsea/view/wheel/TosAdapterView;->onLayout(ZIIII)V

    goto :goto_3e

    .line 878
    :cond_34
    iget-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mEmptyView:Landroid/view/View;

    if-eqz p1, :cond_3b

    .line 879
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 880
    :cond_3b
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosAdapterView;->setVisibility(I)V

    :cond_3e
    :goto_3e
    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .registers 3

    .line 538
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "addView(View) is not supported in AdapterView"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addView(Landroid/view/View;I)V
    .registers 3

    .line 556
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "addView(View, int) is not supported in AdapterView"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 4

    .line 594
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "addView(View, int, LayoutParams) is not supported in AdapterView"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 3

    .line 574
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "addView(View, LayoutParams) is not supported in AdapterView"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected canAnimate()Z
    .registers 2

    .line 1067
    invoke-super {p0}, Landroid/view/ViewGroup;->canAnimate()Z

    move-result v0

    if-eqz v0, :cond_c

    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mItemCount:I

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method checkFocus()V
    .registers 6

    .line 824
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    .line 825
    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v3

    if-nez v3, :cond_f

    goto :goto_11

    :cond_f
    const/4 v3, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v3, 0x1

    :goto_12
    if-eqz v3, :cond_1d

    .line 826
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->isInFilterMode()Z

    move-result v3

    if-eqz v3, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v3, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 v3, 0x1

    :goto_1e
    if-eqz v3, :cond_26

    .line 831
    iget-boolean v4, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mDesiredFocusableInTouchModeState:Z

    if-eqz v4, :cond_26

    const/4 v4, 0x1

    goto :goto_27

    :cond_26
    const/4 v4, 0x0

    :goto_27
    invoke-super {p0, v4}, Landroid/view/ViewGroup;->setFocusableInTouchMode(Z)V

    if-eqz v3, :cond_32

    .line 833
    iget-boolean v3, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mDesiredFocusableState:Z

    if-eqz v3, :cond_32

    const/4 v3, 0x1

    goto :goto_33

    :cond_32
    const/4 v3, 0x0

    :goto_33
    invoke-super {p0, v3}, Landroid/view/ViewGroup;->setFocusable(Z)V

    .line 834
    iget-object v3, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mEmptyView:Landroid/view/View;

    if-eqz v3, :cond_46

    if-eqz v0, :cond_42

    .line 835
    invoke-interface {v0}, Landroid/widget/Adapter;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_43

    :cond_42
    const/4 v1, 0x1

    :cond_43
    invoke-direct {p0, v1}, Lcom/chipsea/view/wheel/TosAdapterView;->updateEmptyStatus(Z)V

    :cond_46
    return-void
.end method

.method checkSelectionChanged()V
    .registers 6

    .line 1134
    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    iget v1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedPosition:I

    if-ne v0, v1, :cond_e

    iget-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedRowId:J

    iget-wide v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedRowId:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_19

    .line 1136
    :cond_e
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->selectionChanged()V

    .line 1137
    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    iput v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedPosition:I

    .line 1138
    iget-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedRowId:J

    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOldSelectedRowId:J

    :cond_19
    return-void
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .registers 4

    .line 1043
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_c

    const/4 v0, 0x4

    .line 1044
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setEventType(I)V

    .line 1049
    :cond_c
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getSelectedView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 1051
    invoke-virtual {v0, p1}, Landroid/view/View;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result v1

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    if-nez v1, :cond_31

    if-eqz v0, :cond_23

    .line 1056
    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setEnabled(Z)V

    .line 1058
    :cond_23
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getCount()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setItemCount(I)V

    .line 1059
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setCurrentItemIndex(I)V

    :cond_31
    return v1
.end method

.method protected dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .line 924
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAdapterView;->dispatchThawSelfOnly(Landroid/util/SparseArray;)V

    return-void
.end method

.method protected dispatchSaveInstanceState(Landroid/util/SparseArray;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .line 915
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAdapterView;->dispatchFreezeSelfOnly(Landroid/util/SparseArray;)V

    return-void
.end method

.method findSyncPosition()I
    .registers 18

    move-object/from16 v0, p0

    .line 1152
    iget v1, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mItemCount:I

    const/4 v2, -0x1

    if-nez v1, :cond_8

    return v2

    .line 1158
    :cond_8
    iget-wide v3, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncRowId:J

    .line 1159
    iget v5, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncPosition:I

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v8, v3, v6

    if-nez v8, :cond_13

    return v2

    :cond_13
    const/4 v6, 0x0

    .line 1167
    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v7, 0x1

    sub-int/2addr v1, v7

    .line 1168
    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 1170
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    const-wide/16 v10, 0x64

    add-long/2addr v8, v10

    .line 1191
    invoke-virtual/range {p0 .. p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v10

    if-nez v10, :cond_2c

    return v2

    :cond_2c
    move v11, v5

    move v12, v11

    :goto_2e
    const/4 v13, 0x0

    .line 1196
    :cond_2f
    :goto_2f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    cmp-long v16, v14, v8

    if-gtz v16, :cond_65

    .line 1197
    invoke-interface {v10, v5}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v14

    cmp-long v16, v14, v3

    if-nez v16, :cond_40

    return v5

    :cond_40
    if-ne v11, v1, :cond_44

    const/4 v14, 0x1

    goto :goto_45

    :cond_44
    const/4 v14, 0x0

    :goto_45
    if-nez v12, :cond_49

    const/4 v15, 0x1

    goto :goto_4a

    :cond_49
    const/4 v15, 0x0

    :goto_4a
    if-eqz v14, :cond_4f

    if-eqz v15, :cond_4f

    goto :goto_65

    :cond_4f
    if-nez v15, :cond_61

    if-eqz v13, :cond_56

    if-nez v14, :cond_56

    goto :goto_61

    :cond_56
    if-nez v14, :cond_5c

    if-nez v13, :cond_2f

    if-nez v15, :cond_2f

    :cond_5c
    add-int/lit8 v12, v12, -0x1

    move v5, v12

    const/4 v13, 0x1

    goto :goto_2f

    :cond_61
    :goto_61
    add-int/lit8 v11, v11, 0x1

    move v5, v11

    goto :goto_2e

    :cond_65
    :goto_65
    return v2
.end method

.method public abstract getAdapter()Landroid/widget/Adapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public getCount()I
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$CapturedViewProperty;
    .end annotation

    .line 698
    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mItemCount:I

    return v0
.end method

.method public getEmptyView()Landroid/view/View;
    .registers 2

    .line 784
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mEmptyView:Landroid/view/View;

    return-object v0
.end method

.method public getFirstVisiblePosition()I
    .registers 2

    .line 743
    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    return v0
.end method

.method public getItemAtPosition(I)Ljava/lang/Object;
    .registers 3

    .line 892
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    if-eqz v0, :cond_e

    if-gez p1, :cond_9

    goto :goto_e

    .line 894
    :cond_9
    invoke-interface {v0, p1}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_f

    :cond_e
    :goto_e
    const/4 p1, 0x0

    :goto_f
    return-object p1
.end method

.method public getItemIdAtPosition(I)J
    .registers 4

    .line 898
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    if-eqz v0, :cond_e

    if-gez p1, :cond_9

    goto :goto_e

    .line 900
    :cond_9
    invoke-interface {v0, p1}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v0

    goto :goto_10

    :cond_e
    :goto_e
    const-wide/high16 v0, -0x8000000000000000L

    :goto_10
    return-wide v0
.end method

.method public getLastVisiblePosition()I
    .registers 3

    .line 753
    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getChildCount()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public final getOnItemClickListener()Lcom/chipsea/view/wheel/TosAdapterView$OnItemClickListener;
    .registers 2

    .line 286
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemClickListener;

    return-object v0
.end method

.method public final getOnItemLongClickListener()Lcom/chipsea/view/wheel/TosAdapterView$OnItemLongClickListener;
    .registers 2

    .line 424
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemLongClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemLongClickListener;

    return-object v0
.end method

.method public final getOnItemSelectedListener()Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;
    .registers 2

    .line 474
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemSelectedListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;

    return-object v0
.end method

.method public getPositionForView(Landroid/view/View;)I
    .registers 6

    :goto_0
    const/4 v0, -0x1

    .line 716
    :try_start_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_b
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_b} :catch_27

    if-nez v2, :cond_f

    move-object p1, v1

    goto :goto_0

    .line 725
    :cond_f
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v1, :cond_27

    .line 727
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosAdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 728
    iget p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    add-int/2addr p1, v2

    return p1

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :catch_27
    :cond_27
    return v0
.end method

.method public getSelectedItem()Ljava/lang/Object;
    .registers 4

    .line 682
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    .line 683
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getSelectedItemPosition()I

    move-result v1

    if-eqz v0, :cond_17

    .line 684
    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v2

    if-lez v2, :cond_17

    if-ltz v1, :cond_17

    .line 685
    invoke-interface {v0, v1}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_17
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSelectedItemId()J
    .registers 3
    .annotation runtime Landroid/view/ViewDebug$CapturedViewProperty;
    .end annotation

    .line 668
    iget-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedRowId:J

    return-wide v0
.end method

.method public getSelectedItemPosition()I
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$CapturedViewProperty;
    .end annotation

    .line 659
    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedPosition:I

    return v0
.end method

.method public abstract getSelectedView()Landroid/view/View;
.end method

.method handleDataChanged()V
    .registers 6

    .line 1071
    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mItemCount:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_40

    .line 1079
    iget-boolean v3, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNeedSync:Z

    if-eqz v3, :cond_1d

    .line 1082
    iput-boolean v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNeedSync:Z

    .line 1086
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->findSyncPosition()I

    move-result v3

    if-ltz v3, :cond_1d

    .line 1089
    invoke-virtual {p0, v3, v1}, Lcom/chipsea/view/wheel/TosAdapterView;->lookForSelectablePosition(IZ)I

    move-result v4

    if-ne v4, v3, :cond_1d

    .line 1092
    invoke-virtual {p0, v3}, Lcom/chipsea/view/wheel/TosAdapterView;->setNextSelectedPositionInt(I)V

    const/4 v3, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x0

    :goto_1e
    if-nez v3, :cond_3e

    .line 1099
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getSelectedItemPosition()I

    move-result v4

    if-lt v4, v0, :cond_28

    add-int/lit8 v4, v0, -0x1

    :cond_28
    if-gez v4, :cond_2b

    const/4 v4, 0x0

    .line 1110
    :cond_2b
    invoke-virtual {p0, v4, v1}, Lcom/chipsea/view/wheel/TosAdapterView;->lookForSelectablePosition(IZ)I

    move-result v0

    if-gez v0, :cond_35

    .line 1113
    invoke-virtual {p0, v4, v2}, Lcom/chipsea/view/wheel/TosAdapterView;->lookForSelectablePosition(IZ)I

    move-result v0

    :cond_35
    if-ltz v0, :cond_3e

    .line 1116
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAdapterView;->setNextSelectedPositionInt(I)V

    .line 1117
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->checkSelectionChanged()V

    goto :goto_41

    :cond_3e
    move v1, v3

    goto :goto_41

    :cond_40
    const/4 v1, 0x0

    :goto_41
    if-nez v1, :cond_53

    const/4 v0, -0x1

    .line 1124
    iput v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    const-wide/high16 v3, -0x8000000000000000L

    .line 1125
    iput-wide v3, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedRowId:J

    .line 1126
    iput v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedPosition:I

    .line 1127
    iput-wide v3, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedRowId:J

    .line 1128
    iput-boolean v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNeedSync:Z

    .line 1129
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->checkSelectionChanged()V

    :cond_53
    return-void
.end method

.method isInFilterMode()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method lookForSelectablePosition(IZ)I
    .registers 3

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 647
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mLayoutHeight:I

    return-void
.end method

.method public performItemClick(Landroid/view/View;IJ)Z
    .registers 13

    .line 302
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemClickListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 303
    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosAdapterView;->playSoundEffect(I)V

    .line 304
    iget-object v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemClickListener;

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move-wide v6, p3

    invoke-interface/range {v2 .. v7}, Lcom/chipsea/view/wheel/TosAdapterView$OnItemClickListener;->onItemClick(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/view/View;IJ)V

    const/4 p1, 0x1

    return p1

    :cond_13
    return v1
.end method

.method public performItemDoubleClick(Landroid/view/View;IJ)Z
    .registers 11

    .line 366
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemDoubleClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemDoubleClickListener;

    if-eqz v0, :cond_d

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    .line 368
    invoke-interface/range {v0 .. v5}, Lcom/chipsea/view/wheel/TosAdapterView$OnItemDoubleClickListener;->onItemDoubleClick(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/view/View;IJ)Z

    const/4 p1, 0x1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method rememberSyncState()V
    .registers 6

    .line 1279
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_5a

    const/4 v0, 0x1

    .line 1280
    iput-boolean v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNeedSync:Z

    .line 1281
    iget v1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mLayoutHeight:I

    int-to-long v1, v1

    iput-wide v1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncHeight:J

    .line 1282
    iget v1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    const/4 v2, 0x0

    if-ltz v1, :cond_2d

    .line 1284
    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    sub-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/chipsea/view/wheel/TosAdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1285
    iget-wide v3, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedRowId:J

    iput-wide v3, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncRowId:J

    .line 1286
    iget v1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedPosition:I

    iput v1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncPosition:I

    if-eqz v0, :cond_2a

    .line 1288
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iput v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSpecificTop:I

    .line 1290
    :cond_2a
    iput v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncMode:I

    goto :goto_5a

    .line 1293
    :cond_2d
    invoke-virtual {p0, v2}, Lcom/chipsea/view/wheel/TosAdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1294
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v2

    .line 1295
    iget v3, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    if-ltz v3, :cond_48

    invoke-interface {v2}, Landroid/widget/Adapter;->getCount()I

    move-result v4

    if-ge v3, v4, :cond_48

    .line 1296
    iget v3, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    invoke-interface {v2, v3}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncRowId:J

    goto :goto_4c

    :cond_48
    const-wide/16 v2, -0x1

    .line 1298
    iput-wide v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncRowId:J

    .line 1300
    :goto_4c
    iget v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mFirstPosition:I

    iput v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncPosition:I

    if-eqz v1, :cond_58

    .line 1302
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    iput v1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSpecificTop:I

    .line 1304
    :cond_58
    iput v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncMode:I

    :cond_5a
    :goto_5a
    return-void
.end method

.method public removeAllViews()V
    .registers 3

    .line 640
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "removeAllViews() is not supported in AdapterView"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeView(Landroid/view/View;)V
    .registers 3

    .line 611
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "removeView(View) is not supported in AdapterView"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public removeViewAt(I)V
    .registers 3

    .line 627
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "removeViewAt(int) is not supported in AdapterView"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected selectionChanged()V
    .registers 3

    .line 1000
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemSelectedListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;

    if-eqz v0, :cond_22

    .line 1001
    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mInLayout:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mBlockLayoutRequests:Z

    if-eqz v0, :cond_d

    goto :goto_11

    .line 1011
    :cond_d
    invoke-direct {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->fireOnSelected()V

    goto :goto_22

    .line 1006
    :cond_11
    :goto_11
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectionNotifier:Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;

    if-nez v0, :cond_1d

    .line 1007
    new-instance v0, Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;-><init>(Lcom/chipsea/view/wheel/TosAdapterView;Lcom/chipsea/view/wheel/TosAdapterView$1;)V

    iput-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectionNotifier:Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;

    .line 1009
    :cond_1d
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectionNotifier:Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;

    invoke-virtual {v0, v0}, Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;->post(Ljava/lang/Runnable;)Z

    .line 1016
    :cond_22
    :goto_22
    iget v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_37

    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 1017
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->isInTouchMode()Z

    move-result v0

    if-nez v0, :cond_37

    const/4 v0, 0x4

    .line 1018
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAdapterView;->sendAccessibilityEvent(I)V

    :cond_37
    return-void
.end method

.method public abstract setAdapter(Landroid/widget/Adapter;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public setEmptyView(Landroid/view/View;)V
    .registers 2

    .line 769
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mEmptyView:Landroid/view/View;

    .line 771
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 772
    invoke-interface {p1}, Landroid/widget/Adapter;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_11

    :cond_f
    const/4 p1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p1, 0x1

    .line 773
    :goto_12
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosAdapterView;->updateEmptyStatus(Z)V

    return-void
.end method

.method public setFocusable(Z)V
    .registers 5

    .line 799
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_11

    .line 800
    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    .line 802
    :goto_12
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mDesiredFocusableState:Z

    if-nez p1, :cond_18

    .line 804
    iput-boolean v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mDesiredFocusableInTouchModeState:Z

    :cond_18
    if-eqz p1, :cond_23

    if-eqz v0, :cond_24

    .line 807
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->isInFilterMode()Z

    move-result p1

    if-eqz p1, :cond_23

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :cond_24
    :goto_24
    invoke-super {p0, v1}, Landroid/view/ViewGroup;->setFocusable(Z)V

    return-void
.end method

.method public setFocusableInTouchMode(Z)V
    .registers 5

    .line 812
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    .line 813
    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    .line 815
    :goto_12
    iput-boolean p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mDesiredFocusableInTouchModeState:Z

    if-eqz p1, :cond_18

    .line 817
    iput-boolean v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mDesiredFocusableState:Z

    :cond_18
    if-eqz p1, :cond_23

    if-eqz v0, :cond_22

    .line 820
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->isInFilterMode()Z

    move-result p1

    if-eqz p1, :cond_23

    :cond_22
    const/4 v1, 0x1

    :cond_23
    invoke-super {p0, v1}, Landroid/view/ViewGroup;->setFocusableInTouchMode(Z)V

    return-void
.end method

.method setNextSelectedPositionInt(I)V
    .registers 5

    .line 1264
    iput p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedPosition:I

    .line 1265
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAdapterView;->getItemIdAtPosition(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNextSelectedRowId:J

    .line 1267
    iget-boolean v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mNeedSync:Z

    if-eqz v2, :cond_16

    iget v2, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncMode:I

    if-nez v2, :cond_16

    if-ltz p1, :cond_16

    .line 1268
    iput p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncPosition:I

    .line 1269
    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSyncRowId:J

    :cond_16
    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 3

    .line 905
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Don\'t call setOnClickListener for an AdapterView. You probably want setOnItemClickListener instead"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setOnItemClickListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemClickListener;)V
    .registers 2

    .line 278
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemClickListener;

    return-void
.end method

.method public setOnItemDoubleClickListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemDoubleClickListener;)V
    .registers 2

    .line 350
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemDoubleClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemDoubleClickListener;

    return-void
.end method

.method public setOnItemLongClickListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemLongClickListener;)V
    .registers 3

    .line 413
    invoke-virtual {p0}, Lcom/chipsea/view/wheel/TosAdapterView;->isLongClickable()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    .line 414
    invoke-virtual {p0, v0}, Lcom/chipsea/view/wheel/TosAdapterView;->setLongClickable(Z)V

    .line 416
    :cond_a
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemLongClickListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemLongClickListener;

    return-void
.end method

.method public setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V
    .registers 2

    .line 470
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mOnItemSelectedListener:Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;

    return-void
.end method

.method setSelectedPositionInt(I)V
    .registers 4

    .line 1252
    iput p1, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedPosition:I

    .line 1253
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAdapterView;->getItemIdAtPosition(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chipsea/view/wheel/TosAdapterView;->mSelectedRowId:J

    return-void
.end method

.method public abstract setSelection(I)V
.end method
