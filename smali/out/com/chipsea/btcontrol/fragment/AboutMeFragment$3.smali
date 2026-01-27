.class Lcom/chipsea/btcontrol/fragment/AboutMeFragment$3;
.super Ljava/lang/Object;
.source "AboutMeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->onDateSelectDialog()V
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

    .line 204
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$3;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 207
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$3;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$500(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/DateSelectDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/DateSelectDialog;->getDate()Ljava/lang/String;

    move-result-object p1

    .line 208
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$3;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {v0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$400(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    .line 209
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/AboutMeFragment$3;->this$0:Lcom/chipsea/btcontrol/fragment/AboutMeFragment;

    invoke-static {p1}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$500(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;)Lcom/chipsea/view/dialog/DateSelectDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/DateSelectDialog;->getDate()Ljava/lang/String;

    move-result-object v0

    const-string v1, "birthday"

    invoke-static {p1, v1, v0}, Lcom/chipsea/btcontrol/fragment/AboutMeFragment;->access$200(Lcom/chipsea/btcontrol/fragment/AboutMeFragment;Ljava/lang/String;Ljava/lang/String;)V

    :cond_29
    return-void
.end method
