.class public Lcom/chipsea/mode/json/JsonPushInfo;
.super Ljava/lang/Object;
.source "JsonPushInfo.java"


# instance fields
.field private info:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/PushInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType()Ljava/lang/reflect/Type;
    .registers 1

    .line 18
    new-instance v0, Lcom/chipsea/mode/json/JsonPushInfo$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/JsonPushInfo$1;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonPushInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getInfo()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/PushInfo;",
            ">;"
        }
    .end annotation

    .line 15
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonPushInfo;->info:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setInfo(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/PushInfo;",
            ">;)V"
        }
    .end annotation

    .line 21
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonPushInfo;->info:Ljava/util/ArrayList;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonFLastArtcleInfo [info="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonPushInfo;->info:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
