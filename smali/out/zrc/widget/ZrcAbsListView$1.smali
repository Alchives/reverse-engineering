.class Lzrc/widget/ZrcAbsListView$1;
.super Ljava/lang/Object;
.source "ZrcAbsListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lzrc/widget/ZrcAbsListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lzrc/widget/ZrcAbsListView;


# direct methods
.method constructor <init>(Lzrc/widget/ZrcAbsListView;)V
    .registers 2

    .line 123
    iput-object p1, p0, Lzrc/widget/ZrcAbsListView$1;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 126
    iget-object v0, p0, Lzrc/widget/ZrcAbsListView$1;->this$0:Lzrc/widget/ZrcAbsListView;

    invoke-static {v0}, Lzrc/widget/ZrcAbsListView;->access$000(Lzrc/widget/ZrcAbsListView;)Lzrc/widget/Headable;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lzrc/widget/Headable;->stateChange(ILjava/lang/String;)V

    return-void
.end method
