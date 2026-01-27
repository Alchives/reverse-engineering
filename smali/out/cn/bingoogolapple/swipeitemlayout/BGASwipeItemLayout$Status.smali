.class public final enum Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;
.super Ljava/lang/Enum;
.source "BGASwipeItemLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

.field public static final enum Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

.field public static final enum Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

.field public static final enum Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 693
    new-instance v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    const-string v1, "Opened"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Opened:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    new-instance v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    const-string v3, "Closed"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Closed:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    new-instance v3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    const-string v5, "Moving"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->Moving:Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    const/4 v5, 0x3

    new-array v5, v5, [Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 692
    sput-object v5, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->$VALUES:[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 692
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;
    .registers 2

    .line 692
    const-class v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    return-object p0
.end method

.method public static values()[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;
    .registers 1

    .line 692
    sget-object v0, Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->$VALUES:[Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    invoke-virtual {v0}, [Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/bingoogolapple/swipeitemlayout/BGASwipeItemLayout$Status;

    return-object v0
.end method
