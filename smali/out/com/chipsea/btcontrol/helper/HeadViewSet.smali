.class public abstract Lcom/chipsea/btcontrol/helper/HeadViewSet;
.super Ljava/lang/Object;
.source "HeadViewSet.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onLockRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
.end method

.method public abstract setBLEState(ILjava/lang/String;I)V
.end method

.method public abstract setRoleView(Lcom/chipsea/mode/RoleInfo;)V
.end method

.method public abstract showWeightState(Lcom/chipsea/mode/RoleDataInfo;)V
.end method
