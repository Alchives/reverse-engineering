.class Lzrc/widget/ZrcAbsListView$FlingRunnable$1;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lzrc/widget/ZrcAbsListView$FlingRunnable;-><init>(Lzrc/widget/ZrcAbsListView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lzrc/widget/ZrcAbsListView$FlingRunnable;

.field final synthetic val$this$0:Lzrc/widget/ZrcAbsListView;


# direct methods
.method constructor <init>(Lzrc/widget/ZrcAbsListView$FlingRunnable;Lzrc/widget/ZrcAbsListView;)V
    .registers 3

    .line 2097
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable$1;->this$1:Lzrc/widget/ZrcAbsListView$FlingRunnable;

    iput-object p2, p0, Lzrc/widget/ZrcAbsListView$FlingRunnable$1;->val$this$0:Lzrc/widget/ZrcAbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .registers 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    mul-float v1, p1, p1

    mul-float v1, v1, p1

    mul-float v1, v1, p1

    mul-float v1, v1, p1

    add-float/2addr v1, v0

    return v1
.end method
