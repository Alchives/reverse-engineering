.class public interface abstract Lcom/chipsea/btcontrol/helper/BLEController$OnBlEChangeListener;
.super Ljava/lang/Object;
.source "BLEController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/helper/BLEController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnBlEChangeListener"
.end annotation


# virtual methods
.method public abstract onBound(Lcom/chipsea/mode/ScaleInfo;Ljava/lang/String;I)V
.end method

.method public abstract onDataChange(ZLcom/chipsea/mode/RoleDataInfo;)V
.end method

.method public abstract onMachRole(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onStateChange(ILjava/lang/String;I)V
.end method

.method public abstract syncHistoryEnd(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation
.end method
