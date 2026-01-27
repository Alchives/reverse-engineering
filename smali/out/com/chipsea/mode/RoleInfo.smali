.class public Lcom/chipsea/mode/RoleInfo;
.super Ljava/lang/Object;
.source "RoleInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final ROLE_KEY:Ljava/lang/String; = "RoleInfo"

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private account_id:I

.field private birthday:Ljava/lang/String;

.field private create_time:Ljava/lang/String;

.field private current_state:I

.field private height:I

.field private icon_content:Ljava/lang/String;

.field private icon_image_create_time:Ljava/lang/String;

.field private icon_image_path:Ljava/lang/String;

.field private id:I

.field private modify_time:Ljava/lang/String;

.field private nickname:Ljava/lang/String;

.field private period_time:Ljava/lang/String;

.field private sex:Ljava/lang/String;

.field private sync_time:Ljava/lang/String;

.field private weight_goal:F


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAccount_id()I
    .registers 2

    .line 80
    iget v0, p0, Lcom/chipsea/mode/RoleInfo;->account_id:I

    return v0
.end method

.method public getBirthday()Ljava/lang/String;
    .registers 2

    .line 120
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->birthday:Ljava/lang/String;

    return-object v0
.end method

.method public getCreate_time()Ljava/lang/String;
    .registers 2

    .line 128
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->create_time:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrent_state()I
    .registers 2

    .line 144
    iget v0, p0, Lcom/chipsea/mode/RoleInfo;->current_state:I

    return v0
.end method

.method public getHeight()I
    .registers 2

    .line 104
    iget v0, p0, Lcom/chipsea/mode/RoleInfo;->height:I

    return v0
.end method

.method public getIcon_content()Ljava/lang/String;
    .registers 2

    .line 64
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->icon_content:Ljava/lang/String;

    return-object v0
.end method

.method public getIcon_image_create_time()Ljava/lang/String;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->icon_image_create_time:Ljava/lang/String;

    return-object v0
.end method

.method public getIcon_image_path()Ljava/lang/String;
    .registers 2

    .line 48
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->icon_image_path:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .registers 2

    .line 88
    iget v0, p0, Lcom/chipsea/mode/RoleInfo;->id:I

    return v0
.end method

.method public getModify_time()Ljava/lang/String;
    .registers 2

    .line 136
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->modify_time:Ljava/lang/String;

    return-object v0
.end method

.method public getNickname()Ljava/lang/String;
    .registers 2

    .line 96
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->nickname:Ljava/lang/String;

    return-object v0
.end method

.method public getPeriod_time()Ljava/lang/String;
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->period_time:Ljava/lang/String;

    return-object v0
.end method

.method public getSex()Ljava/lang/String;
    .registers 2

    .line 112
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->sex:Ljava/lang/String;

    return-object v0
.end method

.method public getSync_time()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/chipsea/mode/RoleInfo;->sync_time:Ljava/lang/String;

    return-object v0
.end method

.method public getWeight_goal()F
    .registers 2

    .line 32
    iget v0, p0, Lcom/chipsea/mode/RoleInfo;->weight_goal:F

    return v0
.end method

.method public setAccount_id(I)V
    .registers 2

    .line 84
    iput p1, p0, Lcom/chipsea/mode/RoleInfo;->account_id:I

    return-void
.end method

.method public setBirthday(Ljava/lang/String;)V
    .registers 2

    .line 124
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->birthday:Ljava/lang/String;

    return-void
.end method

.method public setCreate_time(Ljava/lang/String;)V
    .registers 2

    .line 132
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->create_time:Ljava/lang/String;

    return-void
.end method

.method public setCurrent_state(I)V
    .registers 2

    .line 148
    iput p1, p0, Lcom/chipsea/mode/RoleInfo;->current_state:I

    return-void
.end method

.method public setHeight(I)V
    .registers 2

    .line 108
    iput p1, p0, Lcom/chipsea/mode/RoleInfo;->height:I

    return-void
.end method

.method public setIcon_content(Ljava/lang/String;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->icon_content:Ljava/lang/String;

    return-void
.end method

.method public setIcon_image_create_time(Ljava/lang/String;)V
    .registers 2

    .line 60
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->icon_image_create_time:Ljava/lang/String;

    return-void
.end method

.method public setIcon_image_path(Ljava/lang/String;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->icon_image_path:Ljava/lang/String;

    return-void
.end method

.method public setId(I)V
    .registers 2

    .line 92
    iput p1, p0, Lcom/chipsea/mode/RoleInfo;->id:I

    return-void
.end method

.method public setModify_time(Ljava/lang/String;)V
    .registers 2

    .line 140
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->modify_time:Ljava/lang/String;

    return-void
.end method

.method public setNickname(Ljava/lang/String;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->nickname:Ljava/lang/String;

    return-void
.end method

.method public setPeriod_time(Ljava/lang/String;)V
    .registers 2

    .line 76
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->period_time:Ljava/lang/String;

    return-void
.end method

.method public setSex(Ljava/lang/String;)V
    .registers 2

    .line 116
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->sex:Ljava/lang/String;

    return-void
.end method

.method public setSync_time(Ljava/lang/String;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/chipsea/mode/RoleInfo;->sync_time:Ljava/lang/String;

    return-void
.end method

.method public setWeight_goal(F)V
    .registers 2

    .line 36
    iput p1, p0, Lcom/chipsea/mode/RoleInfo;->weight_goal:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RoleInfo [id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RoleInfo;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", account_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RoleInfo;->account_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", nickname="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RoleInfo;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->sex:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", birthday="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->birthday:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight_goal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RoleInfo;->weight_goal:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", create_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->create_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", modify_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->modify_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", current_state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/RoleInfo;->current_state:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", period_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->period_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", icon_content="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->icon_content:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", icon_image_path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->icon_image_path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", icon_image_create_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->icon_image_create_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sync_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/RoleInfo;->sync_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
