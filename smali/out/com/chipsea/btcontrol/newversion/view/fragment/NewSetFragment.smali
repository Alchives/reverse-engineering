.class public Lcom/chipsea/btcontrol/newversion/view/fragment/NewSetFragment;
.super Lcom/chipsea/btcontrol/fragment/LazyFragment;
.source "NewSetFragment.java"


# instance fields
.field private view:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/LazyFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 24
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->new_fragment_set:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/fragment/NewSetFragment;->view:Landroid/view/View;

    return-object p1
.end method
