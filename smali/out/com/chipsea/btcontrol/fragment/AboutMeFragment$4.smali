.class Lcom/chipsea/btcontrol/fragment/AboutMeFragment$4;
.super Ljava/lang/Object;
.source "AboutMeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onNickNameDialog()V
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

    .line 221
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$4;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 224
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$4;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$600(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/NickNameDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/NickNameDialog;->getText()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 225
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$4;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$400(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 226
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$4;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    const-string v1, "nickname"

    invoke-static {v0, v1, p1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$200(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;Ljava/lang/String;Ljava/lang/String;)V

    :cond_34
    return-void
.end method
