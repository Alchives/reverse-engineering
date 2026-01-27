.class public Lcom/chipsea/mode/HeadInfo;
.super Ljava/lang/Object;
.source "HeadInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private device_id:Ljava/lang/String;

.field private token:Ljava/lang/String;

.field private token_expirytime:Ljava/lang/String;

.field private user_agent:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDevice_id()Ljava/lang/String;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/chipsea/mode/HeadInfo;->device_id:Ljava/lang/String;

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/chipsea/mode/HeadInfo;->token:Ljava/lang/String;

    return-object v0
.end method

.method public getToken_expirytime()Ljava/lang/String;
    .registers 2

    .line 27
    iget-object v0, p0, Lcom/chipsea/mode/HeadInfo;->token_expirytime:Ljava/lang/String;

    return-object v0
.end method

.method public getUser_agent()Ljava/lang/String;
    .registers 2

    .line 43
    iget-object v0, p0, Lcom/chipsea/mode/HeadInfo;->user_agent:Ljava/lang/String;

    return-object v0
.end method

.method public setDevice_id(Ljava/lang/String;)V
    .registers 2

    .line 39
    iput-object p1, p0, Lcom/chipsea/mode/HeadInfo;->device_id:Ljava/lang/String;

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .registers 2

    .line 23
    iput-object p1, p0, Lcom/chipsea/mode/HeadInfo;->token:Ljava/lang/String;

    return-void
.end method

.method public setToken_expirytime(Ljava/lang/String;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcom/chipsea/mode/HeadInfo;->token_expirytime:Ljava/lang/String;

    return-void
.end method

.method public setUser_agent(Ljava/lang/String;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lcom/chipsea/mode/HeadInfo;->user_agent:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HeadInfo [token="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/HeadInfo;->token:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", token_expirytime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/HeadInfo;->token_expirytime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", device_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/HeadInfo;->device_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", user_agent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/HeadInfo;->user_agent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
