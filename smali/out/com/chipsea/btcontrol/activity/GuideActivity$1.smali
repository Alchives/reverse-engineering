.class Lcom/chipsea/btcontrol/activity/GuideActivity$1;
.super Ljava/lang/Object;
.source "GuideActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/activity/GuideActivity;->onDestroy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/activity/GuideActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/activity/GuideActivity;)V
    .registers 2

    .line 110
    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/GuideActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const/4 v0, 0x0

    .line 113
    :goto_1
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/GuideActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/activity/GuideActivity;->access$000(Lcom/chipsea/btcontrol/activity/GuideActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_38

    .line 114
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/GuideActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/activity/GuideActivity;->access$000(Lcom/chipsea/btcontrol/activity/GuideActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 115
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/GuideActivity$1;->this$0:Lcom/chipsea/btcontrol/activity/GuideActivity;

    invoke-static {v1}, Lcom/chipsea/btcontrol/activity/GuideActivity;->access$000(Lcom/chipsea/btcontrol/activity/GuideActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_35

    .line 117
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 118
    invoke-static {}, Ljava/lang/System;->gc()V

    :cond_35
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_38
    return-void
.end method
