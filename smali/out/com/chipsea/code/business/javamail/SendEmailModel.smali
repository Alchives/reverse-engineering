.class public Lcom/chipsea/code/business/javamail/SendEmailModel;
.super Ljava/lang/Object;
.source "SendEmailModel.java"


# instance fields
.field private from:Ljava/lang/String;

.field private host:Ljava/lang/String;

.field private password:Ljava/lang/String;

.field private port:Ljava/lang/String;

.field private to:Ljava/lang/String;

.field private username:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFrom()Ljava/lang/String;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->from:Ljava/lang/String;

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()Ljava/lang/String;
    .registers 2

    .line 47
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->port:Ljava/lang/String;

    return-object v0
.end method

.method public getTo()Ljava/lang/String;
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->to:Ljava/lang/String;

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->username:Ljava/lang/String;

    return-object v0
.end method

.method public setFrom(Ljava/lang/String;)V
    .registers 2

    .line 26
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->from:Ljava/lang/String;

    return-void
.end method

.method public setHost(Ljava/lang/String;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->host:Ljava/lang/String;

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .registers 2

    .line 38
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->password:Ljava/lang/String;

    return-void
.end method

.method public setPort(Ljava/lang/String;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->port:Ljava/lang/String;

    return-void
.end method

.method public setTo(Ljava/lang/String;)V
    .registers 2

    .line 20
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->to:Ljava/lang/String;

    return-void
.end method

.method public setUsername(Ljava/lang/String;)V
    .registers 2

    .line 32
    iput-object p1, p0, Lcom/chipsea/code/business/javamail/SendEmailModel;->username:Ljava/lang/String;

    return-void
.end method
