.class Lcom/chipsea/code/business/ScaleParser$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "ScaleParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/business/ScaleParser;->getProductMap()Ljava/util/Map;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/chipsea/mode/json/JsonProductInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/business/ScaleParser;


# direct methods
.method constructor <init>(Lcom/chipsea/code/business/ScaleParser;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lcom/chipsea/code/business/ScaleParser$1;->this$0:Lcom/chipsea/code/business/ScaleParser;

    invoke-direct {p0}, Lcom/fasterxml/jackson/core/type/TypeReference;-><init>()V

    return-void
.end method
