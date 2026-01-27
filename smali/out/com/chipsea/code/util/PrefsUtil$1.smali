.class Lcom/chipsea/code/util/PrefsUtil$1;
.super Lcom/google/gson/reflect/TypeToken;
.source "PrefsUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/code/util/PrefsUtil;->setProductMap(Ljava/util/Map;)V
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
        "Lcom/chipsea/mode/json/JsonProductInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/code/util/PrefsUtil;


# direct methods
.method constructor <init>(Lcom/chipsea/code/util/PrefsUtil;)V
    .registers 2

    .line 294
    iput-object p1, p0, Lcom/chipsea/code/util/PrefsUtil$1;->this$0:Lcom/chipsea/code/util/PrefsUtil;

    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method
