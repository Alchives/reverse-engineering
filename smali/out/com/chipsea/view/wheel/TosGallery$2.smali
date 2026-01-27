.class Lcom/chipsea/view/wheel/TosGallery$2;
.super Ljava/lang/Object;
.source "TosGallery.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/view/wheel/TosGallery;->onKeyUp(ILandroid/view/KeyEvent;)Z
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

    .line 2279
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosGallery$2;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 2281
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosGallery$2;->this$0:Lcom/chipsea/view/wheel/TosGallery;

    invoke-virtual {v0}, Lcom/chipsea/view/wheel/TosGallery;->dispatchUnpress()V

    return-void
.end method
