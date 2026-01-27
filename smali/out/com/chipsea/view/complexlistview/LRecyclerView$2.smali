.class synthetic Lcom/chipsea/view/complexlistview/LRecyclerView$2;
.super Ljava/lang/Object;
.source "LRecyclerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/complexlistview/LRecyclerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$chipsea$view$complexlistview$LRecyclerView$LAYOUT_MANAGER_TYPE:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 94
    invoke-static {}, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->values()[Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/chipsea/view/complexlistview/LRecyclerView$2;->$SwitchMap$com$chipsea$view$complexlistview$LRecyclerView$LAYOUT_MANAGER_TYPE:[I

    :try_start_9
    sget-object v1, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->LINEAR:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    invoke-virtual {v1}, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/chipsea/view/complexlistview/LRecyclerView$2;->$SwitchMap$com$chipsea$view$complexlistview$LRecyclerView$LAYOUT_MANAGER_TYPE:[I

    sget-object v1, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->GRID:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    invoke-virtual {v1}, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/chipsea/view/complexlistview/LRecyclerView$2;->$SwitchMap$com$chipsea$view$complexlistview$LRecyclerView$LAYOUT_MANAGER_TYPE:[I

    sget-object v1, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->STAGGERED_GRID:Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;

    invoke-virtual {v1}, Lcom/chipsea/view/complexlistview/LRecyclerView$LAYOUT_MANAGER_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method
