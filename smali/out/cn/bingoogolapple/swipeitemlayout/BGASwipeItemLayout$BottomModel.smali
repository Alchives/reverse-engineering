.class public final enum Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;
.super Ljava/lang/Enum;
.source "BGASwipeItemLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BottomModel"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

.field public static final enum LayDown:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

.field public static final enum PullOut:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 689
    new-instance v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    const-string v1, "PullOut"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->PullOut:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    new-instance v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    const-string v3, "LayDown"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->LayDown:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    const/4 v3, 0x2

    new-array v3, v3, [Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 688
    sput-object v3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->$VALUES:[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 688
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;
    .registers 2

    .line 688
    const-class v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    return-object p0
.end method

.method public static values()[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;
    .registers 1

    .line 688
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->$VALUES:[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    invoke-virtual {v0}, [Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$BottomModel;

    return-object v0
.end method
