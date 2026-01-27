.class Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;
.super Ljava/lang/Object;
.source "DynamicWeightAdapter.java"

# interfaces
.implements Lcom/chipsea/view/gif/GifImageView$OnFrameAvailable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/adapter/DynamicWeightAdapter;->startGif()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;


# direct methods
.method constructor <init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)V
    .registers 2

    .line 377
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFrameAvailable(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 4

    .line 380
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-static {v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->access$200(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1$1;

    invoke-direct {v1, p0, p1}, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1$1;-><init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-object p1
.end method
