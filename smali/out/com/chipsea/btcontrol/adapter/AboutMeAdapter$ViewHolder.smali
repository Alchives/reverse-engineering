.class Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "AboutMeAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field arrow:Landroid/widget/ImageView;

.field head:Landroid/widget/ImageView;

.field headImage:Lcom/chipsea/view/CircleImageView;

.field manIv:Landroid/widget/ImageView;

.field manWomanLl:Landroid/widget/LinearLayout;

.field name:Lcom/chipsea/view/text/CustomTextView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

.field value:Lcom/chipsea/view/text/CustomTextView;

.field womanIv:Landroid/widget/ImageView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)V
    .registers 2

    .line 202
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;)V
    .registers 3

    .line 202
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)V

    return-void
.end method
