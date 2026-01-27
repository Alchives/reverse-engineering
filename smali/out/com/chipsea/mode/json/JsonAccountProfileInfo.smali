.class public Lcom/chipsea/mode/json/JsonAccountProfileInfo;
.super Ljava/lang/Object;
.source "JsonAccountProfileInfo.java"


# instance fields
.field private lastsync:J

.field private mdata:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation
.end field

.field private role_id:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType()Ljava/lang/reflect/Type;
    .registers 1

    .line 18
    new-instance v0, Lcom/chipsea/mode/json/JsonAccountProfileInfo$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/JsonAccountProfileInfo$1;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonAccountProfileInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    return-object v0
.end method

.method public static gson(Ljava/lang/Object;)Lcom/chipsea/mode/json/JsonAccountProfileInfo;
    .registers 3

    .line 45
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 46
    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-class v1, Lcom/chipsea/mode/json/JsonAccountProfileInfo;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;

    return-object p0
.end method


# virtual methods
.method public getLastsync()J
    .registers 3

    .line 29
    iget-wide v0, p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->lastsync:J

    return-wide v0
.end method

.method public getMdata()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->mdata:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getRole_id()I
    .registers 2

    .line 22
    iget v0, p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->role_id:I

    return v0
.end method

.method public setLastsync(J)V
    .registers 3

    .line 33
    iput-wide p1, p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->lastsync:J

    return-void
.end method

.method public setMdata(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->mdata:Ljava/util/ArrayList;

    return-void
.end method

.method public setRole_id(I)V
    .registers 2

    .line 26
    iput p1, p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->role_id:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonAccountProfileInfo{role_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->role_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lastsync="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->lastsync:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mdata="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonAccountProfileInfo;->mdata:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
