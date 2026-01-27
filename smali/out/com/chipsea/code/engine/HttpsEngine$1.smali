.class Lcom/chipsea/code/engine/HttpsEngine$1;
.super Lcom/google/gson/reflect/TypeToken;
.source "HttpsEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/engine/HttpsEngine;->postHandle(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lcom/chipsea/mode/json/JsonCommonInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/reflect/TypeToken<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/engine/HttpsEngine;


# direct methods
.method constructor <init>(Lcom/chipsea/code/engine/HttpsEngine;)V
    .registers 2

    .line 171
    iput-object p1, p0, Lcom/chipsea/code/engine/HttpsEngine$1;->this$0:Lcom/chipsea/code/engine/HttpsEngine;

    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method
