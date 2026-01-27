.class Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$2;
.super Ljava/lang/Object;
.source "BoundDeviceActivity.java"

# interfaces
.implements Lcom/chipsea/code/listener/ApiImplListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->getProduct()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)V
    .registers 2

    .line 265
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/reflect/Type;)V
    .registers 5

    if-eqz p1, :cond_3d

    .line 269
    const-class p2, Lcom/chipsea/mode/json/JsonProductInfo;

    invoke-static {p1, p2}, Lcom/chipsea/code/business/JsonMapper;->fromJson(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonProductInfo;

    .line 270
    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {p2}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/code/business/ScaleParser;->getProductMap()Ljava/util/Map;

    move-result-object p2

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;->access$400(Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;)Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity$2;->this$0:Lcom/chipsea/btcontrol/upscale/BoundDeviceActivity;

    invoke-static {p1}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/business/ScaleParser;->setProductMap(Ljava/util/Map;)V

    :cond_3d
    return-void
.end method
