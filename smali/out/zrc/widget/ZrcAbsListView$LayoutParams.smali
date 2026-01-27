.class public Lzrc/widget/ZrcAbsListView$LayoutParams;
.super Landroid/view/ViewGroup$LayoutParams;
.source "ZrcAbsListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lzrc/widget/ZrcAbsListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LayoutParams"
.end annotation


# instance fields
.field forceAdd:Z

.field itemId:J

.field recycledHeaderFooter:Z

.field scrappedFromPosition:I

.field viewType:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 1974
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const-wide/16 p1, -0x1

    .line 1967
    iput-wide p1, p0, Lzrc/widget/ZrcAbsListView$LayoutParams;->itemId:J

    return-void
.end method

.method public constructor <init>(III)V
    .registers 4

    .line 1978
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const-wide/16 p1, -0x1

    .line 1967
    iput-wide p1, p0, Lzrc/widget/ZrcAbsListView$LayoutParams;->itemId:J

    .line 1979
    iput p3, p0, Lzrc/widget/ZrcAbsListView$LayoutParams;->viewType:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 1970
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-wide/16 p1, -0x1

    .line 1967
    iput-wide p1, p0, Lzrc/widget/ZrcAbsListView$LayoutParams;->itemId:J

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .registers 4

    .line 1983
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const-wide/16 v0, -0x1

    .line 1967
    iput-wide v0, p0, Lzrc/widget/ZrcAbsListView$LayoutParams;->itemId:J

    return-void
.end method
