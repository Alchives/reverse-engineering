.class final Lcom/chipsea/mode/json/WeightTmpEntity$1;
.super Ljava/lang/Object;
.source "WeightTmpEntity.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/mode/json/WeightTmpEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/chipsea/mode/json/WeightTmpEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/chipsea/mode/json/WeightTmpEntity;
    .registers 3

    .line 132
    new-instance v0, Lcom/chipsea/mode/json/WeightTmpEntity;

    invoke-direct {v0, p1}, Lcom/chipsea/mode/json/WeightTmpEntity;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 129
    invoke-virtual {p0, p1}, Lcom/chipsea/mode/json/WeightTmpEntity$1;->createFromParcel(Landroid/os/Parcel;)Lcom/chipsea/mode/json/WeightTmpEntity;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/chipsea/mode/json/WeightTmpEntity;
    .registers 2

    .line 137
    new-array p1, p1, [Lcom/chipsea/mode/json/WeightTmpEntity;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 129
    invoke-virtual {p0, p1}, Lcom/chipsea/mode/json/WeightTmpEntity$1;->newArray(I)[Lcom/chipsea/mode/json/WeightTmpEntity;

    move-result-object p1

    return-object p1
.end method
