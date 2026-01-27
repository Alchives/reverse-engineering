.class Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "MatchingGridAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field private headImg:Lcom/chipsea/view/CircleImageView;

.field private nameText:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$1;)V
    .registers 3

    .line 70
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;)V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;)Landroid/widget/TextView;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->nameText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$102(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->nameText:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;)Lcom/chipsea/view/CircleImageView;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->headImg:Lcom/chipsea/view/CircleImageView;

    return-object p0
.end method

.method static synthetic access$202(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;Lcom/chipsea/view/CircleImageView;)Lcom/chipsea/view/CircleImageView;
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->headImg:Lcom/chipsea/view/CircleImageView;

    return-object p1
.end method
