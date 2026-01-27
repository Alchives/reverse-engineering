.class public Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;
.super Ljava/lang/Object;
.source "RoleDataItemParamSet.java"

# interfaces
.implements Lcom/chipsea/mode/BaseInfo;


# instance fields
.field private itemParams:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
            ">;"
        }
    .end annotation
.end field

.field private time:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemParams()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
            ">;"
        }
    .end annotation

    .line 17
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;->itemParams:Ljava/util/List;

    return-object v0
.end method

.method public getTime()Ljava/lang/String;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;->time:Ljava/lang/String;

    return-object v0
.end method

.method public setItemParams(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
            ">;)V"
        }
    .end annotation

    .line 21
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;->itemParams:Ljava/util/List;

    return-void
.end method

.method public setTime(Ljava/lang/String;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;->time:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RoleDataItemParamSet{itemParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;->itemParams:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", time=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/helper/RoleDataItemParamSet;->time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
