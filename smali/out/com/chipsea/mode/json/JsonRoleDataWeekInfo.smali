.class public Lcom/chipsea/mode/json/JsonRoleDataWeekInfo;
.super Ljava/lang/Object;
.source "JsonRoleDataWeekInfo.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType()Ljava/lang/reflect/Type;
    .registers 1

    .line 13
    new-instance v0, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo$1;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    return-object v0
.end method

.method public static gson(Ljava/lang/Object;)Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 17
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 18
    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo$2;

    invoke-direct {v1}, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo$2;-><init>()V

    invoke-virtual {v1}, Lcom/chipsea/mode/json/JsonRoleDataWeekInfo$2;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    return-object p0
.end method
