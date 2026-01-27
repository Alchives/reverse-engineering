.class Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$BaseVPAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "NewMainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BaseVPAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;


# direct methods
.method public constructor <init>(Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;Landroidx/fragment/app/FragmentManager;)V
    .registers 3

    .line 221
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$BaseVPAdapter;->this$0:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    .line 222
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 232
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$BaseVPAdapter;->this$0:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->access$000(Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .registers 3

    .line 227
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$BaseVPAdapter;->this$0:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-static {v0}, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->access$000(Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/Fragment;

    return-object p1
.end method
