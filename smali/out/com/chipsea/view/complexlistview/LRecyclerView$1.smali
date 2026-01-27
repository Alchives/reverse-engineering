.class Lcom/chipsea/view/complexlistview/LRecyclerView$1;
.super Ljava/lang/Object;
.source "LRecyclerView.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/complexlistview/LRecyclerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/complexlistview/LRecyclerView;


# direct methods
.method constructor <init>(Lcom/chipsea/view/complexlistview/LRecyclerView;)V
    .registers 2

    .line 139
    iput-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView$1;->this$0:Lcom/chipsea/view/complexlistview/LRecyclerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 3

    .line 143
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x100

    if-ne p1, v0, :cond_17

    .line 144
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView$1;->this$0:Lcom/chipsea/view/complexlistview/LRecyclerView;

    invoke-static {p1}, Lcom/chipsea/view/complexlistview/LRecyclerView;->access$000(Lcom/chipsea/view/complexlistview/LRecyclerView;)I

    move-result p1

    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_17

    .line 145
    iget-object p1, p0, Lcom/chipsea/view/complexlistview/LRecyclerView$1;->this$0:Lcom/chipsea/view/complexlistview/LRecyclerView;

    const/16 v0, 0x3ec

    invoke-virtual {p1, v0}, Lcom/chipsea/view/complexlistview/LRecyclerView;->setLoadState(I)V

    :cond_17
    const/4 p1, 0x1

    return p1
.end method
