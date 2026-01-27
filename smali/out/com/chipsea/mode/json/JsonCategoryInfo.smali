.class public Lcom/chipsea/mode/json/JsonCategoryInfo;
.super Ljava/lang/Object;
.source "JsonCategoryInfo.java"


# instance fields
.field private cate:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/CategoryInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType()Ljava/lang/reflect/Type;
    .registers 1

    .line 14
    new-instance v0, Lcom/chipsea/mode/json/JsonCategoryInfo$1;

    invoke-direct {v0}, Lcom/chipsea/mode/json/JsonCategoryInfo$1;-><init>()V

    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonCategoryInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getCate()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/CategoryInfo;",
            ">;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Lcom/chipsea/mode/json/JsonCategoryInfo;->cate:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setCate(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/CategoryInfo;",
            ">;)V"
        }
    .end annotation

    .line 22
    iput-object p1, p0, Lcom/chipsea/mode/json/JsonCategoryInfo;->cate:Ljava/util/ArrayList;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonCategoryInfo{cate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/json/JsonCategoryInfo;->cate:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
