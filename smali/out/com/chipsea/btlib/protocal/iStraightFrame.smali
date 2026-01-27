.class public interface abstract Lcom/chipsea/btlib/protocal/iStraightFrame;
.super Ljava/lang/Object;
.source "iStraightFrame.java"


# virtual methods
.method public abstract getFatScale()Lcom/chipsea/btlib/model/device/CsFatScale;
.end method

.method public abstract process([BLjava/lang/String;I)Lcom/chipsea/btlib/protocal/enumProcessResult;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chipsea/btlib/model/exception/FrameFormatIllegalException;
        }
    .end annotation
.end method
