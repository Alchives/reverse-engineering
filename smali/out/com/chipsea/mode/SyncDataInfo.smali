.class public Lcom/chipsea/mode/SyncDataInfo;
.super Ljava/lang/Object;
.source "SyncDataInfo.java"


# instance fields
.field private account_id:J

.field private end:J

.field private lastsync:J

.field private role_id:J

.field private start:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAccount_id()J
    .registers 3

    .line 34
    iget-wide v0, p0, Lcom/chipsea/mode/SyncDataInfo;->account_id:J

    return-wide v0
.end method

.method public getEnd()J
    .registers 3

    .line 15
    iget-wide v0, p0, Lcom/chipsea/mode/SyncDataInfo;->end:J

    return-wide v0
.end method

.method public getLastsync()J
    .registers 3

    .line 50
    iget-wide v0, p0, Lcom/chipsea/mode/SyncDataInfo;->lastsync:J

    return-wide v0
.end method

.method public getRole_id()J
    .registers 3

    .line 42
    iget-wide v0, p0, Lcom/chipsea/mode/SyncDataInfo;->role_id:J

    return-wide v0
.end method

.method public getStart()J
    .registers 3

    .line 58
    iget-wide v0, p0, Lcom/chipsea/mode/SyncDataInfo;->start:J

    return-wide v0
.end method

.method public setAccount_id(I)V
    .registers 4

    int-to-long v0, p1

    .line 38
    iput-wide v0, p0, Lcom/chipsea/mode/SyncDataInfo;->account_id:J

    return-void
.end method

.method public setEnd(J)V
    .registers 3

    .line 30
    iput-wide p1, p0, Lcom/chipsea/mode/SyncDataInfo;->end:J

    return-void
.end method

.method public setLastsync(J)V
    .registers 3

    .line 54
    iput-wide p1, p0, Lcom/chipsea/mode/SyncDataInfo;->lastsync:J

    return-void
.end method

.method public setRole_id(J)V
    .registers 3

    .line 46
    iput-wide p1, p0, Lcom/chipsea/mode/SyncDataInfo;->role_id:J

    return-void
.end method

.method public setStart(J)V
    .registers 3

    .line 62
    iput-wide p1, p0, Lcom/chipsea/mode/SyncDataInfo;->start:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SyncDataInfo{account_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/SyncDataInfo;->account_id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", role_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/SyncDataInfo;->role_id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lastsync="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/SyncDataInfo;->lastsync:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/SyncDataInfo;->start:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", end="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/SyncDataInfo;->end:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
