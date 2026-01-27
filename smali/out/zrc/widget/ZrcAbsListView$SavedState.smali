.class Lzrc/widget/ZrcAbsListView$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "ZrcAbsListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lzrc/widget/ZrcAbsListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SavedState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lzrc/widget/ZrcAbsListView$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mFirstPosition:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1923
    new-instance v0, Lzrc/widget/ZrcAbsListView$SavedState$1;

    invoke-direct {v0}, Lzrc/widget/ZrcAbsListView$SavedState$1;-><init>()V

    sput-object v0, Lzrc/widget/ZrcAbsListView$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 1941
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 1942
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lzrc/widget/ZrcAbsListView$SavedState;->mFirstPosition:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lzrc/widget/ZrcAbsListView$1;)V
    .registers 3

    .line 1922
    invoke-direct {p0, p1}, Lzrc/widget/ZrcAbsListView$SavedState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;)V
    .registers 2

    .line 1937
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method

.method static synthetic access$1100(Lzrc/widget/ZrcAbsListView$SavedState;)I
    .registers 1

    .line 1922
    iget p0, p0, Lzrc/widget/ZrcAbsListView$SavedState;->mFirstPosition:I

    return p0
.end method

.method static synthetic access$1102(Lzrc/widget/ZrcAbsListView$SavedState;I)I
    .registers 2

    .line 1922
    iput p1, p0, Lzrc/widget/ZrcAbsListView$SavedState;->mFirstPosition:I

    return p1
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 1955
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AbsListView.SavedState{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1956
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " firstPosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lzrc/widget/ZrcAbsListView$SavedState;->mFirstPosition:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1948
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1949
    iget p2, p0, Lzrc/widget/ZrcAbsListView$SavedState;->mFirstPosition:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
