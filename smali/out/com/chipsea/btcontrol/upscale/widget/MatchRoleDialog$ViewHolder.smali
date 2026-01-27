.class Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;
.super Ljava/lang/Object;
.source "MatchRoleDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field cancel:Landroid/widget/ImageView;

.field roles:Landroid/widget/GridView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

.field unit:Lcom/chipsea/view/text/CustomTextView;

.field value:Lcom/chipsea/view/text/CustomTextView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;)V
    .registers 2

    .line 60
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->this$0:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$1;)V
    .registers 3

    .line 60
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;-><init>(Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;)V

    return-void
.end method
