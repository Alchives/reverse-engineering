.class Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$2;
.super Ljava/lang/Object;
.source "BGASwipeItemLayout.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->onAttachedToWindow()V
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

    .line 184
    iput-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$2;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 2

    .line 187
    iget-object p1, p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$2;->this$0:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;

    invoke-static {p1}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;->access$100(Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;)Z

    const/4 p1, 0x1

    return p1
.end method
