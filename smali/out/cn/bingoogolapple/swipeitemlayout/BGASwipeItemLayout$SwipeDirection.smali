.class public final enum Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;
.super Ljava/lang/Enum;
.source "BGASwipeItemLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SwipeDirection"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

.field public static final enum Left:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

.field public static final enum Right:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 685
    new-instance v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    const-string v1, "Left"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Left:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    new-instance v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    const-string v3, "Right"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->Right:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    const/4 v3, 0x2

    new-array v3, v3, [Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 684
    sput-object v3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->$VALUES:[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 684
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;
    .registers 2

    .line 684
    const-class v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    return-object p0
.end method

.method public static values()[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;
    .registers 1

    .line 684
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->$VALUES:[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    invoke-virtual {v0}, [Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$SwipeDirection;

    return-object v0
.end method
