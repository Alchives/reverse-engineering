.class public Lcom/chipsea/btcontrol/fragment/LazyFragment;
.super Landroidx/fragment/app/Fragment;
.source "LazyFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LazyFragment"


# instance fields
.field protected instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

.field protected mParentView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 3

    .line 33
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 34
    sget-object p1, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v0, "onActivityCreated()"

    invoke-static {p1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onAttach(Landroid/app/Activity;)V
    .registers 3

    .line 45
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/app/Activity;)V

    .line 46
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/LazyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/LazyFragment;->instance:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    .line 47
    sget-object p1, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v0, "onAttach()"

    invoke-static {p1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 64
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 65
    sget-object p1, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v0, "onCreate()"

    invoke-static {p1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCreateAnimation(IZI)Landroid/view/animation/Animation;
    .registers 6

    .line 39
    sget-object v0, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v1, "onCreateAnimation()"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onCreateAnimation(IZI)Landroid/view/animation/Animation;

    move-result-object p1

    return-object p1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    .line 27
    sget-object v0, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v1, "onCreateView()"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .registers 3

    .line 52
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 53
    sget-object v0, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy()"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroyView()V
    .registers 3

    .line 58
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 59
    sget-object v0, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v1, "onDestroyView()"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDetach()V
    .registers 3

    .line 70
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    .line 71
    sget-object v0, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v1, "onDetach()"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onHiddenChanged(Z)V
    .registers 4

    .line 89
    sget-object v0, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v1, "onHiddenChanged()"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V

    return-void
.end method

.method public onPause()V
    .registers 3

    .line 76
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 77
    sget-object v0, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v1, "onPause()"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResume()V
    .registers 3

    .line 82
    sget-object v0, Lcom/chipsea/btcontrol/fragment/LazyFragment;->TAG:Ljava/lang/String;

    const-string v1, "onResume()"

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    return-void
.end method
