.class Lcom/chipsea/btlib/util/CharacteristicUtil$2;
.super Ljava/lang/Object;
.source "CharacteristicUtil.java"

# interfaces
.implements Lcom/chipsea/btlib/util/CsBtUtil_v11$AsynBLETaskCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btlib/util/CharacteristicUtil;->doTask(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/util/CharacteristicUtil;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/util/CharacteristicUtil;)V
    .registers 2

    .line 66
    iput-object p1, p0, Lcom/chipsea/btlib/util/CharacteristicUtil$2;->this$0:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed()V
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/chipsea/btlib/util/CharacteristicUtil$2;->this$0:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-static {v0}, Lcom/chipsea/btlib/util/CharacteristicUtil;->access$000(Lcom/chipsea/btlib/util/CharacteristicUtil;)V

    return-void
.end method

.method public success(Ljava/lang/Object;)V
    .registers 2

    .line 69
    iget-object p1, p0, Lcom/chipsea/btlib/util/CharacteristicUtil$2;->this$0:Lcom/chipsea/btlib/util/CharacteristicUtil;

    invoke-static {p1}, Lcom/chipsea/btlib/util/CharacteristicUtil;->access$000(Lcom/chipsea/btlib/util/CharacteristicUtil;)V

    return-void
.end method
