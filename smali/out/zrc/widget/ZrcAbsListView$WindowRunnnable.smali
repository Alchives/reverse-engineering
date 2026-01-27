.class Lzrc/widget/ZrcAbsListView$WindowRunnnable;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lzrc/widget/ZrcAbsListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WindowRunnnable"
.end annotation


# instance fields
.field private mOriginalAttachCount:I

.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;


# direct methods
.method private constructor <init>(Lzrc/widget/ZrcAbsListView;)V
    .registers 2

    .line 1987
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$WindowRunnnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lzrc/widget/ZrcAbsListView;Lzrc/widget/ZrcAbsListView$1;)V
    .registers 3

    .line 1987
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAbsListView$WindowRunnnable;-><init>(Lzrc/widget/ZrcAbsListView;)V

    return-void
.end method


# virtual methods
.method public rememberWindowAttachCount()V
    .registers 2

    .line 1991
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$WindowRunnnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$1300(Lzrc/widget/ZrcAbsListView;)I

    move-result v0

    iput v0, p0, Lzrc/widget/ZrcAbsListView$WindowRunnnable;->mOriginalAttachCount:I

    return-void
.end method

.method public sameWindow()Z
    .registers 3

    .line 1995
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$WindowRunnnable;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$1400(Lzrc/widget/ZrcAbsListView;)I

    move-result v0

    iget v1, p0, Lzrc/widget/ZrcAbsListView$WindowRunnnable;->mOriginalAttachCount:I

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method
