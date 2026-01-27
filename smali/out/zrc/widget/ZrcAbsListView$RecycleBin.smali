.class Lzrc/widget/ZrcAbsListView$RecycleBin;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lzrc/widget/ZrcAbsListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RecycleBin"
.end annotation


# instance fields
.field private mActiveViews:[Landroid/view/View;

.field private mCurrentScrap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mFirstActivePosition:I

.field private mRecyclerListener:Lzrc/widget/ZrcAbsListView$RecyclerListener;

.field private mScrapViews:[Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mSkippedScrap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mTransientStateViews:Landroidx/collection/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SparseArrayCompat<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mTransientStateViewsById:Landroidx/collection/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/LongSparseArray<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mViewTypeCount:I

.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;


# direct methods
.method constructor <init>(Lzrc/widget/ZrcAbsListView;)V
    .registers 2

    .line 2278
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    new-array p1, p1, [Landroid/view/View;

    .line 2281
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    return-void
.end method

.method static synthetic access$600(Lzrc/widget/ZrcAbsListView$RecycleBin;)Lzrc/widget/ZrcAbsListView$RecyclerListener;
    .registers 1

    .line 2278
    iget-object p0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mRecyclerListener:Lzrc/widget/ZrcAbsListView$RecyclerListener;

    return-object p0
.end method

.method static synthetic access$602(Lzrc/widget/ZrcAbsListView$RecycleBin;Lzrc/widget/ZrcAbsListView$RecyclerListener;)Lzrc/widget/ZrcAbsListView$RecyclerListener;
    .registers 2

    .line 2278
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mRecyclerListener:Lzrc/widget/ZrcAbsListView$RecyclerListener;

    return-object p1
.end method

.method private pruneScrapViews()V
    .registers 12

    .line 2541
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    array-length v0, v0

    .line 2542
    iget v1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mViewTypeCount:I

    .line 2543
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_9
    if-ge v4, v1, :cond_2c

    .line 2545
    aget-object v5, v2, v4

    .line 2546
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int v7, v6, v0

    add-int/lit8 v6, v6, -0x1

    const/4 v8, 0x0

    :goto_16
    if-ge v8, v7, :cond_29

    .line 2550
    iget-object v9, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    add-int/lit8 v10, v6, -0x1

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-static {v9, v6, v3}, Lzrc/widget/ZrcAbsListView;->access$2700(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V

    add-int/lit8 v8, v8, 0x1

    move v6, v10

    goto :goto_16

    :cond_29
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 2553
    :cond_2c
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    if-eqz v0, :cond_50

    .line 2554
    :goto_30
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0}, Landroidx/collection/SparseArrayCompat;->size()I

    move-result v0

    if-ge v3, v0, :cond_50

    .line 2555
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0, v3}, Landroidx/collection/SparseArrayCompat;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 2556
    invoke-virtual {v0}, Landroid/view/View;->hasTransientState()Z

    move-result v0

    if-nez v0, :cond_4d

    .line 2557
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0, v3}, Landroidx/collection/SparseArrayCompat;->removeAt(I)V

    add-int/lit8 v3, v3, -0x1

    :cond_4d
    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    :cond_50
    return-void
.end method


# virtual methods
.method addScrapView(Landroid/view/View;I)V
    .registers 7

    .line 2434
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lzrc/widget/ZrcAbsListView$LayoutParams;

    if-nez v0, :cond_9

    return-void

    .line 2438
    :cond_9
    iput p2, v0, Lzrc/widget/ZrcAbsListView$LayoutParams;->scrappedFromPosition:I

    .line 2439
    iget v1, v0, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    .line 2440
    invoke-virtual {p0, v1}, Lzrc/widget/ZrcAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v2

    if-nez v2, :cond_14

    return-void

    .line 2443
    :cond_14
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x10

    if-lt v2, v3, :cond_1f

    .line 2444
    invoke-virtual {p1}, Landroid/view/View;->hasTransientState()Z

    move-result v2

    goto :goto_20

    :cond_1f
    const/4 v2, 0x0

    :goto_20
    if-eqz v2, :cond_69

    .line 2446
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v1, v1, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_41

    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v1, v1, Lzrc/widget/ZrcAbsListView;->mAdapterHasStableIds:Z

    if-eqz v1, :cond_41

    .line 2447
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    if-nez p2, :cond_39

    .line 2448
    new-instance p2, Landroidx/collection/LongSparseArray;

    invoke-direct {p2}, Landroidx/collection/LongSparseArray;-><init>()V

    iput-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    .line 2450
    :cond_39
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    iget-wide v0, v0, Lzrc/widget/ZrcAbsListView$LayoutParams;->itemId:J

    invoke-virtual {p2, v0, v1, p1}, Landroidx/collection/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_82

    .line 2451
    :cond_41
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v0, v0, Lzrc/widget/ZrcAbsListView;->mDataChanged:Z

    if-nez v0, :cond_58

    .line 2452
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    if-nez v0, :cond_52

    .line 2453
    new-instance v0, Landroidx/collection/SparseArrayCompat;

    invoke-direct {v0}, Landroidx/collection/SparseArrayCompat;-><init>()V

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    .line 2455
    :cond_52
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0, p2, p1}, Landroidx/collection/SparseArrayCompat;->put(ILjava/lang/Object;)V

    goto :goto_82

    .line 2457
    :cond_58
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mSkippedScrap:Ljava/util/ArrayList;

    if-nez p2, :cond_63

    .line 2458
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mSkippedScrap:Ljava/util/ArrayList;

    .line 2460
    :cond_63
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mSkippedScrap:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_82

    .line 2463
    :cond_69
    iget p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_74

    .line 2464
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7b

    .line 2466
    :cond_74
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object p2, p2, v1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2468
    :goto_7b
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mRecyclerListener:Lzrc/widget/ZrcAbsListView$RecyclerListener;

    if-eqz p2, :cond_82

    .line 2469
    invoke-interface {p2, p1}, Lzrc/widget/ZrcAbsListView$RecyclerListener;->onMovedToScrapHeap(Landroid/view/View;)V

    :cond_82
    :goto_82
    return-void
