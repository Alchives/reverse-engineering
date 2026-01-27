.class public Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;
.super Landroidx/fragment/app/Fragment;
.source "BaseFragment.java"


# instance fields
.field public instance:Landroid/app/Activity;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttach(Landroid/app/Activity;)V
    .registers 2

    .line 25
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/app/Activity;)V

    .line 26
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->instance:Landroid/app/Activity;

    return-void
.end method

.method public print(Ljava/lang/String;)V
    .registers 4

    .line 30
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->instance:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
