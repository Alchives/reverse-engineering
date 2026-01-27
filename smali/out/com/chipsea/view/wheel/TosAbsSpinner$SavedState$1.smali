.class final Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState$1;
.super Ljava/lang/Object;
.source "TosAbsSpinner.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 468
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;
    .registers 4

    .line 470
    new-instance v0, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;-><init>(Landroid/os/Parcel;Lcom/chipsea/view/wheel/TosAbsSpinner$1;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 468
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState$1;->createFromParcel(Landroid/os/Parcel;)Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;
    .registers 2

    .line 474
    new-array p1, p1, [Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 468
    invoke-virtual {p0, p1}, Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState$1;->newArray(I)[Lcom/chipsea/view/wheel/TosAbsSpinner$SavedState;

    move-result-object p1

    return-object p1
.end method
