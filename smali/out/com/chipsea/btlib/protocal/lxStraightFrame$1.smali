.class Lcom/chipsea/btlib/protocal/lxStraightFrame$1;
.super Ljava/lang/Object;
.source "lxStraightFrame.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chipsea/btlib/protocal/lxStraightFrame;->Init(Ljava/lang/String;[BLandroid/bluetooth/BluetoothGatt;Lcom/chipsea/btlib/util/CharacteristicUtil;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

.field final synthetic val$brocastData:[B

.field final synthetic val$sDeviceMac:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/chipsea/btlib/protocal/lxStraightFrame;Ljava/lang/String;[B)V
    .registers 4

    .line 236
    iput-object p1, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    iput-object p2, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->val$sDeviceMac:Ljava/lang/String;

    iput-object p3, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->val$brocastData:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 240
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 241
    :cond_4
    iget-object v2, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-static {v2}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->access$000(Lcom/chipsea/btlib/protocal/lxStraightFrame;)Lcom/chipsea/btlib/util/CharacteristicUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/btlib/util/CharacteristicUtil;->size()I

    move-result v2

    const-wide/16 v3, 0xbb8

    const-string v5, "CsBtUtil_v11"

    if-eqz v2, :cond_2d

    const-wide/16 v6, 0x64

    .line 243
    :try_start_16
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_19
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_19} :catch_1a

    goto :goto_1e

    :catch_1a
    move-exception v2

    .line 245
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 248
    :goto_1e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v0

    cmp-long v2, v6, v3

    if-lez v2, :cond_4

    const-string v0, "\u7b49\u5f85\u901a\u9053\u4f7f\u80fd\u8d85\u65f6,\u9000\u51fa"

    .line 249
    invoke-static {v5, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 254
    :cond_2d
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->val$sDeviceMac:Ljava/lang/String;

    invoke-static {v0}, Lcom/chipsea/btlib/protocal/syncLXInstruction;->Register(Ljava/lang/String;)[B

    move-result-object v0

    .line 255
    iget-object v1, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->val$brocastData:[B

    const-wide/16 v6, 0x32

    const/4 v2, 0x0

    if-eqz v1, :cond_79

    array-length v8, v1

    const/4 v9, 0x5

    if-le v8, v9, :cond_79

    const/4 v8, 0x4

    aget-byte v1, v1, v8

    if-nez v1, :cond_79

    const-string v1, "\u53d1\u9001\u6ce8\u518c\u6307\u4ee4..."

    .line 257
    invoke-static {v5, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    iget-object v1, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-static {v1, v0, v2}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->access$100(Lcom/chipsea/btlib/protocal/lxStraightFrame;[BI)Z

    move-result v0

    if-nez v0, :cond_56

    const-string v0, "\u53d1\u9001\u6ce8\u518c\u8d85\u65f6,\u9000\u51fa"

    .line 259
    invoke-static {v5, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 263
    :cond_56
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 264
    :cond_5a
    iget-object v8, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-static {v8}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->access$200(Lcom/chipsea/btlib/protocal/lxStraightFrame;)Z

    move-result v8

    if-nez v8, :cond_79

    .line 266
    :try_start_62
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_65
    .catch Ljava/lang/InterruptedException; {:try_start_62 .. :try_end_65} :catch_66

    goto :goto_6a

    :catch_66
    move-exception v8

    .line 268
    invoke-virtual {v8}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 271
    :goto_6a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v0

    cmp-long v10, v8, v3

    if-lez v10, :cond_5a

    const-string v0, "\u7b49\u5f85\u6ce8\u518c\u5e94\u7b54\u8d85\u65f6,\u9000\u51fa"

    .line 272
    invoke-static {v5, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 278
    :cond_79
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 279
    :cond_7d
    iget-object v8, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-static {v8}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->access$300(Lcom/chipsea/btlib/protocal/lxStraightFrame;)Z

    move-result v8

    if-nez v8, :cond_9c

    .line 281
    :try_start_85
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_88
    .catch Ljava/lang/InterruptedException; {:try_start_85 .. :try_end_88} :catch_89

    goto :goto_8d

    :catch_89
    move-exception v8

    .line 283
    invoke-virtual {v8}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 286
    :goto_8d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v0

    cmp-long v10, v8, v3

    if-lez v10, :cond_7d

    const-string v0, "\u7b49\u5f85\u8bbe\u5907\u767b\u9646\u8d85\u65f6,\u9000\u51fa"

    .line 287
    invoke-static {v5, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 292
    :cond_9c
    iget-object v0, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-static {v0}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->access$400(Lcom/chipsea/btlib/protocal/lxStraightFrame;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/btlib/protocal/syncLXInstruction;->LoginReply([B)[B

    move-result-object v0

    const-string v1, "\u53d1\u9001\u767b\u9646\u56de\u590d..."

    .line 293
    invoke-static {v5, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    iget-object v1, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-static {v1, v0, v2}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->access$100(Lcom/chipsea/btlib/protocal/lxStraightFrame;[BI)Z

    move-result v0

    if-nez v0, :cond_b9

    const-string v0, "\u767b\u9646\u56de\u590d\u8d85\u65f6,\u9000\u51fa"

    .line 295
    invoke-static {v5, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 299
    :cond_b9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 300
    :cond_bd
    iget-object v8, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-static {v8}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->access$500(Lcom/chipsea/btlib/protocal/lxStraightFrame;)Z

    move-result v8

    if-nez v8, :cond_dc

    .line 302
    :try_start_c5
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_c8
    .catch Ljava/lang/InterruptedException; {:try_start_c5 .. :try_end_c8} :catch_c9

    goto :goto_cd

    :catch_c9
    move-exception v8

    .line 304
    invoke-virtual {v8}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 307
    :goto_cd
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v0

    cmp-long v10, v8, v3

    if-lez v10, :cond_bd

    const-string v0, "\u7b49\u5f85\u8bbe\u5907\u521d\u59cb\u5316\u8d85\u65f6,\u9000\u51fa"

    .line 308
    invoke-static {v5, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 312
    :cond_dc
    invoke-static {}, Lcom/chipsea/btlib/protocal/syncLXInstruction;->InitReply()[B

    move-result-object v0

    const-string v1, "\u53d1\u9001\u521d\u59cb\u5316\u56de\u590d..."

    .line 313
    invoke-static {v5, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    iget-object v1, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-static {v1, v0, v2}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->access$100(Lcom/chipsea/btlib/protocal/lxStraightFrame;[BI)Z

    move-result v0

    if-nez v0, :cond_f3

    const-string v0, "\u521d\u59cb\u5316\u56de\u590d\u8d85\u65f6,\u9000\u51fa"

    .line 315
    invoke-static {v5, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 319
    :cond_f3
    invoke-static {}, Lcom/chipsea/btlib/protocal/syncLXInstruction;->GetMeasureData()[B

    move-result-object v0

    const-string v1, "\u53d1\u9001\u6d4b\u91cf\u6570\u636e\u901a\u77e5..."

    .line 320
    invoke-static {v5, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    iget-object v1, p0, Lcom/chipsea/btlib/protocal/lxStraightFrame$1;->this$0:Lcom/chipsea/btlib/protocal/lxStraightFrame;

    invoke-static {v1, v0, v2}, Lcom/chipsea/btlib/protocal/lxStraightFrame;->access$100(Lcom/chipsea/btlib/protocal/lxStraightFrame;[BI)Z

    move-result v0

    if-nez v0, :cond_109

    const-string v0, "\u6d4b\u91cf\u6570\u636e\u901a\u77e5\u56de\u590d\u8d85\u65f6,\u9000\u51fa"

    .line 322
    invoke-static {v5, v0}, Lcom/chipsea/btlib/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_109
    return-void
.end method
