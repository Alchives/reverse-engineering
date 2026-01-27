.class Lcom/chipsea/view/wheel/TosGallery$1;
.super Ljava/lang/Object;
.source "TosGallery.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/wheel/TosGallery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/wheel/TosGallery;


# direct methods
.method constructor <init>(Lcom/chipsea/view/wheel/TosGallery;)V
    .registers 2

    .line 123
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$1;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$1;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chipsea/view/wheel/TosGallery;->access$002(Lcom/chipsea/view/wheel/TosGallery;Z)Z

    .line 126
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$1;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosGallery;->selectionChanged()V

    return-void
.end method