.end method

.method clear()V
    .registers 9

    .line 2340
    iget v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_20

    .line 2341
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 2342
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v2, :cond_42

    .line 2344
    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    add-int/lit8 v5, v2, -0x1

    sub-int/2addr v5, v3

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-static {v4, v5, v1}, Lzrc/widget/ZrcAbsListView;->access$2300(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_20
    const/4 v2, 0x0

    :goto_21
    if-ge v2, v0, :cond_42

    .line 2349
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v3, v3, v2

    .line 2350
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_2c
    if-ge v5, v4, :cond_3f

    .line 2352
    iget-object v6, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    add-int/lit8 v7, v4, -0x1

    sub-int/2addr v7, v5

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    invoke-static {v6, v7, v1}, Lzrc/widget/ZrcAbsListView;->access$2400(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2c

    :cond_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 2357
    :cond_42
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    if-eqz v0, :cond_49

    .line 2358
    invoke-virtual {v0}, Landroidx/collection/SparseArrayCompat;->clear()V

    .line 2360
    :cond_49
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    if-eqz v0, :cond_50

    .line 2361
    invoke-virtual {v0}, Landroidx/collection/LongSparseArray;->clear()V

    :cond_50
    return-void
.end method

.method clearTransientStateViews()V
    .registers 2

    .line 2412
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    if-eqz v0, :cond_7

    .line 2413
    invoke-virtual {v0}, Landroidx/collection/SparseArrayCompat;->clear()V

    .line 2415
    :cond_7
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    if-eqz v0, :cond_e

    .line 2416
    invoke-virtual {v0}, Landroidx/collection/LongSparseArray;->clear()V

    :cond_e
    return-void
.end method

.method fillActiveViews(II)V
    .registers 7

    .line 2366
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    array-length v0, v0

    if-ge v0, p1, :cond_9

    .line 2367
    new-array v0, p1, [Landroid/view/View;

    iput-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    .line 2369
    :cond_9
    iput p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mFirstActivePosition:I

    .line 2370
    iget-object p2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    const/4 v0, 0x0

    :goto_e
    if-ge v0, p1, :cond_28

    .line 2372
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-virtual {v1, v0}, Lzrc/widget/ZrcAbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 2373
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lzrc/widget/ZrcAbsListView$LayoutParams;

    if-eqz v2, :cond_25

    .line 2374
    iget v2, v2, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    const/4 v3, -0x2

    if-eq v2, v3, :cond_25

    .line 2376
    aput-object v1, p2, v0

    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_28
    return-void
.end method

.method getActiveView(I)Landroid/view/View;
    .registers 5

    .line 2382
    iget v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mFirstActivePosition:I

    sub-int/2addr p1, v0

    .line 2383
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    const/4 v1, 0x0

    if-ltz p1, :cond_10

    .line 2384
    array-length v2, v0

    if-ge p1, v2, :cond_10

    .line 2385
    aget-object v2, v0, p1

    .line 2386
    aput-object v1, v0, p1

    return-object v2

    :cond_10
    return-object v1
.end method

.method getScrapView(I)Landroid/view/View;
    .registers 5

    .line 2421
    iget v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    .line 2422
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    invoke-static {v0, p1}, Lzrc/widget/ZrcAbsListView;->retrieveFromScrap(Ljava/util/ArrayList;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 2424
    :cond_c
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v0, v0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v0

    if-ltz v0, :cond_22

    .line 2425
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    array-length v2, v1

    if-ge v0, v2, :cond_22

    .line 2426
    aget-object v0, v1, v0

    invoke-static {v0, p1}, Lzrc/widget/ZrcAbsListView;->retrieveFromScrap(Ljava/util/ArrayList;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_22
    const/4 p1, 0x0

    return-object p1
.end method

.method getTransientStateView(I)Landroid/view/View;
    .registers 5

    .line 2393
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v0, v0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v0, v0, Lzrc/widget/ZrcAbsListView;->mAdapterHasStableIds:Z

    if-eqz v0, :cond_26

    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    if-eqz v0, :cond_26

    .line 2395
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v0, v0, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v0

    .line 2396
    iget-object p1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    invoke-virtual {p1, v0, v1}, Landroidx/collection/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 2397
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    invoke-virtual {v2, v0, v1}, Landroidx/collection/LongSparseArray;->remove(J)V

    return-object p1

    .line 2400
    :cond_26
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    if-eqz v0, :cond_3e

    .line 2401
    invoke-virtual {v0, p1}, Landroidx/collection/SparseArrayCompat;->indexOfKey(I)I

    move-result p1

    if-ltz p1, :cond_3e

    .line 2403
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0, p1}, Landroidx/collection/SparseArrayCompat;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 2404
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v1, p1}, Landroidx/collection/SparseArrayCompat;->removeAt(I)V

    return-object v0

    :cond_3e
    const/4 p1, 0x0

    return-object p1
.end method

.method public markChildrenDirty()V
    .registers 8

    .line 2305
    iget v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1b

    .line 2306
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 2307
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v2, :cond_38

    .line 2309
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->forceLayout()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_1b
    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v0, :cond_38

    .line 2314
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v3, v3, v2

    .line 2315
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_27
    if-ge v5, v4, :cond_35

    .line 2317
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->forceLayout()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 2321
    :cond_38
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    if-eqz v0, :cond_51

    .line 2322
    invoke-virtual {v0}, Landroidx/collection/SparseArrayCompat;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_41
    if-ge v2, v0, :cond_51

    .line 2324
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v3, v2}, Landroidx/collection/SparseArrayCompat;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->forceLayout()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_41

    .line 2327
    :cond_51
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    if-eqz v0, :cond_69

    .line 2328
    invoke-virtual {v0}, Landroidx/collection/LongSparseArray;->size()I

    move-result v0

    :goto_59
    if-ge v1, v0, :cond_69

    .line 2330
    iget-object v2, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    invoke-virtual {v2, v1}, Landroidx/collection/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->forceLayout()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_59

    :cond_69
    return-void
.end method

.method reclaimScrapViews(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 2565
    iget v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    .line 2566
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_18

    .line 2569
    :cond_b
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v0, :cond_18

    .line 2571
    aget-object v3, v1, v2

    .line 2572
    invoke-interface {p1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_18
    :goto_18
    return-void
.end method

.method removeSkippedScrap()V
    .registers 6

    .line 2475
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mSkippedScrap:Ljava/util/ArrayList;

    if-nez v0, :cond_5

    return-void

    .line 2478
    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v0, :cond_1d

    .line 2480
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v4, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mSkippedScrap:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-static {v3, v4, v1}, Lzrc/widget/ZrcAbsListView;->access$2500(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 2482
    :cond_1d
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mSkippedScrap:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method scrapActiveViews()V
    .registers 12

    .line 2487
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    .line 2488
    iget-object v1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mRecyclerListener:Lzrc/widget/ZrcAbsListView$RecyclerListener;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    .line 2489
    :goto_b
    iget v4, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mViewTypeCount:I

    if-le v4, v2, :cond_11

    const/4 v4, 0x1

    goto :goto_12

    :cond_11
    const/4 v4, 0x0

    .line 2490
    :goto_12
    iget-object v5, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 2491
    array-length v6, v0

    sub-int/2addr v6, v2

    :goto_16
    if-ltz v6, :cond_a0

    .line 2493
    aget-object v2, v0, v6

    if-eqz v2, :cond_9c

    .line 2496
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Lzrc/widget/ZrcAbsListView$LayoutParams;

    .line 2497
    iget v8, v7, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    const/4 v9, 0x0

    .line 2498
    aput-object v9, v0, v6

    .line 2499
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x10

    if-lt v9, v10, :cond_32

    .line 2500
    invoke-virtual {v2}, Landroid/view/View;->hasTransientState()Z

    move-result v9

    goto :goto_33

    :cond_32
    const/4 v9, 0x0

    .line 2501
    :goto_33
    invoke-virtual {p0, v8}, Lzrc/widget/ZrcAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v10

    if-eqz v10, :cond_55

    if-eqz v9, :cond_3c

    goto :goto_55

    :cond_3c
    if-eqz v4, :cond_42

    .line 2526
    iget-object v5, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v5, v5, v8

    .line 2528
    :cond_42
    invoke-virtual {v2}, Landroid/view/View;->onStartTemporaryDetach()V

    .line 2529
    iget v8, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mFirstActivePosition:I

    add-int/2addr v8, v6

    iput v8, v7, Lzrc/widget/ZrcAbsListView$LayoutParams;->scrappedFromPosition:I

    .line 2530
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_9c

    .line 2532
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mRecyclerListener:Lzrc/widget/ZrcAbsListView$RecyclerListener;

    invoke-interface {v7, v2}, Lzrc/widget/ZrcAbsListView$RecyclerListener;->onMovedToScrapHeap(Landroid/view/View;)V

    goto :goto_9c

    :cond_55
    :goto_55
    const/4 v7, -0x2

    if-eq v8, v7, :cond_5f

    if-eqz v9, :cond_5f

    .line 2505
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v7, v2, v3}, Lzrc/widget/ZrcAbsListView;->access$2600(Lzrc/widget/ZrcAbsListView;Landroid/view/View;Z)V

    :cond_5f
    if-eqz v9, :cond_9c

    .line 2508
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v7, v7, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v7, :cond_89

    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-boolean v7, v7, Lzrc/widget/ZrcAbsListView;->mAdapterHasStableIds:Z

    if-eqz v7, :cond_89

    .line 2509
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    if-nez v7, :cond_78

    .line 2510
    new-instance v7, Landroidx/collection/LongSparseArray;

    invoke-direct {v7}, Landroidx/collection/LongSparseArray;-><init>()V

    iput-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    .line 2512
    :cond_78
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->this$0:Lzrc/widget/ZrcAbsListView;

    iget-object v7, v7, Lzrc/widget/ZrcAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    iget v8, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mFirstActivePosition:I

    add-int/2addr v8, v6

    .line 2513
    invoke-interface {v7, v8}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v7

    .line 2514
    iget-object v9, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViewsById:Landroidx/collection/LongSparseArray;

    invoke-virtual {v9, v7, v8, v2}, Landroidx/collection/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_9c

    .line 2516
    :cond_89
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    if-nez v7, :cond_94

    .line 2517
    new-instance v7, Landroidx/collection/SparseArrayCompat;

    invoke-direct {v7}, Landroidx/collection/SparseArrayCompat;-><init>()V

    iput-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    .line 2519
    :cond_94
    iget-object v7, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mTransientStateViews:Landroidx/collection/SparseArrayCompat;

    iget v8, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mFirstActivePosition:I

    add-int/2addr v8, v6

    invoke-virtual {v7, v8, v2}, Landroidx/collection/SparseArrayCompat;->put(ILjava/lang/Object;)V

    :cond_9c
    :goto_9c
    add-int/lit8 v6, v6, -0x1

    goto/16 :goto_16

    .line 2536
    :cond_a0
    invoke-direct {p0}, Lzrc/widget/ZrcAbsListView$RecycleBin;->pruneScrapViews()V

    return-void
.end method

.method setCacheColorHint(I)V
    .registers 9

    .line 2578
    iget v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1b

    .line 2579
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 2580
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v2, :cond_38

    .line 2582
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4, p1}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_1b
    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v0, :cond_38

    .line 2587
    iget-object v3, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v3, v3, v2

    .line 2588
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_27
    if-ge v5, v4, :cond_35

    .line 2590
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-virtual {v6, p1}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 2594
    :cond_38
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    .line 2595
    array-length v2, v0

    :goto_3b
    if-ge v1, v2, :cond_47

    .line 2597
    aget-object v3, v0, v1

    if-eqz v3, :cond_44

    .line 2599
    invoke-virtual {v3, p1}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    :cond_44
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    :cond_47
    return-void
.end method

.method public setViewTypeCount(I)V
    .registers 6

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1c

    .line 2295
    new-array v0, p1, [Ljava/util/ArrayList;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, p1, :cond_13

    .line 2297
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 2299
    :cond_13
    iput p1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mViewTypeCount:I

    .line 2300
    aget-object p1, v0, v1

    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 2301
    iput-object v0, p0, Lzrc/widget/ZrcAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    return-void

    .line 2292
    :cond_1c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can\'t have a viewTypeCount < 1"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public shouldRecycleViewType(I)Z
    .registers 2

    if-ltz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    return p1
.end method
