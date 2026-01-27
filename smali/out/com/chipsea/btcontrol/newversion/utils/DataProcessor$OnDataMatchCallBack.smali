.class public interface abstract Lcom/chipsea/btcontrol/newversion/utils/DataProcessor$OnDataMatchCallBack;
.super Ljava/lang/Object;
.source "DataProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chipsea/btcontrol/newversion/utils/DataProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnDataMatchCallBack"
.end annotation


# virtual methods
.method public abstract matched(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V
.end method

.method public abstract unMatch(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation
.end method
