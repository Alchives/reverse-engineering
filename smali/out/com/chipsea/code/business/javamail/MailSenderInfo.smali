.class public Lcom/chipsea/code/business/javamail/MailSenderInfo;
.super Ljava/lang/Object;
.source "MailSenderInfo.java"


# instance fields
.field private attachFileNames:[Ljava/lang/String;

.field private content:Ljava/lang/String;

.field private fromAddress:Ljava/lang/String;

.field private mailServerHost:Ljava/lang/String;

.field private mailServerPort:Ljava/lang/String;

.field private password:Ljava/lang/String;

.field private subject:Ljava/lang/String;

.field private toAddress:Ljava/lang/String;

.field private userName:Ljava/lang/String;

.field private validate:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "25"

    .line 13
    iput-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->mailServerPort:Ljava/lang/String;

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->validate:Z

    return-void
.end method


# virtual methods
.method public getAttachFileNames()[Ljava/lang/String;
    .registers 2

    .line 66
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->attachFileNames:[Ljava/lang/String;

    return-object v0
.end method

.method public getContent()Ljava/lang/String;
    .registers 2

    .line 114
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getFromAddress()Ljava/lang/String;
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->fromAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getMailServerHost()Ljava/lang/String;
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->mailServerHost:Ljava/lang/String;

    return-object v0
.end method

.method public getMailServerPort()Ljava/lang/String;
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->mailServerPort:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .registers 2

    .line 82
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getProperties()Ljava/util/Properties;
    .registers 4

    .line 34
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 35
    iget-object v1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->mailServerHost:Ljava/lang/String;

    const-string v2, "mail.smtp.host"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    iget-object v1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->mailServerPort:Ljava/lang/String;

    const-string v2, "mail.smtp.port"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    iget-boolean v1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->validate:Z

    if-eqz v1, :cond_1a

    const-string v1, "true"

    goto :goto_1c

    :cond_1a
    const-string v1, "false"

    :goto_1c
    const-string v2, "mail.smtp.auth"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public getSubject()Ljava/lang/String;
    .registers 2

    .line 106
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->subject:Ljava/lang/String;

    return-object v0
.end method

.method public getToAddress()Ljava/lang/String;
    .registers 2

    .line 90
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->toAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .registers 2

    .line 98
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->userName:Ljava/lang/String;

    return-object v0
.end method

.method public isValidate()Z
    .registers 2

    .line 58
    iget-boolean v0, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->validate:Z

    return v0
.end method

.method public setAttachFileNames([Ljava/lang/String;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->attachFileNames:[Ljava/lang/String;

    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .registers 2

    .line 118
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->content:Ljava/lang/String;

    return-void
.end method

.method public setFromAddress(Ljava/lang/String;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->fromAddress:Ljava/lang/String;

    return-void
.end method

.method public setMailServerHost(Ljava/lang/String;)V
    .registers 2

    .line 46
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->mailServerHost:Ljava/lang/String;

    return-void
.end method

.method public setMailServerPort(Ljava/lang/String;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->mailServerPort:Ljava/lang/String;

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .registers 2

    .line 86
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->password:Ljava/lang/String;

    return-void
.end method

.method public setSubject(Ljava/lang/String;)V
    .registers 2

    .line 110
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->subject:Ljava/lang/String;

    return-void
.end method

.method public setToAddress(Ljava/lang/String;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->toAddress:Ljava/lang/String;

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .registers 2

    .line 102
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->userName:Ljava/lang/String;

    return-void
.end method

.method public setValidate(Z)V
    .registers 2

    .line 62
    iput-boolean p1, p0, Lcom/chipsea/code/business/javamail/MailSenderInfo;->validate:Z

    return-void
.end method
