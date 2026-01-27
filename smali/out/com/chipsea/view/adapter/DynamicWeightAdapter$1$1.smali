.class Lcom/chipsea/view/adapter/DynamicWeightAdapter$1$1;
.super Ljava/lang/Object;
.source "DynamicWeightAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;->onFrameAvailable(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;

.field final synthetic val$bitmap:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 380
    iput-object p1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1$1;->this$1:Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;

    iput-object p2, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1$1;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 383
    iget-object v0, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1$1;->this$1:Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1;->this$0:Lcom/chipsea/view/adapter/DynamicWeightAdapter;

    invoke-static {v0}, Lcom/chipsea/view/adapter/DynamicWeightAdapter;->access$100(Lcom/chipsea/view/adapter/DynamicWeightAdapter;)Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$WViewHolder;->gif:Lcom/chipsea/view/gif/GifImageView;

    iget-object v1, p0, Lcom/chipsea/view/adapter/DynamicWeightAdapter$1$1;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Lcom/chipsea/view/gif/GifImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
