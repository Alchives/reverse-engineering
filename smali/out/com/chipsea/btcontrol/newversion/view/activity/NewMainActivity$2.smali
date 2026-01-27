.class Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$2;
.super Ljava/lang/Object;
.source "NewMainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->onBackPressed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;


# direct methods
.method constructor <init>(Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;)V
    .registers 2

    .line 150
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 154
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity$2;->this$0:Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/chipsea/btcontrol/newversion/view/activity/NewMainActivity;->doubleBackToExitPressedOnce:Z

    return-void
.end method
