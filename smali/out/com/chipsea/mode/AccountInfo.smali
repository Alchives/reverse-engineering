.class public Lcom/chipsea/mode/AccountInfo;
.super Ljava/lang/Object;
.source "AccountInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private company_id:I

.field private days:I

.field private email:Ljava/lang/String;

.field private grade_id:I

.field private id:I

.field private last_login:Ljava/lang/String;

.field private length_unit:I

.field private password:Ljava/lang/String;

.field private phone:Ljava/lang/String;

.field private qq:Ljava/lang/String;

.field private register_time:Ljava/lang/String;

.field private sina_blog:Ljava/lang/String;

.field private verifyCode:Ljava/lang/String;

.field private weight_unit:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x17

    .line 17
    iput v0, p0, Lcom/chipsea/mode/AccountInfo;->company_id:I

    return-void
.end method


# virtual methods
.method public getCompany_id()I
    .registers 2

    .line 76
    iget v0, p0, Lcom/chipsea/mode/AccountInfo;->company_id:I

    return v0
.end method

.method public getDays()I
    .registers 2

    .line 60
    iget v0, p0, Lcom/chipsea/mode/AccountInfo;->days:I

    return v0
.end method

.method public getEmail()Ljava/lang/String;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/chipsea/mode/AccountInfo;->email:Ljava/lang/String;

    return-object v0
.end method

.method public getGrade_id()I
    .registers 2

    .line 100
    iget v0, p0, Lcom/chipsea/mode/AccountInfo;->grade_id:I

    return v0
.end method

.method public getId()I
    .registers 2

    .line 116
    iget v0, p0, Lcom/chipsea/mode/AccountInfo;->id:I

    return v0
.end method

.method public getLast_login()Ljava/lang/String;
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/chipsea/mode/AccountInfo;->last_login:Ljava/lang/String;

    return-object v0
.end method

.method public getLength_unit()I
    .registers 2

    .line 132
    iget v0, p0, Lcom/chipsea/mode/AccountInfo;->length_unit:I

    return v0
.end method

.method public getPassword()Ljava/lang/String;
    .registers 2

    .line 124
    iget-object v0, p0, Lcom/chipsea/mode/AccountInfo;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getPhone()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/chipsea/mode/AccountInfo;->phone:Ljava/lang/String;

    return-object v0
.end method

.method public getQq()Ljava/lang/String;
    .registers 2

    .line 84
    iget-object v0, p0, Lcom/chipsea/mode/AccountInfo;->qq:Ljava/lang/String;

    return-object v0
.end method

.method public getRegister_time()Ljava/lang/String;
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/chipsea/mode/AccountInfo;->register_time:Ljava/lang/String;

    return-object v0
.end method

.method public getSina_blog()Ljava/lang/String;
    .registers 2

    .line 92
    iget-object v0, p0, Lcom/chipsea/mode/AccountInfo;->sina_blog:Ljava/lang/String;

    return-object v0
.end method

.method public getVerifyCode()Ljava/lang/String;
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/chipsea/mode/AccountInfo;->verifyCode:Ljava/lang/String;

    return-object v0
.end method

.method public getWeight_unit()I
    .registers 2

    .line 68
    iget v0, p0, Lcom/chipsea/mode/AccountInfo;->weight_unit:I

    return v0
.end method

.method public setCompany_id(I)V
    .registers 2

    .line 80
    iput p1, p0, Lcom/chipsea/mode/AccountInfo;->company_id:I

    return-void
.end method

.method public setDays(I)V
    .registers 2

    .line 64
    iput p1, p0, Lcom/chipsea/mode/AccountInfo;->days:I

    return-void
.end method

.method public setEmail(Ljava/lang/String;)V
    .registers 2

    .line 40
    iput-object p1, p0, Lcom/chipsea/mode/AccountInfo;->email:Ljava/lang/String;

    return-void
.end method

.method public setGrade_id(I)V
    .registers 2

    .line 104
    iput p1, p0, Lcom/chipsea/mode/AccountInfo;->grade_id:I

    return-void
.end method

.method public setId(I)V
    .registers 2

    .line 120
    iput p1, p0, Lcom/chipsea/mode/AccountInfo;->id:I

    return-void
.end method

.method public setLast_login(Ljava/lang/String;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/chipsea/mode/AccountInfo;->last_login:Ljava/lang/String;

    return-void
.end method

.method public setLength_unit(I)V
    .registers 2

    .line 136
    iput p1, p0, Lcom/chipsea/mode/AccountInfo;->length_unit:I

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .registers 2

    .line 128
    iput-object p1, p0, Lcom/chipsea/mode/AccountInfo;->password:Ljava/lang/String;

    return-void
.end method

.method public setPhone(Ljava/lang/String;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/chipsea/mode/AccountInfo;->phone:Ljava/lang/String;

    return-void
.end method

.method public setQq(Ljava/lang/String;)V
    .registers 2

    .line 88
    iput-object p1, p0, Lcom/chipsea/mode/AccountInfo;->qq:Ljava/lang/String;

    return-void
.end method

.method public setRegister_time(Ljava/lang/String;)V
    .registers 2

    .line 112
    iput-object p1, p0, Lcom/chipsea/mode/AccountInfo;->register_time:Ljava/lang/String;

    return-void
.end method

.method public setSina_blog(Ljava/lang/String;)V
    .registers 2

    .line 96
    iput-object p1, p0, Lcom/chipsea/mode/AccountInfo;->sina_blog:Ljava/lang/String;

    return-void
.end method

.method public setVerifyCode(Ljava/lang/String;)V
    .registers 2

    .line 32
    iput-object p1, p0, Lcom/chipsea/mode/AccountInfo;->verifyCode:Ljava/lang/String;

    return-void
.end method

.method public setWeight_unit(I)V
    .registers 2

    .line 72
    iput p1, p0, Lcom/chipsea/mode/AccountInfo;->weight_unit:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AccountInfo [email="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/AccountInfo;->email:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", phone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/AccountInfo;->phone:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", last_login="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/AccountInfo;->last_login:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", days="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/AccountInfo;->days:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight_unit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/AccountInfo;->weight_unit:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", company_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/AccountInfo;->company_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", qq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/AccountInfo;->qq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sina_blog="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/AccountInfo;->sina_blog:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", grade_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/AccountInfo;->grade_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", register_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/AccountInfo;->register_time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/AccountInfo;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", password="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/AccountInfo;->password:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", length_unit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/AccountInfo;->length_unit:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", verifyCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/AccountInfo;->verifyCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
