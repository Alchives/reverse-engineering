.class Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;
.super Landroid/os/Handler;
.source "TosAdapterView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/view/wheel/TosAdapterView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SelectionNotifier"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/view/wheel/TosAdapterView;


# direct methods
.method private constructor <init>(Lcom/chipsea/view/wheel/TosAdapterView;)V
    .registers 2

    .line 982
    iput-object p1, p0, Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/view/wheel/TosAdapterView;Lcom/chipsea/view/wheel/TosAdapterView$1;)V
    .registers 3

    .line 982
    invoke-direct {p0, p1}, Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;-><init>(Lcom/chipsea/view/wheel/TosAdapterView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 984
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    iget-boolean v0, v0, Lcom/chipsea/view/wheel/TosAdapterView;->mDataChanged:Z

    if-eqz v0, :cond_a

    .line 988
    invoke-virtual {p0, p0}, Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;->post(Ljava/lang/Runnable;)Z

    goto :goto_f

    .line 990
    :cond_a
    iget-object v0, p0, Lcom/chipsea/view/wheel/TosAdapterView$SelectionNotifier;->this$0:Lcom/chipsea/view/wheel/TosAdapterView;

    invoke-static {v0}, Lcom/chipsea/view/wheel/TosAdapterView;->access$200(Lcom/chipsea/view/wheel/TosAdapterView;)V

    :goto_f
    return-void
.end method
