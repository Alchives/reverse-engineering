.class Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;
.super Ljava/lang/Object;
.source "BirthdayFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field dateView:Lcom/chipsea/view/wheel/WheelView;

.field monthView:Lcom/chipsea/view/wheel/WheelView;

.field final synthetic this$0:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;

.field yearView:Lcom/chipsea/view/wheel/WheelView;


# direct methods
.method private constructor <init>(Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;->this$0:Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$1;)V
    .registers 3

    .line 35
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/role/BirthdayFragment;)V

    return-void
.end method
