.class public Lcom/chipsea/mode/json/JsonRoleDataIdInfo;
.super Ljava/lang/Object;
.source "JsonRoleDataIdInfo.java"


# instance fields
.field private added:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List;",
            ">;"
        }
    .end annotation
.end field

.field private deleted:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List;",
            ">;"
        }
    .end annotation
.end field

.field private lastsync:J

.field private role_id:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType()Ljava/lang/reflect/Type;
    .registers 1

    .line 43
    new-instance v0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo$1;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    return-object v0
.end method

.method public static gson(Ljava/lang/Object;)Lcom/chipsea/mode/json/JsonRoleDataIdInfo;
    .registers 4

    .line 73
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    const-class v1, Ljava/lang/Double;

    new-instance v2, Lcom/chipsea/mode/json/JsonRoleDataIdInfo$2;

    invoke-direct {v2}, Lcom/chipsea/mode/json/JsonRoleDataIdInfo$2;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    .line 85
    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 87
    const-class v1, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;

    return-object p0
.end method


# virtual methods
.method public getAdded()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->added:Ljava/util/List;

    return-object v0
.end method

.method public getDeleted()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->deleted:Ljava/util/List;

    return-object v0
.end method

.method public getLastsync()J
    .registers 3

    .line 46
    iget-wide v0, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->lastsync:J

    return-wide v0
.end method

.method public getRole_id()J
    .registers 3

    .line 35
    iget-wide v0, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->role_id:J

    return-wide v0
.end method

.method public setAdded(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List;",
            ">;)V"
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->added:Ljava/util/List;

    return-void
.end method

.method public setDeleted(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List;",
            ">;)V"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->deleted:Ljava/util/List;

    return-void
.end method

.method public setLastsync(J)V
    .registers 3

    .line 50
    iput-wide p1, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->lastsync:J

    return-void
.end method

.method public setRole_id(J)V
    .registers 3

    .line 39
    iput-wide p1, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->role_id:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonRoleDataIdInfo{role_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->role_id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lastsync="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->lastsync:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", added="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->added:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", deleted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonRoleDataIdInfo;->deleted:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
