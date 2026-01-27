.class Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$4;
.super Ljava/lang/Object;
.source "BGASwipeItemLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;


# direct methods
.method constructor <init>(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)V
    .registers 2

    .line 319
    iput-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$4;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 322
    iget-object v0, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$4;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->setPressed(Z)V

    return-void
.end method
