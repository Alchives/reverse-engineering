.class public Lcom/chipsea/mode/json/JsonRoleInfo;
.super Ljava/lang/Object;
.source "JsonRoleInfo.java"


# instance fields
.field private birthday:Ljava/lang/String;

.field private height:Ljava/lang/String;

.field private icon_image_path:Ljava/lang/String;

.field private modify_time:Ljava/lang/String;

.field private nickname:Ljava/lang/String;

.field private sex:Ljava/lang/String;

.field private weight_goal:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType()Ljava/lang/reflect/Type;
    .registers 1

    .line 18
    new-instance v0, Lcom/chipsea/mode/json/JsonRoleInfo$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/JsonRoleInfo$1;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonRoleInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getBirthday()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->birthday:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()Ljava/lang/String;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->height:Ljava/lang/String;

    return-object v0
.end method

.method public getIcon_image_path()Ljava/lang/String;
    .registers 2

    .line 21
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->icon_image_path:Ljava/lang/String;

    return-object v0
.end method

.method public getModify_time()Ljava/lang/String;
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->modify_time:Ljava/lang/String;

    return-object v0
.end method

.method public getNickname()Ljava/lang/String;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->nickname:Ljava/lang/String;

    return-object v0
.end method

.method public getSex()Ljava/lang/String;
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->sex:Ljava/lang/String;

    return-object v0
.end method

.method public getWeight_goal()Ljava/lang/String;
    .registers 2

    .line 69
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->weight_goal:Ljava/lang/String;

    return-object v0
.end method

.method public setBirthday(Ljava/lang/String;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->birthday:Ljava/lang/String;

    return-void
.end method

.method public setHeight(Ljava/lang/String;)V
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->height:Ljava/lang/String;

    return-void
.end method

.method public setIcon_image_path(Ljava/lang/String;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->icon_image_path:Ljava/lang/String;

    return-void
.end method

.method public setModify_time(Ljava/lang/String;)V
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->modify_time:Ljava/lang/String;

    return-void
.end method

.method public setNickname(Ljava/lang/String;)V
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->nickname:Ljava/lang/String;

    return-void
.end method

.method public setSex(Ljava/lang/String;)V
    .registers 2

    .line 65
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->sex:Ljava/lang/String;

    return-void
.end method

.method public setWeight_goal(Ljava/lang/String;)V
    .registers 2

    .line 73
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->weight_goal:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonFRoleUpdateInfo [nickname="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->height:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", birthday="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->birthday:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->sex:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight_goal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->weight_goal:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", modify_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->modify_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", icon_image_path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonRoleInfo;->icon_image_path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
