.class public Lcom/chipsea/btcontrol/fragment/role/SexFragment;
.super Landroidx/fragment/app/Fragment;
.source "SexFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static sex:I = 0x1


# instance fields
.field private man:Lcom/chipsea/view/text/CustomTextView;

.field private women:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 33
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->man:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v0, :cond_14

    const/4 p1, 0x1

    .line 34
    sput p1, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->sex:I

    .line 35
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->role_sex_man_on:I

    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    .line 36
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->women:Lcom/chipsea/view/text/CustomTextView;

    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->role_sex_women_off:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    goto :goto_27

    .line 37
    :cond_14
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->women:Lcom/chipsea/view/text/CustomTextView;

    if-ne p1, v1, :cond_27

    const/4 p1, 0x0

    .line 38
    sput p1, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->sex:I

    .line 39
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->role_sex_man_off:I

    invoke-virtual {v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    .line 40
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->women:Lcom/chipsea/view/text/CustomTextView;

    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->role_sex_women_on:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/text/CustomTextView;->setBackgroundResource(I)V

    :cond_27
    :goto_27
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 23
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_sex:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 24
    sget p2, Lcom/leaone/btcontrol/main/R$id;->sex_man:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/chipsea/view/text/CustomTextView;

    iput-object p2, p0, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->man:Lcom/chipsea/view/text/CustomTextView;

    .line 25
    sget p2, Lcom/leaone/btcontrol/main/R$id;->sex_women:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/chipsea/view/text/CustomTextView;

    iput-object p2, p0, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->women:Lcom/chipsea/view/text/CustomTextView;

    .line 26
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->man:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p2, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/role/SexFragment;->women:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p2, p0}, Lcom/chipsea/view/text/CustomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
