.class public Lcom/chipsea/mode/PushInfo;
.super Ljava/lang/Object;
.source "PushInfo.java"


# instance fields
.field private categories:I

.field private cover:Ljava/lang/String;

.field private id:I

.field private localUrl:Ljava/lang/String;

.field private preview:Z

.field private title:Ljava/lang/String;

.field private ts:J

.field private uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCategories()I
    .registers 2

    .line 63
    iget v0, p0, Lcom/chipsea/mode/PushInfo;->categories:I

    return v0
.end method

.method public getCover()Ljava/lang/String;
    .registers 2

    .line 47
    iget-object v0, p0, Lcom/chipsea/mode/PushInfo;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .registers 2

    .line 31
    iget v0, p0, Lcom/chipsea/mode/PushInfo;->id:I

    return v0
.end method

.method public getLocalUrl()Ljava/lang/String;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/chipsea/mode/PushInfo;->localUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/chipsea/mode/PushInfo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getTs()J
    .registers 3

    .line 39
    iget-wide v0, p0, Lcom/chipsea/mode/PushInfo;->ts:J

    return-wide v0
.end method

.method public getUri()Ljava/lang/String;
    .registers 2

    .line 55
    iget-object v0, p0, Lcom/chipsea/mode/PushInfo;->uri:Ljava/lang/String;

    return-object v0
.end method

.method public isPreview()Z
    .registers 2

    .line 15
    iget-boolean v0, p0, Lcom/chipsea/mode/PushInfo;->preview:Z

    return v0
.end method

.method public setCategories(I)V
    .registers 2

    .line 67
    iput p1, p0, Lcom/chipsea/mode/PushInfo;->categories:I

    return-void
.end method

.method public setCover(Ljava/lang/String;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lcom/chipsea/mode/PushInfo;->cover:Ljava/lang/String;

    return-void
.end method

.method public setId(I)V
    .registers 2

    .line 35
    iput p1, p0, Lcom/chipsea/mode/PushInfo;->id:I

    return-void
.end method

.method public setLocalUrl(Ljava/lang/String;)V
    .registers 2

    .line 27
    iput-object p1, p0, Lcom/chipsea/mode/PushInfo;->localUrl:Ljava/lang/String;

    return-void
.end method

.method public setPreview(Z)V
    .registers 2

    .line 19
    iput-boolean p1, p0, Lcom/chipsea/mode/PushInfo;->preview:Z

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 2

    .line 75
    iput-object p1, p0, Lcom/chipsea/mode/PushInfo;->title:Ljava/lang/String;

    return-void
.end method

.method public setTs(J)V
    .registers 3

    .line 43
    iput-wide p1, p0, Lcom/chipsea/mode/PushInfo;->ts:J

    return-void
.end method

.method public setUri(Ljava/lang/String;)V
    .registers 2

    .line 59
    iput-object p1, p0, Lcom/chipsea/mode/PushInfo;->uri:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PushInfo [id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/PushInfo;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cover="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/PushInfo;->cover:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", localUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/PushInfo;->localUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/PushInfo;->uri:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", categories="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/PushInfo;->categories:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/PushInfo;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/PushInfo;->ts:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", preview="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/chipsea/mode/PushInfo;->preview:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
