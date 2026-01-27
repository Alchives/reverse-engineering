.class Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "FamilyMemberAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field delete:Landroid/widget/ImageView;

.field head:Lcom/chipsea/view/CircleImageView;

.field name:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;)V
    .registers 2

    .line 124
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$1;)V
    .registers 3

    .line 124
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;)V

    return-void
.end method
