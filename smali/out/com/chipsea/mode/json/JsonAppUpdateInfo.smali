.class public Lcom/chipsea/mode/json/JsonAppUpdateInfo;
.super Ljava/lang/Object;
.source "JsonAppUpdateInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final JSON_APP_UPDATE_FLAG:Ljava/lang/String; = "JsonAppUpdateInfo"

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private company_id:I

.field private content:Ljava/lang/String;

.field private id:I

.field private region:Ljava/lang/String;

.field private required:Ljava/lang/String;

.field private system_version:Ljava/lang/String;

.field private upgrade_time:Ljava/lang/String;

.field private url:Ljava/lang/String;

.field private version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType()Ljava/lang/reflect/Type;
    .registers 1

    .line 61
    new-instance v0, Lcom/chipsea/mode/json/JsonAppUpdateInfo$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/JsonAppUpdateInfo$1;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonAppUpdateInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    return-object v0
.end method

.method public static gson(Ljava/lang/Object;)Lcom/chipsea/mode/json/JsonAppUpdateInfo;
    .registers 3

    .line 121
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 122
    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 123
    const-class v1, Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;

    return-object p0
.end method


# virtual methods
.method public getCompany_id()I
    .registers 2

    .line 65
    iget v0, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->company_id:I

    return v0
.end method

.method public getContent()Ljava/lang/String;
    .registers 2

    .line 73
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .registers 2

    .line 89
    iget v0, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->id:I

    return v0
.end method

.method public getRegion()Ljava/lang/String;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->region:Ljava/lang/String;

    return-object v0
.end method

.method public getRequired()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->required:Ljava/lang/String;

    return-object v0
.end method

.method public getSystem_version()Ljava/lang/String;
    .registers 2

    .line 81
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->system_version:Ljava/lang/String;

    return-object v0
.end method

.method public getUpgrade_time()Ljava/lang/String;
    .registers 2

    .line 113
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->upgrade_time:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .registers 2

    .line 105
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->url:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->version:Ljava/lang/String;

    return-object v0
.end method

.method public setCompany_id(I)V
    .registers 2

    .line 69
    iput p1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->company_id:I

    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .registers 2

    .line 77
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->content:Ljava/lang/String;

    return-void
.end method

.method public setId(I)V
    .registers 2

    .line 93
    iput p1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->id:I

    return-void
.end method

.method public setRegion(Ljava/lang/String;)V
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->region:Ljava/lang/String;

    return-void
.end method

.method public setRequired(Ljava/lang/String;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->required:Ljava/lang/String;

    return-void
.end method

.method public setSystem_version(Ljava/lang/String;)V
    .registers 2

    .line 85
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->system_version:Ljava/lang/String;

    return-void
.end method

.method public setUpgrade_time(Ljava/lang/String;)V
    .registers 2

    .line 117
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->upgrade_time:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .registers 2

    .line 109
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->url:Ljava/lang/String;

    return-void
.end method

.method public setVersion(Ljava/lang/String;)V
    .registers 2

    .line 101
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->version:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonAppUpdateInfo{company_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->company_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", region=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->region:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", required=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->required:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", version=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->version:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", url=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", upgrade_time=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->upgrade_time:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", content=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->content:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", system_version=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->system_version:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/json/JsonAppUpdateInfo;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
