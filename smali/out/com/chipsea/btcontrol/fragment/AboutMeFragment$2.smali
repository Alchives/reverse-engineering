.class Lcom/chipsea/btcontrol/fragment/AboutMeFragment$2;
.super Ljava/lang/Object;
.source "AboutMeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onHeightSelectDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)V
    .registers 2

    .line 185
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$2;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 189
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$2;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$300(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/HeightSelectDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->getMode()I

    move-result p1

    const-string v0, ""

    const/4 v1, 0x1

    if-ne p1, v1, :cond_2b

    .line 190
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$2;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {v1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$300(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/HeightSelectDialog;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->getModeMitr()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_46

    .line 192
    :cond_2b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$2;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {v1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$300(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/HeightSelectDialog;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->getModeInch()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 194
    :goto_46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$2;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {v2}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$400(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/mode/RoleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6e

    .line 195
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$2;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    const-string v1, "height"

    invoke-static {v0, v1, p1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$200(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6e
    return-void
.end method
