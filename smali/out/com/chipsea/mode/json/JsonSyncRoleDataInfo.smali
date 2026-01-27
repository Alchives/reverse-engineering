.class public Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;
.super Ljava/lang/Object;
.source "JsonSyncRoleDataInfo.java"


# static fields
.field public static final ACTION:Ljava/lang/String; = "m=Profile&a=syncAndCalculate"

.field public static final KEY:Ljava/lang/String; = "syncAndCalculate"


# instance fields
.field private account_id:I

.field private role_data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation
.end field

.field private role_id:I

.field private sync_time:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAccount_id()I
    .registers 2

    .line 28
    iget v0, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->account_id:I

    return v0
.end method

.method public getRole_data()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->role_data:Ljava/util/List;

    return-object v0
.end method

.method public getRole_id()I
    .registers 2

    .line 36
    iget v0, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->role_id:I

    return v0
.end method

.method public getSync_time()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->sync_time:Ljava/lang/String;

    return-object v0
.end method

.method public setAccount_id(I)V
    .registers 2

    .line 32
    iput p1, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->account_id:I

    return-void
.end method

.method public setRole_data(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 24
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->role_data:Ljava/util/List;

    return-void
.end method

.method public setRole_id(I)V
    .registers 2

    .line 40
    iput p1, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->role_id:I

    return-void
.end method

.method public setSync_time(Ljava/lang/String;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->sync_time:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonSaveWeighInfo [account_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->account_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", role_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->role_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sync_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->sync_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", role_data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonSyncRoleDataInfo;->role_data:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
