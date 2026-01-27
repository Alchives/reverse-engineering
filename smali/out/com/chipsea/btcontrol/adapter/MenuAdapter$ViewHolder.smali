.class Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "MenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/adapter/MenuAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field headImage:Landroid/widget/ImageView;

.field headName:Lcom/chipsea/view/text/CustomTextView;

.field statePoint:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/adapter/MenuAdapter;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/adapter/MenuAdapter;)V
    .registers 2

    .line 83
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;->this$0:Lcom/chipsea/btcontrol/adapter/MenuAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/adapter/MenuAdapter;Lcom/chipsea/btcontrol/adapter/MenuAdapter$1;)V
    .registers 3

    .line 83
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/MenuAdapter;)V

    return-void
.end method
