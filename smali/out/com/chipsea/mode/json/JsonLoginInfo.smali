.class public Lcom/chipsea/mode/json/JsonLoginInfo;
.super Ljava/lang/Object;
.source "JsonLoginInfo.java"


# instance fields
.field private account:Lcom/chipsea/mode/AccountInfo;

.field private remind:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RemindeWeightTimeInfo;",
            ">;"
        }
    .end annotation
.end field

.field private role:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType()Ljava/lang/reflect/Type;
    .registers 1

    .line 14
    new-instance v0, Lcom/chipsea/mode/json/JsonLoginInfo$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/JsonLoginInfo$1;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonLoginInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getAccount()Lcom/chipsea/mode/AccountInfo;
    .registers 2

    .line 21
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonLoginInfo;->account:Lcom/chipsea/mode/AccountInfo;

    return-object v0
.end method

.method public getRemind()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RemindeWeightTimeInfo;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonLoginInfo;->remind:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getRole()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonLoginInfo;->role:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setAccount(Lcom/chipsea/mode/AccountInfo;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonLoginInfo;->account:Lcom/chipsea/mode/AccountInfo;

    return-void
.end method

.method public setRemind(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RemindeWeightTimeInfo;",
            ">;)V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonLoginInfo;->remind:Ljava/util/ArrayList;

    return-void
.end method

.method public setRole(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonLoginInfo;->role:Ljava/util/ArrayList;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonFLoginInfo [account="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonLoginInfo;->account:Lcom/chipsea/mode/AccountInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", role="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonLoginInfo;->role:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", remind="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonLoginInfo;->remind:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
