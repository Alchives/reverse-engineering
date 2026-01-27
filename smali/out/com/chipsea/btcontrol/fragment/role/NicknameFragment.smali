.class public Lcom/chipsea/btcontrol/fragment/role/NicknameFragment;
.super Landroidx/fragment/app/Fragment;
.source "NicknameFragment.java"


# static fields
.field private static customEditText:Lcom/chipsea/view/edit/CustomEditText;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method public static getNickName()Ljava/lang/Object;
    .registers 1

    .line 28
    sget-object v0, Lcom/chipsea/btcontrol/fragment/role/NicknameFragment;->customEditText:Lcom/chipsea/view/edit/CustomEditText;

    invoke-virtual {v0}, Lcom/chipsea/view/edit/CustomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 22
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_nickname:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 23
    sget p2, Lcom/leaone/btcontrol/main/R$id;->nickname_edit:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/chipsea/view/edit/CustomEditText;

    sput-object p2, Lcom/chipsea/btcontrol/fragment/role/NicknameFragment;->customEditText:Lcom/chipsea/view/edit/CustomEditText;

    return-object p1
.end method
