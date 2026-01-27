.class Lcom/chipsea/btcontrol/fragment/SettingFragment$2;
.super Ljava/lang/Object;
.source "SettingFragment.java"

# interfaces
.implements Lcom/chipsea/code/listener/OnChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/SettingFragment;->initValue()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/fragment/SettingFragment;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$2;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnChanged(Landroid/view/View;I)V
    .registers 3

    if-nez p2, :cond_d

    .line 98
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$2;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->access$000(Lcom/chipsea/btcontrol/fragment/SettingFragment;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/chipsea/code/engine/DataEngine;->setNetworkState(I)V

    goto :goto_17

    .line 100
    :cond_d
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/SettingFragment$2;->this$0:Lcom/chipsea/btcontrol/fragment/SettingFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/SettingFragment;->access$000(Lcom/chipsea/btcontrol/fragment/SettingFragment;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/chipsea/code/engine/DataEngine;->setNetworkState(I)V

    :goto_17
    return-void
.end method
