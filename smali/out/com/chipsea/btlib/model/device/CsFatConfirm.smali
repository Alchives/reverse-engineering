.class public Lcom/chipsea/btlib/model/device/CsFatConfirm;
.super Ljava/lang/Object;
.source "CsFatConfirm.java"


# instance fields
.field private matchedRoleList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private scaleProperty:B

.field private scaleWeight:Ljava/lang/String;

.field private weight:D


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMatchedRoleList()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/chipsea/btlib/model/device/CsFatConfirm;->matchedRoleList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getScaleProperty()B
    .registers 2

    .line 23
    iget-byte v0, p0, Lcom/chipsea/btlib/model/device/CsFatConfirm;->scaleProperty:B

    return v0
.end method

.method public getScaleWeight()Ljava/lang/String;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/chipsea/btlib/model/device/CsFatConfirm;->scaleWeight:Ljava/lang/String;

    return-object v0
.end method

.method public getWeight()D
    .registers 3

    .line 15
    iget-wide v0, p0, Lcom/chipsea/btlib/model/device/CsFatConfirm;->weight:D

    return-wide v0
.end method

.method public setMatchedRoleList(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lcom/chipsea/btlib/model/device/CsFatConfirm;->matchedRoleList:Ljava/util/ArrayList;

    return-void
.end method

.method public setScaleProperty(B)V
    .registers 2

    .line 27
    iput-byte p1, p0, Lcom/chipsea/btlib/model/device/CsFatConfirm;->scaleProperty:B

    return-void
.end method

.method public setScaleWeight(Ljava/lang/String;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/chipsea/btlib/model/device/CsFatConfirm;->scaleWeight:Ljava/lang/String;

    return-void
.end method

.method public setWeight(D)V
    .registers 5

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v0

    .line 19
    iput-wide p1, p0, Lcom/chipsea/btlib/model/device/CsFatConfirm;->weight:D

    return-void
.end method
