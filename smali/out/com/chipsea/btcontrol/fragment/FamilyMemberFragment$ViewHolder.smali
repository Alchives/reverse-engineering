.class Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;
.super Ljava/lang/Object;
.source "FamilyMemberFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field editerTv:Landroid/widget/TextView;

.field emptyBg:Landroid/widget/ImageView;

.field gridView:Landroid/widget/GridView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

.field title:Landroid/widget/TextView;

.field titleLl:Landroid/widget/LinearLayout;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)V
    .registers 2

    .line 46
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;)V
    .registers 3

    .line 46
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)V

    return-void
.end method
