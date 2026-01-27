.class Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->getProduct()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    .line 85
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2, p2}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->access$200(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;Lcom/chipsea/mode/ProductInfo;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 6

    const/4 p2, 0x0

    if-eqz p1, :cond_72

    .line 60
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 61
    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 62
    const-class v1, Lcom/chipsea/mode/json/JsonProductInfo;

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonProductInfo;

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->access$100(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->getProductMap()Ljava/util/Map;

    move-result-object v0

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-static {v2}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->access$100(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->access$100(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/chipsea/code/business/ScaleParser;->setProductMap(Ljava/util/Map;)V

    .line 68
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-static {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 69
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonProductInfo;->getZh()Lcom/chipsea/mode/ProductInfo;

    move-result-object v0

    goto :goto_60

    .line 71
    :cond_5c
    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonProductInfo;->getEn()Lcom/chipsea/mode/ProductInfo;

    move-result-object v0

    :goto_60
    if-eqz v0, :cond_6c

    .line 74
    iget-object p2, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-virtual {p1}, Lcom/chipsea/mode/json/JsonProductInfo;->getLogo_path()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, v0, p1}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->access$200(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;Lcom/chipsea/mode/ProductInfo;Ljava/lang/String;)V

    goto :goto_77

    .line 76
    :cond_6c
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-static {p1, p2, p2}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->access$200(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;Lcom/chipsea/mode/ProductInfo;Ljava/lang/String;)V

    goto :goto_77

    .line 79
    :cond_72
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-static {p1, p2, p2}, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;->access$200(Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;Lcom/chipsea/mode/ProductInfo;Ljava/lang/String;)V

    :goto_77
    return-void
.end method
