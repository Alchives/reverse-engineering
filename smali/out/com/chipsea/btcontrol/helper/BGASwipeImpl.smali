.class public Lcom/chipsea/btcontrol/helper/BGASwipeImpl;
.super Ljava/lang/Object;
.source "BGASwipeImpl.java"


# static fields
.field private static bgaSwipe:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;


# instance fields
.field private mOpenedSil:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->mOpenedSil:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/helper/BGASwipeImpl;)Ljava/util/List;
    .registers 1

    .line 14
    iget-object p0, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->mOpenedSil:Ljava/util/List;

    return-object p0
.end method

.method public static create()Lcom/chipsea/btcontrol/helper/BGASwipeImpl;
    .registers 2

    .line 20
    sget-object v0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->bgaSwipe:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    if-nez v0, :cond_17

    .line 21
    const-class v0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    monitor-enter v0

    .line 22
    :try_start_7
    sget-object v1, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->bgaSwipe:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    if-nez v1, :cond_12

    .line 23
    new-instance v1, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;-><init>()V

    sput-object v1, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->bgaSwipe:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    .line 25
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 27
    :cond_17
    :goto_17
    sget-object v0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->bgaSwipe:Lcom/chipsea/btcontrol/helper/BGASwipeImpl;

    return-object v0
.end method


# virtual methods
.method public addBGASwipeItemLayout(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 3

    .line 31
    new-instance v0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/BGASwipeImpl$1;-><init>(Lcom/chipsea/btcontrol/helper/BGASwipeImpl;)V

    invoke-virtual {p1, v0}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setDelegate(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BGASwipeItemLayoutDelegate;)V

    return-void
.end method

.method public closeOpenedSwipeItemLayout()V
    .registers 3

    .line 58
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->mOpenedSil:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    .line 59
    invoke-virtual {v1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->close()V

    goto :goto_6

    .line 61
    :cond_16
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->mOpenedSil:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public closeOpenedSwipeItemLayoutWithAnim()V
    .registers 3

    .line 51
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->mOpenedSil:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    .line 52
    invoke-virtual {v1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->closeWithAnim()V

    goto :goto_6

    .line 54
    :cond_16
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/BGASwipeImpl;->mOpenedSil:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method
