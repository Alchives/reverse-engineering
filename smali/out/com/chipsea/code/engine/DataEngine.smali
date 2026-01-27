.class public Lcom/chipsea/code/engine/DataEngine;
.super Ljava/lang/Object;
.source "DataEngine.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DataEngine"

.field private static instance:Lcom/chipsea/code/engine/DataEngine;


# instance fields
.field private context:Landroid/content/Context;

.field private mCacheUtil:Lcom/chipsea/code/util/CacheUtil;

.field private mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

.field private mPushDataDBUtil:Lcom/chipsea/code/db/PushDataDBUtil;

.field private mRemindWeightDBUtil:Lcom/chipsea/code/db/RemindWeightDBUtil;

.field private mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

.field private mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

.field private mRoleDataWeekDBUtil:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

.field private mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

.field private mScaleParser:Lcom/chipsea/code/business/ScaleParser;

.field private mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

.field private mSyncDataDBUtil:Lcom/chipsea/code/db/SyncDataDBUtil;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    .line 74
    invoke-static {p1}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    .line 75
    invoke-static {p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    .line 76
    invoke-static {p1}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDayDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    .line 77
    invoke-static {p1}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataWeekDBUtil:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    .line 78
    invoke-static {p1}, Lcom/chipsea/code/db/RoleDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    .line 79
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 80
    invoke-static {p1}, Lcom/chipsea/code/util/CacheUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/CacheUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mCacheUtil:Lcom/chipsea/code/util/CacheUtil;

    .line 81
    invoke-static {p1}, Lcom/chipsea/code/db/RemindWeightDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RemindWeightDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRemindWeightDBUtil:Lcom/chipsea/code/db/RemindWeightDBUtil;

    .line 82
    invoke-static {p1}, Lcom/chipsea/code/db/PushDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/PushDataDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPushDataDBUtil:Lcom/chipsea/code/db/PushDataDBUtil;

    .line 83
    invoke-static {p1}, Lcom/chipsea/code/db/SyncDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/SyncDataDBUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mSyncDataDBUtil:Lcom/chipsea/code/db/SyncDataDBUtil;

    .line 84
    invoke-static {p1}, Lcom/chipsea/code/business/ScaleParser;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/business/ScaleParser;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->mScaleParser:Lcom/chipsea/code/business/ScaleParser;

    return-void
.end method

.method private compute(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;",
            "Ljava/lang/String;",
            "I)",
            "Lcom/chipsea/mode/RoleDataInfo;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 1708
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1709
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1710
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1711
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1712
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1713
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1714
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1715
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 1716
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 1718
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-nez v11, :cond_185

    .line 1720
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v11}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v14

    const-wide/16 v16, 0x0

    cmp-long v11, v14, v16

    if-nez v11, :cond_51

    .line 1722
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_185

    const/4 v0, 0x0

    return-object v0

    .line 1726
    :cond_51
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v14, 0x0

    :goto_56
    if-ge v14, v11, :cond_185

    .line 1729
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v15

    invoke-static {v15, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-eqz v15, :cond_79

    .line 1730
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1732
    :cond_79
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v15

    invoke-static {v15, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-eqz v15, :cond_9a

    .line 1733
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1735
    :cond_9a
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v15

    invoke-static {v15, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-eqz v15, :cond_bb

    .line 1736
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1738
    :cond_bb
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v15

    invoke-static {v15, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-eqz v15, :cond_dc

    .line 1739
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v5, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1741
    :cond_dc
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v15

    invoke-static {v15, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-eqz v15, :cond_fd

    .line 1742
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1744
    :cond_fd
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v15

    invoke-static {v15, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-eqz v15, :cond_11e

    .line 1745
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v7, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1747
    :cond_11e
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v15

    invoke-static {v15, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-eqz v15, :cond_13f

    .line 1748
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v8, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1750
    :cond_13f
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v15

    invoke-static {v15, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-eqz v15, :cond_160

    .line 1751
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1753
    :cond_160
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v15

    invoke-static {v15, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-eqz v15, :cond_181

    .line 1754
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v15}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v10, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_181
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_56

    .line 1760
    :cond_185
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2bf

    .line 1761
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v11, 0x0

    :goto_190
    if-ge v11, v0, :cond_2bf

    .line 1764
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v14

    if-eqz v14, :cond_1b3

    .line 1765
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1767
    :cond_1b3
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v14

    if-eqz v14, :cond_1d4

    .line 1768
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1770
    :cond_1d4
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v14

    if-eqz v14, :cond_1f5

    .line 1771
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v4, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1773
    :cond_1f5
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v14

    if-eqz v14, :cond_216

    .line 1774
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1776
    :cond_216
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v14

    if-eqz v14, :cond_237

    .line 1777
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1779
    :cond_237
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v14

    if-eqz v14, :cond_258

    .line 1780
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1782
    :cond_258
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v14

    if-eqz v14, :cond_279

    .line 1783
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1785
    :cond_279
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v14

    if-eqz v14, :cond_29a

    .line 1786
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1788
    :cond_29a
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Float;->compare(FF)I

    move-result v14

    if-eqz v14, :cond_2bb

    .line 1789
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v14}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2bb
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_190

    .line 1802
    :cond_2bf
    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 1803
    new-instance v1, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v1}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v11, 0x2e

    .line 1804
    invoke-virtual {v1, v11}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 1805
    new-instance v11, Ljava/text/DecimalFormat;

    const-string v14, "##0.00"

    invoke-direct {v11, v14, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    .line 1806
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_304

    const/4 v1, 0x0

    const/4 v14, 0x0

    .line 1807
    :goto_2dd
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v15

    if-ge v1, v15, :cond_2f1

    .line 1808
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Float;

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v15

    add-float/2addr v14, v15

    add-int/lit8 v1, v1, 0x1

    goto :goto_2dd

    .line 1811
    :cond_2f1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v14, v1

    float-to-double v1, v14

    .line 1810
    invoke-virtual {v11, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    goto :goto_307

    .line 1813
    :cond_304
    invoke-virtual {v0, v13}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 1816
    :goto_307
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_336

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1817
    :goto_30f
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-ge v1, v14, :cond_323

    .line 1818
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Float;

    invoke-virtual {v14}, Ljava/lang/Float;->floatValue()F

    move-result v14

    add-float/2addr v2, v14

    add-int/lit8 v1, v1, 0x1

    goto :goto_30f

    .line 1821
    :cond_323
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v1

    float-to-double v1, v2

    .line 1820
    invoke-virtual {v11, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    goto :goto_339

    .line 1823
    :cond_336
    invoke-virtual {v0, v13}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    .line 1826
    :goto_339
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_368

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1827
    :goto_341
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_355

    .line 1828
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    add-float/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_341

    .line 1831
    :cond_355
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v1

    float-to-double v1, v2

    .line 1830
    invoke-virtual {v11, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    goto :goto_36b

    .line 1833
    :cond_368
    invoke-virtual {v0, v13}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    .line 1836
    :goto_36b
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_39a

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1837
    :goto_373
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_387

    .line 1838
    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    add-float/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_373

    .line 1841
    :cond_387
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v1

    float-to-double v1, v2

    .line 1840
    invoke-virtual {v11, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    goto :goto_39d

    .line 1843
    :cond_39a
    invoke-virtual {v0, v13}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    .line 1846
    :goto_39d
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3cc

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1847
    :goto_3a5
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_3b9

    .line 1848
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    add-float/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_3a5

    .line 1851
    :cond_3b9
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v1

    float-to-double v1, v2

    .line 1850
    invoke-virtual {v11, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    goto :goto_3cf

    .line 1853
    :cond_3cc
    invoke-virtual {v0, v13}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    .line 1856
    :goto_3cf
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3fe

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1857
    :goto_3d7
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_3eb

    .line 1858
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    add-float/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_3d7

    .line 1861
    :cond_3eb
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v1

    float-to-double v1, v2

    .line 1860
    invoke-virtual {v11, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    goto :goto_401

    .line 1863
    :cond_3fe
    invoke-virtual {v0, v13}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    .line 1866
    :goto_401
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_430

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1867
    :goto_409
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_41d

    .line 1868
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    add-float/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_409

    .line 1871
    :cond_41d
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v1

    float-to-double v1, v2

    .line 1870
    invoke-virtual {v11, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    goto :goto_433

    .line 1873
    :cond_430
    invoke-virtual {v0, v13}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    .line 1875
    :goto_433
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_462

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1876
    :goto_43b
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_44f

    .line 1877
    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    add-float/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_43b

    .line 1880
    :cond_44f
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v1

    float-to-double v1, v2

    .line 1879
    invoke-virtual {v11, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    goto :goto_465

    .line 1882
    :cond_462
    invoke-virtual {v0, v13}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    .line 1885
    :goto_465
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_492

    .line 1886
    :goto_46b
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v12, v1, :cond_47f

    .line 1887
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    add-float/2addr v13, v1

    add-int/lit8 v12, v12, 0x1

    goto :goto_46b

    .line 1890
    :cond_47f
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v13, v1

    float-to-double v1, v13

    .line 1889
    invoke-virtual {v11, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    goto :goto_495

    .line 1892
    :cond_492
    invoke-virtual {v0, v13}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    :goto_495
    move-object/from16 v1, p3

    .line 1894
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    move-object/from16 v1, p0

    .line 1895
    iget-object v2, v1, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    move/from16 v2, p4

    .line 1896
    invoke-virtual {v0, v2}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const-string v2, "0000-00-00 00:00:00"

    .line 1897
    invoke-virtual {v0, v2}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    return-object v0
.end method

.method private forWeightDate(Lcom/chipsea/mode/RoleDataInfo;)Ljava/util/ArrayList;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 839
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/chipsea/code/util/StandardUtil;->getWeightLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v0

    .line 840
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/chipsea/code/util/StandardUtil;->getBmiLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v1

    .line 841
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 842
    iget-object v3, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v4, Lcom/leaone/btcontrol/code/R$string;->reportWeight:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    iget-object v6, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v6}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 843
    iget-object v4, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v5

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v7

    invoke-virtual {v4, v5, v6, v7}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4, v0}, Lcom/chipsea/code/engine/DataEngine;->onStandard4forWeight(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 845
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v3, Lcom/leaone/btcontrol/code/R$string;->reportBmi:I

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result p1

    invoke-direct {p0, v0, p1, v1}, Lcom/chipsea/code/engine/DataEngine;->onStandard4(Ljava/lang/String;FI)Ljava/util/Map;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v2
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;
    .registers 3

    .line 88
    sget-object v0, Lcom/chipsea/code/engine/DataEngine;->instance:Lcom/chipsea/code/engine/DataEngine;

    if-nez v0, :cond_1b

    .line 89
    const-class v0, Lcom/chipsea/code/engine/DataEngine;

    monitor-enter v0

    .line 90
    :try_start_7
    sget-object v1, Lcom/chipsea/code/engine/DataEngine;->instance:Lcom/chipsea/code/engine/DataEngine;

    if-nez v1, :cond_16

    .line 91
    new-instance v1, Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/chipsea/code/engine/DataEngine;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/chipsea/code/engine/DataEngine;->instance:Lcom/chipsea/code/engine/DataEngine;

    .line 93
    :cond_16
    monitor-exit v0

    goto :goto_1b

    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw p0

    .line 95
    :cond_1b
    :goto_1b
    sget-object p0, Lcom/chipsea/code/engine/DataEngine;->instance:Lcom/chipsea/code/engine/DataEngine;

    return-object p0
.end method

.method private onStandard3(Ljava/lang/String;FI)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "FI)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 973
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "name"

    .line 974
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-nez p1, :cond_18

    .line 975
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportNoData:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1c

    :cond_18
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    :goto_1c
    const-string p2, "value"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    if-eq p3, p1, :cond_43

    const/4 p1, 0x2

    if-eq p3, p1, :cond_38

    const/4 p1, 0x3

    if-eq p3, p1, :cond_2d

    const/4 p1, 0x0

    const/4 p2, 0x0

    goto :goto_4d

    .line 986
    :cond_2d
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportHigh:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 987
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag3:I

    goto :goto_4d

    .line 982
    :cond_38
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportStandard:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 983
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag2:I

    goto :goto_4d

    .line 978
    :cond_43
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportLow:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 979
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag4:I

    :goto_4d
    const-string p3, "standardName"

    .line 992
    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 993
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "standardImage"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private onStandard3forWeight(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 938
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "name"

    .line 939
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "value"

    .line 940
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    if-eq p3, p1, :cond_31

    const/4 p1, 0x2

    if-eq p3, p1, :cond_26

    const/4 p1, 0x3

    if-eq p3, p1, :cond_1b

    const/4 p1, 0x0

    const/4 p2, 0x0

    goto :goto_3b

    .line 951
    :cond_1b
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportHigh:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 952
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag3:I

    goto :goto_3b

    .line 947
    :cond_26
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportStandard:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 948
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag2:I

    goto :goto_3b

    .line 943
    :cond_31
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportLow:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 944
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag4:I

    :goto_3b
    const-string p3, "standardName"

    .line 957
    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 958
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "standardImage"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private onStandard4(Ljava/lang/String;FI)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "FI)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 860
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "name"

    .line 861
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-nez p1, :cond_18

    .line 862
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportNoData:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1c

    :cond_18
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    :goto_1c
    const-string p2, "value"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    if-eq p3, p1, :cond_51

    const/4 p1, 0x2

    if-eq p3, p1, :cond_46

    const/4 p1, 0x3

    if-eq p3, p1, :cond_3b

    const/4 p1, 0x4

    if-eq p3, p1, :cond_30

    const/4 p1, 0x0

    const/4 p2, 0x0

    goto :goto_5b

    .line 877
    :cond_30
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportObesity:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 878
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag1:I

    goto :goto_5b

    .line 873
    :cond_3b
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportExtraBaggage:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 874
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag3:I

    goto :goto_5b

    .line 869
    :cond_46
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportStandard:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 870
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag2:I

    goto :goto_5b

    .line 865
    :cond_51
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportSlim:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 866
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag4:I

    :goto_5b
    const-string p3, "standardName"

    .line 883
    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 884
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "standardImage"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private onStandard4forWeight(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 899
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "name"

    .line 900
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "value"

    .line 901
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    if-eq p3, p1, :cond_3f

    const/4 p1, 0x2

    if-eq p3, p1, :cond_34

    const/4 p1, 0x3

    if-eq p3, p1, :cond_29

    const/4 p1, 0x4

    if-eq p3, p1, :cond_1e

    const/4 p1, 0x0

    const/4 p2, 0x0

    goto :goto_49

    .line 916
    :cond_1e
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportObesity:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 917
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag1:I

    goto :goto_49

    .line 912
    :cond_29
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportExtraBaggage:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 913
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag3:I

    goto :goto_49

    .line 908
    :cond_34
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportStandard:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 909
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag2:I

    goto :goto_49

    .line 904
    :cond_3f
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget p2, Lcom/leaone/btcontrol/code/R$string;->reportSlim:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 905
    sget p2, Lcom/leaone/btcontrol/code/R$mipmap;->roledata_tag4:I

    :goto_49
    const-string p3, "standardName"

    .line 922
    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 923
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "standardImage"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private onTrendRoleDataItem(Ljava/util/List;II)Ljava/util/List;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;II)",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    move/from16 v0, p2

    move/from16 v1, p3

    .line 729
    new-array v2, v0, [F

    .line 730
    new-array v3, v0, [F

    .line 731
    new-array v4, v0, [F

    .line 732
    new-array v5, v0, [F

    .line 733
    new-array v6, v0, [F

    .line 734
    new-array v7, v0, [F

    .line 735
    new-array v8, v0, [F

    .line 736
    new-array v9, v0, [F

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 739
    :goto_16
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v12

    if-ge v10, v12, :cond_9b

    move-object/from16 v12, p1

    .line 740
    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chipsea/mode/RoleDataInfo;

    const-string v14, "yyyy-MM-dd HH:mm:ss"

    const-string v15, "yyyy-MM-dd"

    if-nez v1, :cond_3b

    .line 742
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v15, v14}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/sql/Timestamp;->valueOf(Ljava/lang/String;)Ljava/sql/Timestamp;

    move-result-object v11

    invoke-virtual {v11}, Ljava/sql/Timestamp;->getDay()I

    move-result v11

    goto :goto_61

    :cond_3b
    move/from16 v16, v11

    const/4 v11, 0x1

    if-ne v1, v11, :cond_53

    .line 744
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v15, v14}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/sql/Timestamp;->valueOf(Ljava/lang/String;)Ljava/sql/Timestamp;

    move-result-object v11

    invoke-virtual {v11}, Ljava/sql/Timestamp;->getDate()I

    move-result v11

    const/4 v14, 0x1

    sub-int/2addr v11, v14

    goto :goto_61

    :cond_53
    const/4 v11, 0x2

    if-ne v1, v11, :cond_5f

    .line 746
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/chipsea/code/util/TimeUtil;->getQuarterWeekIndex(Ljava/lang/String;)I

    move-result v11

    goto :goto_61

    :cond_5f
    move/from16 v11, v16

    :goto_61
    if-ltz v11, :cond_97

    if-lt v11, v0, :cond_67

    add-int/lit8 v11, v0, -0x1

    .line 755
    :cond_67
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v14

    aput v14, v2, v11

    .line 756
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v14

    aput v14, v4, v11

    .line 757
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v14

    aput v14, v5, v11

    .line 759
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v14

    aput v14, v6, v11

    .line 760
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v14

    aput v14, v7, v11

    .line 761
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v14

    aput v14, v8, v11

    .line 762
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v14

    aput v14, v9, v11

    .line 763
    invoke-virtual {v13}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v13

    aput v13, v3, v11

    :cond_97
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_16

    .line 766
    :cond_9b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 767
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 768
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 769
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 770
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 771
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 772
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 773
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 774
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method


# virtual methods
.method public calculateCode(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)I
    .registers 9

    .line 1001
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/chipsea/code/util/StandardUtil;->getBmiCode(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)F

    move-result v0

    .line 1002
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p2, p1, v1}, Lcom/chipsea/code/util/StandardUtil;->getAxungeCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)F

    move-result v1

    .line 1003
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getBoneCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F

    move-result v2

    .line 1004
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F

    move-result v3

    .line 1005
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getMuscleCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F

    move-result v4

    .line 1006
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getVisceraCode(Lcom/chipsea/mode/RoleDataInfo;)F

    move-result v5

    .line 1007
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWaterCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F

    move-result p1

    const/high16 p2, 0x40800000    # 4.0f

    mul-float v0, v0, p2

    add-float/2addr v0, v1

    add-float/2addr v0, v2

    add-float/2addr v0, v3

    add-float/2addr v0, v4

    add-float/2addr v0, v5

    add-float/2addr v0, p1

    float-to-int p1, v0

    return p1
.end method

.method public calculateReachAndUnReach(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Lcom/chipsea/mode/RoleInfo;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/ParamStandardInfo;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/ParamStandardInfo;",
            ">;)V"
        }
    .end annotation

    if-eqz p3, :cond_1ad

    if-nez p4, :cond_6

    goto/16 :goto_1ad

    .line 1021
    :cond_6
    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V

    .line 1022
    invoke-virtual {p4}, Ljava/util/ArrayList;->clear()V

    .line 1024
    new-instance v0, Lcom/chipsea/mode/ParamStandardInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/ParamStandardInfo;-><init>()V

    .line 1025
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ParamStandardInfo;->setLevel(I)V

    const-string v1, "weight"

    .line 1026
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ParamStandardInfo;->setName(Ljava/lang/String;)V

    .line 1027
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ParamStandardInfo;->setValue(F)V

    .line 1028
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/chipsea/code/util/StandardUtil;->getBmiCode(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/ParamStandardInfo;->setCode(F)V

    .line 1031
    new-instance v1, Lcom/chipsea/mode/ParamStandardInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/ParamStandardInfo;-><init>()V

    .line 1032
    iget-object v2, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p2, p1, v2}, Lcom/chipsea/code/util/StandardUtil;->getAxungeLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/ParamStandardInfo;->setLevel(I)V

    const-string v2, "axunge"

    .line 1033
    invoke-virtual {v1, v2}, Lcom/chipsea/mode/ParamStandardInfo;->setName(Ljava/lang/String;)V

    .line 1034
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/ParamStandardInfo;->setValue(F)V

    .line 1035
    iget-object v2, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p2, p1, v2}, Lcom/chipsea/code/util/StandardUtil;->getAxungeCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/mode/ParamStandardInfo;->setCode(F)V

    .line 1038
    new-instance v2, Lcom/chipsea/mode/ParamStandardInfo;

    invoke-direct {v2}, Lcom/chipsea/mode/ParamStandardInfo;-><init>()V

    .line 1039
    iget-object v3, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p1, v3}, Lcom/chipsea/code/util/StandardUtil;->getBmiLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/ParamStandardInfo;->setLevel(I)V

    const-string v3, "bmi"

    .line 1040
    invoke-virtual {v2, v3}, Lcom/chipsea/mode/ParamStandardInfo;->setName(Ljava/lang/String;)V

    .line 1041
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/ParamStandardInfo;->setValue(F)V

    .line 1042
    iget-object v3, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p1, v3}, Lcom/chipsea/code/util/StandardUtil;->getBmiCode(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/mode/ParamStandardInfo;->setCode(F)V

    .line 1045
    new-instance v3, Lcom/chipsea/mode/ParamStandardInfo;

    invoke-direct {v3}, Lcom/chipsea/mode/ParamStandardInfo;-><init>()V

    .line 1046
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getBoneLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/ParamStandardInfo;->setLevel(I)V

    const-string v4, "bone"

    .line 1047
    invoke-virtual {v3, v4}, Lcom/chipsea/mode/ParamStandardInfo;->setName(Ljava/lang/String;)V

    .line 1048
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/ParamStandardInfo;->setValue(F)V

    .line 1049
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getBoneCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/mode/ParamStandardInfo;->setCode(F)V

    .line 1052
    new-instance v4, Lcom/chipsea/mode/ParamStandardInfo;

    invoke-direct {v4}, Lcom/chipsea/mode/ParamStandardInfo;-><init>()V

    .line 1053
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/chipsea/mode/ParamStandardInfo;->setLevel(I)V

    const-string v5, "metabolism"

    .line 1055
    invoke-virtual {v4, v5}, Lcom/chipsea/mode/ParamStandardInfo;->setName(Ljava/lang/String;)V

    .line 1056
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v5

    invoke-virtual {v4, v5}, Lcom/chipsea/mode/ParamStandardInfo;->setValue(F)V

    .line 1058
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F

    move-result v5

    .line 1057
    invoke-virtual {v4, v5}, Lcom/chipsea/mode/ParamStandardInfo;->setCode(F)V

    .line 1061
    new-instance v5, Lcom/chipsea/mode/ParamStandardInfo;

    invoke-direct {v5}, Lcom/chipsea/mode/ParamStandardInfo;-><init>()V

    .line 1062
    iget-object v6, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p2, p1, v6}, Lcom/chipsea/code/util/StandardUtil;->getMuscleLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/ParamStandardInfo;->setLevel(I)V

    const-string v6, "muscle"

    .line 1063
    invoke-virtual {v5, v6}, Lcom/chipsea/mode/ParamStandardInfo;->setName(Ljava/lang/String;)V

    .line 1064
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/ParamStandardInfo;->setValue(F)V

    .line 1065
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getMuscleCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F

    move-result v6

    invoke-virtual {v5, v6}, Lcom/chipsea/mode/ParamStandardInfo;->setCode(F)V

    .line 1068
    new-instance v6, Lcom/chipsea/mode/ParamStandardInfo;

    invoke-direct {v6}, Lcom/chipsea/mode/ParamStandardInfo;-><init>()V

    .line 1069
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getVisceraLevel(Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/chipsea/mode/ParamStandardInfo;->setLevel(I)V

    const-string v7, "viscera"

    .line 1070
    invoke-virtual {v6, v7}, Lcom/chipsea/mode/ParamStandardInfo;->setName(Ljava/lang/String;)V

    .line 1071
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v7

    invoke-virtual {v6, v7}, Lcom/chipsea/mode/ParamStandardInfo;->setValue(F)V

    .line 1072
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getVisceraCode(Lcom/chipsea/mode/RoleDataInfo;)F

    move-result v7

    invoke-virtual {v6, v7}, Lcom/chipsea/mode/ParamStandardInfo;->setCode(F)V

    .line 1075
    new-instance v7, Lcom/chipsea/mode/ParamStandardInfo;

    invoke-direct {v7}, Lcom/chipsea/mode/ParamStandardInfo;-><init>()V

    .line 1076
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWaterLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/chipsea/mode/ParamStandardInfo;->setLevel(I)V

    const-string v8, "water"

    .line 1077
    invoke-virtual {v7, v8}, Lcom/chipsea/mode/ParamStandardInfo;->setName(Ljava/lang/String;)V

    .line 1078
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v8

    invoke-virtual {v7, v8}, Lcom/chipsea/mode/ParamStandardInfo;->setValue(F)V

    .line 1079
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWaterCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F

    move-result p1

    invoke-virtual {v7, p1}, Lcom/chipsea/mode/ParamStandardInfo;->setCode(F)V

    .line 1082
    invoke-virtual {v2}, Lcom/chipsea/mode/ParamStandardInfo;->getValue()F

    move-result p1

    const/4 p2, 0x2

    const/4 v8, 0x0

    cmpl-float p1, p1, v8

    if-eqz p1, :cond_12f

    .line 1083
    invoke-virtual {v2}, Lcom/chipsea/mode/ParamStandardInfo;->getLevel()I

    move-result p1

    if-ne p1, p2, :cond_129

    .line 1084
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1085
    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12f

    .line 1087
    :cond_129
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1088
    invoke-virtual {p4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1093
    :cond_12f
    :goto_12f
    invoke-virtual {v1}, Lcom/chipsea/mode/ParamStandardInfo;->getValue()F

    move-result p1

    cmpl-float p1, p1, v8

    if-eqz p1, :cond_144

    .line 1094
    invoke-virtual {v1}, Lcom/chipsea/mode/ParamStandardInfo;->getLevel()I

    move-result p1

    if-ne p1, p2, :cond_141

    .line 1095
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_144

    .line 1097
    :cond_141
    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1102
    :cond_144
    :goto_144
    invoke-virtual {v3}, Lcom/chipsea/mode/ParamStandardInfo;->getValue()F

    move-result p1

    cmpl-float p1, p1, v8

    if-eqz p1, :cond_159

    .line 1103
    invoke-virtual {v3}, Lcom/chipsea/mode/ParamStandardInfo;->getLevel()I

    move-result p1

    if-lt p1, p2, :cond_156

    .line 1104
    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_159

    .line 1106
    :cond_156
    invoke-virtual {p4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1111
    :cond_159
    :goto_159
    invoke-virtual {v4}, Lcom/chipsea/mode/ParamStandardInfo;->getValue()F

    move-result p1

    cmpl-float p1, p1, v8

    if-eqz p1, :cond_16e

    .line 1112
    invoke-virtual {v4}, Lcom/chipsea/mode/ParamStandardInfo;->getLevel()I

    move-result p1

    if-lt p1, p2, :cond_16b

    .line 1113
    invoke-virtual {p3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16e

    .line 1115
    :cond_16b
    invoke-virtual {p4, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1120
    :cond_16e
    :goto_16e
    invoke-virtual {v5}, Lcom/chipsea/mode/ParamStandardInfo;->getValue()F

    move-result p1

    cmpl-float p1, p1, v8

    if-eqz p1, :cond_183

    .line 1121
    invoke-virtual {v5}, Lcom/chipsea/mode/ParamStandardInfo;->getLevel()I

    move-result p1

    if-lt p1, p2, :cond_180

    .line 1122
    invoke-virtual {p3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_183

    .line 1124
    :cond_180
    invoke-virtual {p4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1129
    :cond_183
    :goto_183
    invoke-virtual {v6}, Lcom/chipsea/mode/ParamStandardInfo;->getValue()F

    move-result p1

    cmpl-float p1, p1, v8

    if-eqz p1, :cond_198

    .line 1130
    invoke-virtual {v6}, Lcom/chipsea/mode/ParamStandardInfo;->getLevel()I

    move-result p1

    if-ne p1, p2, :cond_195

    .line 1131
    invoke-virtual {p3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_198

    .line 1133
    :cond_195
    invoke-virtual {p4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1138
    :cond_198
    :goto_198
    invoke-virtual {v7}, Lcom/chipsea/mode/ParamStandardInfo;->getValue()F

    move-result p1

    cmpl-float p1, p1, v8

    if-eqz p1, :cond_1ad

    .line 1139
    invoke-virtual {v7}, Lcom/chipsea/mode/ParamStandardInfo;->getLevel()I

    move-result p1

    if-lt p1, p2, :cond_1aa

    .line 1140
    invoke-virtual {p3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1ad

    .line 1142
    :cond_1aa
    invoke-virtual {p4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1ad
    :goto_1ad
    return-void
.end method

.method public clearRole()V
    .registers 2

    .line 555
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/db/RoleDBUtil;->clearRole()I

    return-void
.end method

.method public clearRoleAndRoleData(Lcom/chipsea/mode/RoleInfo;)V
    .registers 5

    .line 565
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDBUtil;->removeRole(Lcom/chipsea/mode/RoleInfo;)I

    .line 566
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    if-ne v0, v1, :cond_1e

    .line 567
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getMainRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setRoleInfo(Lcom/chipsea/mode/RoleInfo;)V

    .line 570
    :cond_1e
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->removeRoleDataByRoleId(J)I

    .line 572
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->removeRoleDataDay(I)I

    .line 574
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataWeekDBUtil:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->removeRoleDataWeekByRoleId(I)I

    return-void
.end method

.method public clearTables()V
    .registers 3

    .line 1355
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/db/DBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/DBUtil;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/DBUtil;->clearTables(I)V

    return-void
.end method

.method public creatVisitorAccount()V
    .registers 4

    .line 1288
    new-instance v0, Lcom/chipsea/mode/AccountInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/AccountInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/chipsea/code/engine/DataEngine;->setAccount(Lcom/chipsea/mode/AccountInfo;)V

    .line 1289
    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/chipsea/code/engine/DataEngine;->setRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 1291
    new-instance v0, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    const/4 v1, -0x1

    .line 1292
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setId(I)V

    .line 1293
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/code/R$string;->visitor:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    .line 1294
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/code/R$string;->man:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    const/16 v1, 0xa0

    .line 1295
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    const-string v1, "1990-01-01"

    .line 1296
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    .line 1297
    invoke-static {}, Lcom/chipsea/code/util/TimeUtil;->getCurDateAndTime()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setCreate_time(Ljava/lang/String;)V

    .line 1298
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->hasMainRole()Z

    move-result v1

    if-nez v1, :cond_4b

    .line 1299
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {v1, v0}, Lcom/chipsea/code/db/RoleDBUtil;->createRole(Lcom/chipsea/mode/RoleInfo;)I

    .line 1301
    :cond_4b
    invoke-virtual {p0, v0}, Lcom/chipsea/code/engine/DataEngine;->setRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 1302
    invoke-virtual {p0, v0}, Lcom/chipsea/code/engine/DataEngine;->setMainRole(Lcom/chipsea/mode/RoleInfo;)V

    return-void
.end method

.method public csFatRoleDataInfo(Lcom/chipsea/btlib/model/device/CsFatScale;)Lcom/chipsea/mode/RoleDataInfo;
    .registers 7

    .line 1171
    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 1172
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    .line 1173
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getRoleId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 1174
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeight()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 1175
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    iget-object v2, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v2}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeight()D

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/code/util/StandardUtil;->getBMI(ID)F

    move-result v1

    const/high16 v2, 0x42200000    # 40.0f

    cmpl-float v3, v1, v2

    if-lez v3, :cond_3d

    const/high16 v1, 0x42200000    # 40.0f

    .line 1176
    :cond_3d
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    .line 1177
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getAxunge()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    .line 1178
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getAge()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    .line 1179
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getBone()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    .line 1180
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getBmr()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    .line 1181
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getMuscle()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    .line 1182
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getVisceral_fat()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    .line 1183
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWater()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    .line 1184
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->dateTimeChange(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const-string v1, "0000-00-00 00:00:00"

    .line 1185
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    .line 1186
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getScaleProperty()B

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setScaleProperty(B)V

    .line 1187
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getScaleWeight()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setScaleWeight(Ljava/lang/String;)V

    .line 1188
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mScaleParser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v1}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/mode/RoleDataInfo;->setProductid(J)V

    .line 1189
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getImpedance()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setR1(F)V

    return-object v0
.end method

.method public csWeightRoleDataInfo(FLjava/lang/String;BF)Lcom/chipsea/mode/RoleDataInfo;
    .registers 8

    .line 1149
    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 1150
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const/4 v1, 0x0

    .line 1151
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 1152
    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 1153
    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setScaleWeight(Ljava/lang/String;)V

    .line 1154
    invoke-virtual {v0, p3}, Lcom/chipsea/mode/RoleDataInfo;->setScaleProperty(B)V

    .line 1155
    iget-object p2, p0, Lcom/chipsea/code/engine/DataEngine;->mScaleParser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {p2}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/mode/ScaleInfo;->getProduct_id()I

    move-result p2

    int-to-long p2, p2

    invoke-virtual {v0, p2, p3}, Lcom/chipsea/mode/RoleDataInfo;->setProductid(J)V

    .line 1156
    iget-object p2, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    iget-object p3, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {p3}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object p3

    invoke-virtual {p3}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p3

    float-to-double v1, p1

    invoke-virtual {p2, p3, v1, v2}, Lcom/chipsea/code/util/StandardUtil;->getBMI(ID)F

    move-result p1

    const/high16 p2, 0x42200000    # 40.0f

    cmpl-float p3, p1, p2

    if-lez p3, :cond_46

    const/high16 p1, 0x42200000    # 40.0f

    .line 1157
    :cond_46
    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    .line 1158
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->dateTimeChange(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    const-string p1, "0000-00-00 00:00:00"

    .line 1159
    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    .line 1160
    invoke-virtual {v0, p4}, Lcom/chipsea/mode/RoleDataInfo;->setR1(F)V

    return-object v0
.end method

.method public findDeleteRoleDatasByRoleId(I)Ljava/util/ArrayList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 628
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->findDeleteRoleDatasByRoleId(I)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public findRole(I)Lcom/chipsea/mode/RoleInfo;
    .registers 3

    .line 461
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleById(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    return-object p1
.end method

.method public findRoleALL()Ljava/util/ArrayList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 542
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public findRoleByListId(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 546
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleByIdList(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public findRoleDataWithArgs(II)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 657
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1, p1, p2}, Lcom/chipsea/code/db/RoleDataDBUtil;->findRoleDataAllByAccountId(III)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public findRoleDataWithArgs(Ljava/util/Map;IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[F>;>;II",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p2, :cond_1d

    .line 673
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    invoke-virtual {v1, p3, p4, p5}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->findRoleDataDayBetweenTime(ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p3

    .line 674
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p5

    if-lez p5, :cond_18

    const/4 p5, 0x7

    .line 675
    invoke-direct {p0, p3, p5, p2}, Lcom/chipsea/code/engine/DataEngine;->onTrendRoleDataItem(Ljava/util/List;II)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p4, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    .line 677
    :cond_18
    invoke-interface {p1, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1b
    move-object v0, p3

    goto :goto_59

    :cond_1d
    const/4 v1, 0x1

    if-ne p2, v1, :cond_3c

    .line 680
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    invoke-virtual {v1, p3, p4, p5}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->findRoleDataDayBetweenTime(ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p3

    .line 681
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p5

    if-lez p5, :cond_38

    .line 682
    invoke-static {p4}, Lcom/chipsea/code/util/TimeUtil;->getDaysWithDate(Ljava/lang/String;)I

    move-result p5

    invoke-direct {p0, p3, p5, p2}, Lcom/chipsea/code/engine/DataEngine;->onTrendRoleDataItem(Ljava/util/List;II)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p4, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    .line 684
    :cond_38
    invoke-interface {p1, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    :cond_3c
    const/4 v1, 0x2

    if-ne p2, v1, :cond_59

    .line 687
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataWeekDBUtil:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    invoke-virtual {v1, p3, p4, p5}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->findRoleDataWeekBetweenTime(ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p3

    .line 688
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p5

    if-lez p5, :cond_55

    const/16 p5, 0xd

    .line 689
    invoke-direct {p0, p3, p5, p2}, Lcom/chipsea/code/engine/DataEngine;->onTrendRoleDataItem(Ljava/util/List;II)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p4, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    .line 691
    :cond_55
    invoke-interface {p1, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    :cond_59
    :goto_59
    return-object v0
.end method

.method public findRoleDataWithArgs(Ljava/util/Map;ILjava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[F>;>;I",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p2, :cond_22

    .line 706
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_6b

    .line 707
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getWeekDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 708
    aget-object v0, v1, v0

    const/4 v1, 0x7

    invoke-direct {p0, p3, v1, p2}, Lcom/chipsea/code/engine/DataEngine;->onTrendRoleDataItem(Ljava/util/List;II)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6b

    :cond_22
    const/4 v1, 0x1

    if-ne p2, v1, :cond_49

    .line 711
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_6b

    .line 712
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getMonthDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 713
    aget-object v2, v1, v0

    aget-object v0, v1, v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getDaysWithDate(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p3, v0, p2}, Lcom/chipsea/code/engine/DataEngine;->onTrendRoleDataItem(Ljava/util/List;II)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6b

    :cond_49
    const/4 v1, 0x2

    if-ne p2, v1, :cond_6b

    .line 716
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_6b

    .line 717
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/TimeUtil;->getMonthDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 718
    aget-object v0, v1, v0

    const/16 v1, 0xd

    invoke-direct {p0, p3, v1, p2}, Lcom/chipsea/code/engine/DataEngine;->onTrendRoleDataItem(Ljava/util/List;II)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6b
    :goto_6b
    return-void
.end method

.method public findRoles()Ljava/util/ArrayList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 528
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->findRoleALL()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 529
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_11

    const/4 v1, 0x0

    .line 530
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public findUnSyncRoleDatasByRoleId(I)Ljava/util/ArrayList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;"
        }
    .end annotation

    .line 618
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->findUnSyncRoleDatasByRoleId(I)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public forFatDate(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Ljava/util/ArrayList;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Lcom/chipsea/mode/RoleInfo;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 810
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 811
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v2, Lcom/leaone/btcontrol/code/R$string;->reportWeight:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    iget-object v5, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v5}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 812
    iget-object v3, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v4, Lcom/leaone/btcontrol/code/R$string;->reportBmi:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 813
    iget-object v4, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v6, Lcom/leaone/btcontrol/code/R$string;->reportAxunge:I

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 814
    iget-object v6, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v7, Lcom/leaone/btcontrol/code/R$string;->reportMuscle:I

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 815
    iget-object v7, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v8, Lcom/leaone/btcontrol/code/R$string;->reportViscera:I

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 816
    iget-object v8, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v9, Lcom/leaone/btcontrol/code/R$string;->reportBone:I

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-array v9, v2, [Ljava/lang/Object;

    iget-object v10, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    iget-object v11, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v11}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v5

    invoke-static {v8, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 817
    iget-object v9, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v10, Lcom/leaone/btcontrol/code/R$string;->reportWater:I

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 818
    iget-object v10, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v11, Lcom/leaone/btcontrol/code/R$string;->reportMetabolism:I

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v11, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    sget v12, Lcom/leaone/btcontrol/code/R$string;->metabolismUnit:I

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v2, v5

    invoke-static {v10, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 820
    iget-object v5, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v10

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v12

    invoke-virtual {v5, v10, v11, v12}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v5

    iget-object v10, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    .line 821
    invoke-static {p1, v10}, Lcom/chipsea/code/util/StandardUtil;->getWeightLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v10

    .line 820
    invoke-direct {p0, v1, v5, v10}, Lcom/chipsea/code/engine/DataEngine;->onStandard4forWeight(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 822
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v1

    iget-object v5, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p1, v5}, Lcom/chipsea/code/util/StandardUtil;->getBmiLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v5

    invoke-direct {p0, v3, v1, v5}, Lcom/chipsea/code/engine/DataEngine;->onStandard4(Ljava/lang/String;FI)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 823
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    iget-object v3, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p2, p1, v3}, Lcom/chipsea/code/util/StandardUtil;->getAxungeLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v3

    invoke-direct {p0, v4, v1, v3}, Lcom/chipsea/code/engine/DataEngine;->onStandard4(Ljava/lang/String;FI)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 824
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v1

    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getVisceraLevel(Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v3

    invoke-direct {p0, v7, v1, v3}, Lcom/chipsea/code/engine/DataEngine;->onStandard4(Ljava/lang/String;FI)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 825
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    iget-object v3, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-static {p2, p1, v3}, Lcom/chipsea/code/util/StandardUtil;->getMuscleLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v3

    invoke-direct {p0, v6, v1, v3}, Lcom/chipsea/code/engine/DataEngine;->onStandard3(Ljava/lang/String;FI)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 826
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v3

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v4

    const-string v5, ""

    invoke-virtual {v1, v3, v5, v4}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    .line 827
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getBoneLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v3

    .line 826
    invoke-direct {p0, v8, v1, v3}, Lcom/chipsea/code/engine/DataEngine;->onStandard3forWeight(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 828
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWaterLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v3

    invoke-direct {p0, v9, v1, v3}, Lcom/chipsea/code/engine/DataEngine;->onStandard3(Ljava/lang/String;FI)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 829
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p1

    invoke-direct {p0, v2, v1, p1}, Lcom/chipsea/code/engine/DataEngine;->onStandard3(Ljava/lang/String;FI)Ljava/util/Map;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getAccount()Lcom/chipsea/mode/AccountInfo;
    .registers 2

    .line 1271
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    return-object v0
.end method

.method public getCategories()Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 202
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getJsonCategoryInfo()Lcom/chipsea/mode/json/JsonCategoryInfo;

    move-result-object v0

    .line 203
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-nez v0, :cond_c

    return-object v1

    .line 206
    :cond_c
    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonCategoryInfo;->getCate()Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_13

    return-object v1

    :cond_13
    const/4 v2, 0x0

    .line 209
    :goto_14
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_3d

    .line 210
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/CategoryInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/CategoryInfo;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_3d
    return-object v1
.end method

.method public getCurRole()Lcom/chipsea/mode/RoleInfo;
    .registers 2

    .line 411
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    return-object v0
.end method

.method public getGoalCompare(Lcom/chipsea/code/bean/DataBean;I)Ljava/lang/String;
    .registers 6

    const-string v0, "- -"

    if-eqz p1, :cond_89

    .line 1456
    invoke-virtual {p0, p2}, Lcom/chipsea/code/engine/DataEngine;->findRole(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object p2

    .line 1457
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v1

    if-eqz v1, :cond_89

    if-nez p2, :cond_11

    goto :goto_89

    .line 1461
    :cond_11
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_89

    .line 1462
    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getWeight()F

    move-result v0

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result p2

    sub-float/2addr v0, p2

    const-string p2, ""

    cmpg-float v1, v0, v2

    if-gez v1, :cond_4b

    .line 1472
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 1473
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getScaleproperty()B

    move-result p1

    invoke-virtual {v1, v0, p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1474
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "+"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4b
    cmpl-float v1, v0, v2

    if-nez v1, :cond_6b

    .line 1476
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getScaleproperty()B

    move-result p1

    invoke-virtual {v1, v0, p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1477
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1479
    :cond_6b
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getScaleproperty()B

    move-result p1

    invoke-virtual {v1, v0, p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1480
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_89
    :goto_89
    return-object v0
.end method

.method public getGoalCompare(Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;
    .registers 6

    const-string v0, "- -"

    if-eqz p1, :cond_8d

    .line 1420
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/chipsea/code/engine/DataEngine;->findRole(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    .line 1421
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v2

    if-eqz v2, :cond_8d

    if-nez v1, :cond_15

    goto :goto_8d

    .line 1425
    :cond_15
    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_8d

    .line 1426
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v0

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v1

    sub-float/2addr v0, v1

    const-string v1, ""

    cmpg-float v2, v0, v3

    if-gez v2, :cond_4f

    .line 1435
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 1436
    iget-object v2, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    invoke-virtual {v2, v0, v1, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4f
    cmpl-float v2, v0, v3

    if-nez v2, :cond_6f

    .line 1439
    iget-object v2, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    invoke-virtual {v2, v0, v1, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1442
    :cond_6f
    iget-object v2, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    invoke-virtual {v2, v0, v1, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1443
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8d
    :goto_8d
    return-object v0
.end method

.method public getJsonCategoryInfo()Lcom/chipsea/mode/json/JsonCategoryInfo;
    .registers 2

    .line 193
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getCategoryInfo()Lcom/chipsea/mode/json/JsonCategoryInfo;

    move-result-object v0

    return-object v0
.end method

.method public getLastWeekCompare(Lcom/chipsea/code/bean/DataBean;I)Ljava/lang/String;
    .registers 6

    .line 1391
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    const-string v1, "- -"

    if-eqz v0, :cond_7d

    if-nez p1, :cond_b

    goto :goto_7d

    .line 1393
    :cond_b
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, p2}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    if-eqz p2, :cond_7d

    .line 1396
    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getWeight()F

    move-result v0

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result p2

    sub-float/2addr v0, p2

    const/4 p2, 0x0

    const-string v1, ""

    cmpg-float v2, v0, p2

    if-gez v2, :cond_49

    .line 1399
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    .line 1400
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getScaleproperty()B

    move-result p1

    invoke-virtual {v0, p2, v1, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1401
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_49
    cmpl-float p2, v0, p2

    if-nez p2, :cond_5f

    .line 1403
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1405
    :cond_5f
    iget-object p2, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/code/bean/DataBean;->getScaleproperty()B

    move-result p1

    invoke-virtual {p2, v0, v1, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1406
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "+"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7d
    :goto_7d
    return-object v1
.end method

.method public getLastWeekCompare(Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;
    .registers 6

    .line 1364
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result v0

    const-string v1, "- -"

    if-eqz v0, :cond_81

    if-nez p1, :cond_b

    goto :goto_81

    .line 1366
    :cond_b
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    .line 1367
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v3

    .line 1366
    invoke-virtual {v0, v2, v3}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    if-eqz v0, :cond_81

    .line 1369
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v0

    sub-float/2addr v1, v0

    const/4 v0, 0x0

    const-string v2, ""

    cmpg-float v3, v1, v0

    if-gez v3, :cond_4d

    .line 1372
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 1373
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    invoke-virtual {v1, v0, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1374
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4d
    cmpl-float v0, v1, v0

    if-nez v0, :cond_63

    .line 1376
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1378
    :cond_63
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    invoke-virtual {v0, v1, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 1379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_81
    :goto_81
    return-object v1
.end method

.method public getLengthUnit()I
    .registers 2

    .line 335
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntLengthUnit()I

    move-result v0

    return v0
.end method

.method public getMainRole()Lcom/chipsea/mode/RoleInfo;
    .registers 2

    .line 429
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getMainRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    return-object v0
.end method

.method public getNetworkState()I
    .registers 2

    .line 258
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getNetworkState()I

    move-result v0

    return v0
.end method

.method public getProductMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chipsea/mode/json/JsonProductInfo;",
            ">;"
        }
    .end annotation

    .line 278
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getProductMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getPushInfo(II)Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/PushInfo;",
            ">;"
        }
    .end annotation

    .line 172
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPushDataDBUtil:Lcom/chipsea/code/db/PushDataDBUtil;

    invoke-virtual {v0, p1, p2}, Lcom/chipsea/code/db/PushDataDBUtil;->findPushInfoWithCount(II)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public getRoleData()Lcom/chipsea/mode/RoleDataInfo;
    .registers 2

    .line 637
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getRoleData()Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    return-object v0
.end method

.method public getScale()Lcom/chipsea/mode/ScaleInfo;
    .registers 2

    .line 1347
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mScaleParser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    return-object v0
.end method

.method public getSyncDataInfo(J)Lcom/chipsea/mode/SyncDataInfo;
    .registers 5

    .line 140
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mSyncDataDBUtil:Lcom/chipsea/code/db/SyncDataDBUtil;

    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1, p1, p2}, Lcom/chipsea/code/db/SyncDataDBUtil;->findSyncDataInfoById(IJ)Lcom/chipsea/mode/SyncDataInfo;

    move-result-object p1

    return-object p1
.end method

.method public getSyncLastSyncMin()J
    .registers 3

    .line 121
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mSyncDataDBUtil:Lcom/chipsea/code/db/SyncDataDBUtil;

    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/SyncDataDBUtil;->findSyncLastSyncMinByAccountId(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSyncStartMin()J
    .registers 3

    .line 112
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mSyncDataDBUtil:Lcom/chipsea/code/db/SyncDataDBUtil;

    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/SyncDataDBUtil;->findSyncStartMinByAccountId(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getUser_agent()Ljava/lang/String;
    .registers 4

    .line 1488
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1489
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1490
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1491
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " (Android;"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1492
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ";"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1493
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVersionName()Ljava/lang/String;
    .registers 4

    .line 1505
    :try_start_0
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1507
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    .line 1508
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 1507
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 1509
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_13
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_13} :catch_14

    goto :goto_19

    :catch_14
    move-exception v0

    .line 1511
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const/4 v0, 0x0

    :goto_19
    return-object v0
.end method

.method public getWeightExchangeUnit()I
    .registers 2

    .line 1221
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v0

    return v0
.end method

.method public getWeightExchangeValue(F)F
    .registers 3

    .line 1200
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(F)F

    move-result p1

    return p1
.end method

.method public getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;
    .registers 5

    .line 1212
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v0, p1, p2, p3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getWeightUnit()I
    .registers 2

    .line 322
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v0

    return v0
.end method

.method public hasMainRole()Z
    .registers 2

    .line 438
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public isAccountLogined()Z
    .registers 2

    .line 1280
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public isBluetoothBounded()Z
    .registers 3

    .line 356
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getBluetoothState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method public isChinese()Z
    .registers 3

    .line 99
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 100
    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    .line 101
    sget-object v1, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isDeviceBounded()Z
    .registers 3

    .line 1338
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getMac()Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isFatScale()Z
    .registers 3

    .line 1329
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mScaleParser:Lcom/chipsea/code/business/ScaleParser;

    invoke-virtual {v0}, Lcom/chipsea/code/business/ScaleParser;->getScale()Lcom/chipsea/mode/ScaleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/ScaleInfo;->getType_id()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    return v1
.end method

.method public isLoginFirst()Z
    .registers 3

    .line 384
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getAppstate()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public isMainRole(Lcom/chipsea/mode/RoleInfo;)Z
    .registers 3

    .line 451
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    if-ne v0, p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    return p1
.end method

.method public isOpenAppFirst()Z
    .registers 2

    .line 367
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getAppstate()I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public isQQLogin()Z
    .registers 4

    .line 1242
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getQq()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 1243
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    return v0
.end method

.method public isSinaLogin()Z
    .registers 4

    .line 1252
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getSina_blog()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 1253
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    return v0
.end method

.method public isUIDLogin()Z
    .registers 4

    .line 1232
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getPhone()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 1233
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    return v0
.end method

.method public isVisitor()Z
    .registers 3

    .line 442
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method public loginOut()V
    .registers 3

    .line 1309
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    new-instance v1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setMainRoleInfo(Lcom/chipsea/mode/RoleInfo;)V

    .line 1310
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    new-instance v1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setRoleInfo(Lcom/chipsea/mode/RoleInfo;)V

    .line 1311
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    new-instance v1, Lcom/chipsea/mode/AccountInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/AccountInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setAccountInfo(Lcom/chipsea/mode/AccountInfo;)V

    .line 1315
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    new-instance v1, Lcom/chipsea/mode/HeadInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/HeadInfo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setHeadInfo(Lcom/chipsea/mode/HeadInfo;)V

    .line 1316
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    const/16 v1, 0x578

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setIntWeightUnit(I)V

    .line 1317
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setIntLengthUnit(I)V

    .line 1318
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/db/RoleDBUtil;->clearRole()I

    return-void
.end method

.method public matchRole(FLjava/util/ArrayList;)I
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 1555
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {v0, p2}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleByIdList(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p2

    const/4 v0, 0x0

    const/high16 v1, 0x40400000    # 3.0f

    const/4 v1, 0x0

    const/high16 v2, 0x40400000    # 3.0f

    .line 1556
    :goto_c
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_3f

    .line 1557
    iget-object v3, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByRoleId(I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v3

    if-eqz v3, :cond_3c

    .line 1559
    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v3

    sub-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v4, v3, v2

    if-gez v4, :cond_3c

    .line 1562
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    move v2, v3

    :cond_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_3f
    return v1
.end method

.method public matchRole(F)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation

    .line 1526
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1528
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    iget-object v2, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    .line 1529
    invoke-virtual {v2}, Lcom/chipsea/code/util/PrefsUtil;->getAccountInfo()Lcom/chipsea/mode/AccountInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/code/db/RoleDBUtil;->findRoleAllByAccountId(I)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    .line 1531
    :goto_16
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_49

    .line 1532
    iget-object v3, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByRoleId(I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v3

    if-eqz v3, :cond_46

    .line 1534
    invoke-virtual {v3}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v3

    sub-float/2addr v3, p1

    const/high16 v4, -0x3fc00000    # -3.0f

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_46

    const/high16 v4, 0x40400000    # 3.0f

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_46

    .line 1536
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_46
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_49
    return-object v0
.end method

.method public moditySyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V
    .registers 3

    .line 149
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mSyncDataDBUtil:Lcom/chipsea/code/db/SyncDataDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/SyncDataDBUtil;->modifySyncDataInfoById(Lcom/chipsea/mode/SyncDataInfo;)V

    return-void
.end method

.method public onAddWeight(FLjava/lang/String;BLcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleDataInfo;
    .registers 7

    .line 590
    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    .line 591
    invoke-virtual {p4}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    .line 592
    invoke-virtual {p4}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 593
    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 594
    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setScaleWeight(Ljava/lang/String;)V

    .line 595
    invoke-virtual {v0, p3}, Lcom/chipsea/mode/RoleDataInfo;->setScaleProperty(B)V

    const-wide/16 p1, 0x65

    .line 597
    invoke-virtual {v0, p1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setProductid(J)V

    .line 598
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->dateTimeChange(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    .line 599
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {p4}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p2

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result p3

    float-to-double p3, p3

    invoke-virtual {p1, p2, p3, p4}, Lcom/chipsea/code/util/StandardUtil;->getBMI(ID)F

    move-result p1

    const/high16 p2, 0x42200000    # 40.0f

    cmpl-float p3, p1, p2

    if-lez p3, :cond_44

    const/high16 p1, 0x42200000    # 40.0f

    .line 600
    :cond_44
    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    .line 606
    invoke-virtual {p0, v0}, Lcom/chipsea/code/engine/DataEngine;->setRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 607
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->createRoleData(Lcom/chipsea/mode/RoleDataInfo;)J

    return-object v0
.end method

.method public onCategoryInfo()Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 219
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getJsonCategoryInfo()Lcom/chipsea/mode/json/JsonCategoryInfo;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 223
    :cond_8
    invoke-virtual {v0}, Lcom/chipsea/mode/json/JsonCategoryInfo;->getCate()Ljava/util/ArrayList;

    move-result-object v0

    .line 224
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 226
    :goto_13
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_6a

    .line 227
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 228
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/CategoryInfo;

    .line 229
    invoke-virtual {v5}, Lcom/chipsea/mode/CategoryInfo;->getBgcolor()Ljava/lang/String;

    move-result-object v6

    const-string v7, "color"

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v7, "checked"

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->isChinese()Z

    move-result v6

    const-string v7, "title"

    if-eqz v6, :cond_46

    .line 232
    invoke-virtual {v5}, Lcom/chipsea/mode/CategoryInfo;->getTitle()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4d

    .line 234
    :cond_46
    invoke-virtual {v5}, Lcom/chipsea/mode/CategoryInfo;->getTitle_en()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    :goto_4d
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Lcom/chipsea/mode/CategoryInfo;->getId()I

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_6a
    return-object v1
.end method

.method public onRoleDateItem(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Lcom/chipsea/mode/RoleInfo;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 795
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_e

    .line 796
    invoke-virtual {p0, p1, p2}, Lcom/chipsea/code/engine/DataEngine;->forFatDate(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    .line 798
    :cond_e
    invoke-direct {p0, p1}, Lcom/chipsea/code/engine/DataEngine;->forWeightDate(Lcom/chipsea/mode/RoleDataInfo;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public parseDeleteRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 6

    .line 1576
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1577
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    const-string v3, "yyyy-MM-dd"

    invoke-static {v1, v2, v3}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1579
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result p1

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleData(ILjava/util/ArrayList;)V

    return-void
.end method

.method public parseDeleteRoleData(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 1588
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 1589
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    const-string v4, "yyyy-MM-dd"

    invoke-static {v2, v3, v4}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1590
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    .line 1592
    :goto_1c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_3c

    .line 1593
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/RoleDataInfo;

    .line 1594
    invoke-virtual {v5}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v5

    .line 1593
    invoke-static {v5, v3, v4}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1595
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_39

    .line 1596
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 1599
    :cond_3c
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result p1

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleData(ILjava/util/ArrayList;)V

    return-void
.end method

.method public parseLocalRoleData(ILjava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1634
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1637
    :cond_7
    invoke-static {p2}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 1638
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 1639
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1640
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x0

    .line 1641
    :goto_1e
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_49

    .line 1642
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0, p1, v4}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleDataDay(ILjava/lang/String;)V

    .line 1643
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/chipsea/code/util/TimeUtil;->isSameWeek(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_40

    .line 1644
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1646
    :cond_40
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    .line 1648
    :cond_49
    :goto_49
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v1, p2, :cond_5b

    .line 1649
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleDataWeek(ILjava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_49

    :cond_5b
    return-void
.end method

.method public parseLocalRoleDataDay(ILjava/lang/String;)V
    .registers 5

    .line 1690
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {v0, p1, p2}, Lcom/chipsea/code/db/RoleDataDBUtil;->findDayRoleDataAllByRoleIdAndTime(ILjava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 1691
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2b

    .line 1692
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v1, v0, p2, p1}, Lcom/chipsea/code/engine/DataEngine;->compute(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 1695
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    invoke-virtual {v1, p2, p1}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->findRoleDataDay(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    if-nez p1, :cond_25

    .line 1696
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->createRoleDataDay(Lcom/chipsea/mode/RoleDataInfo;)J

    goto :goto_30

    .line 1698
    :cond_25
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    invoke-virtual {p1, v0}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->modifyRoleDataDay(Lcom/chipsea/mode/RoleDataInfo;)I

    goto :goto_30

    .line 1702
    :cond_2b
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    invoke-virtual {v0, p2, p1}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->removeRoleDataDayByTimeAndRoleId(Ljava/lang/String;I)I

    :cond_30
    :goto_30
    return-void
.end method

.method public parseLocalRoleDataWeek(ILjava/lang/String;)V
    .registers 8

    .line 1661
    invoke-static {p2}, Lcom/chipsea/code/util/TimeUtil;->getWeekDateRange(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1662
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoledataDayDBUtil:Lcom/chipsea/code/db/RoleDataDayDBUtil;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    const/4 v3, 0x1

    aget-object v4, v0, v3

    .line 1663
    invoke-virtual {v1, p1, v2, v4}, Lcom/chipsea/code/db/RoleDataDayDBUtil;->findRoleDataDayBetweenTime(ILjava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 1664
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3c

    .line 1665
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v2, v1, p2, p1}, Lcom/chipsea/code/engine/DataEngine;->compute(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p2

    .line 1667
    aget-object v1, v0, v3

    invoke-virtual {p2, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    if-eqz p2, :cond_43

    .line 1669
    iget-object v1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataWeekDBUtil:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    aget-object v0, v0, v3

    invoke-virtual {v1, v0, p1}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->findRoleDataWeekByTimeAndRoleId(Ljava/lang/String;I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object p1

    if-nez p1, :cond_36

    .line 1671
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataWeekDBUtil:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    invoke-virtual {p1, p2}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->createRoleDataWeek(Lcom/chipsea/mode/RoleDataInfo;)J

    goto :goto_43

    .line 1673
    :cond_36
    iget-object p1, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataWeekDBUtil:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    invoke-virtual {p1, p2}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->modifyRoleDataWeek(Lcom/chipsea/mode/RoleDataInfo;)I

    goto :goto_43

    .line 1677
    :cond_3c
    iget-object p2, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataWeekDBUtil:Lcom/chipsea/code/db/RoleDataWeekDBUtil;

    aget-object v0, v0, v3

    invoke-virtual {p2, v0, p1}, Lcom/chipsea/code/db/RoleDataWeekDBUtil;->removeRoleDataWeekByTimeAndRoleId(Ljava/lang/String;I)V

    :cond_43
    :goto_43
    return-void
.end method

.method public parseRoleData(Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation

    .line 1608
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 1609
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    const-string v4, "yyyy-MM-dd"

    invoke-static {v2, v3, v4}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1610
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    .line 1612
    :goto_1c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_6f

    .line 1613
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3, v4}, Lcom/chipsea/code/util/TimeUtil;->dateFormatChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1614
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_39

    .line 1615
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1617
    :cond_39
    iget-object v5, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v6}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v6

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v7}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/chipsea/code/db/RoleDataDBUtil;->findRoleDataByRoleIdAndTime(ILjava/lang/String;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v5

    if-nez v5, :cond_61

    .line 1619
    iget-object v5, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v5, v6}, Lcom/chipsea/code/db/RoleDataDBUtil;->createRoleData(Lcom/chipsea/mode/RoleDataInfo;)J

    goto :goto_6c

    .line 1621
    :cond_61
    iget-object v5, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v5, v6}, Lcom/chipsea/code/db/RoleDataDBUtil;->modifyRoleDataByTime(Lcom/chipsea/mode/RoleDataInfo;)I

    :goto_6c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 1624
    :cond_6f
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result p1

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/code/engine/DataEngine;->parseLocalRoleData(ILjava/util/ArrayList;)V

    return-void
.end method

.method public setAccount(Lcom/chipsea/mode/AccountInfo;)V
    .registers 3

    .line 1262
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setAccountInfo(Lcom/chipsea/mode/AccountInfo;)V

    return-void
.end method

.method public setAppLogined()V
    .registers 3

    .line 391
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setAppstate(I)V

    return-void
.end method

.method public setAppOpened()V
    .registers 3

    .line 374
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setAppstate(I)V

    return-void
.end method

.method public setBluetoothState(I)V
    .registers 3

    .line 347
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setBluetoothState(I)V

    return-void
.end method

.method public setJsonCategoryInfo(Lcom/chipsea/mode/json/JsonCategoryInfo;)V
    .registers 3

    .line 184
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setCategoryInfo(Lcom/chipsea/mode/json/JsonCategoryInfo;)V

    return-void
.end method

.method public setLengthUnit(I)V
    .registers 3

    .line 331
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setIntLengthUnit(I)V

    return-void
.end method

.method public setMainRole(Lcom/chipsea/mode/RoleInfo;)V
    .registers 3

    .line 420
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setMainRoleInfo(Lcom/chipsea/mode/RoleInfo;)V

    return-void
.end method

.method public setNetworkState(I)V
    .registers 3

    .line 249
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setNetworkState(I)V

    return-void
.end method

.method public setProductMap(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chipsea/mode/json/JsonProductInfo;",
            ">;)V"
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setProductMap(Ljava/util/Map;)V

    return-void
.end method

.method public setRole(Lcom/chipsea/mode/RoleInfo;)V
    .registers 3

    .line 402
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setRoleInfo(Lcom/chipsea/mode/RoleInfo;)V

    return-void
.end method

.method public setRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 3

    .line 646
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setRoleData(Lcom/chipsea/mode/RoleDataInfo;)V

    return-void
.end method

.method public setWeightUnit(I)V
    .registers 3

    .line 318
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setIntWeightUnit(I)V

    return-void
.end method

.method public storePushInfo(Lcom/chipsea/mode/PushInfo;)V
    .registers 3

    .line 161
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mPushDataDBUtil:Lcom/chipsea/code/db/PushDataDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/PushDataDBUtil;->createPushInfo(Lcom/chipsea/mode/PushInfo;)I

    return-void
.end method

.method public storeRemindWeightTime(Ljava/util/ArrayList;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RemindeWeightTimeInfo;",
            ">;I)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_9

    .line 290
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_3d

    .line 291
    :cond_9
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 292
    new-instance v1, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-direct {v1}, Lcom/chipsea/mode/RemindeWeightTimeInfo;-><init>()V

    .line 293
    invoke-virtual {v1, v0}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setIs_open(I)V

    .line 294
    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setAccount_id(I)V

    const/4 p2, 0x1

    .line 295
    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setId(I)V

    const-string p2, "08:00"

    .line 296
    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setRemind_time(Ljava/lang/String;)V

    .line 297
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x2

    .line 298
    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setId(I)V

    const-string p2, "12:00"

    .line 299
    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setRemind_time(Ljava/lang/String;)V

    .line 300
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x3

    .line 301
    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setId(I)V

    const-string p2, "18:00"

    .line 302
    invoke-virtual {v1, p2}, Lcom/chipsea/mode/RemindeWeightTimeInfo;->setRemind_time(Ljava/lang/String;)V

    .line 303
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 305
    :cond_3d
    :goto_3d
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v0, p2, :cond_51

    .line 306
    iget-object p2, p0, Lcom/chipsea/code/engine/DataEngine;->mRemindWeightDBUtil:Lcom/chipsea/code/db/RemindWeightDBUtil;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RemindeWeightTimeInfo;

    invoke-virtual {p2, v1}, Lcom/chipsea/code/db/RemindWeightDBUtil;->createWeightRemind(Lcom/chipsea/mode/RemindeWeightTimeInfo;)I

    add-int/lit8 v0, v0, 0x1

    goto :goto_3d

    :cond_51
    return-void
.end method

.method public storeRole(Lcom/chipsea/mode/RoleInfo;)V
    .registers 3

    .line 468
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDBUtil;->createRole(Lcom/chipsea/mode/RoleInfo;)I

    return-void
.end method

.method public storeRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 3

    .line 784
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDataDBUtil:Lcom/chipsea/code/db/RoleDataDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDataDBUtil;->createRoleData(Lcom/chipsea/mode/RoleDataInfo;)J

    return-void
.end method

.method public storeSyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)V
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mSyncDataDBUtil:Lcom/chipsea/code/db/SyncDataDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/SyncDataDBUtil;->createSyncDataInfo(Lcom/chipsea/mode/SyncDataInfo;)I

    return-void
.end method

.method public updateRole(Lcom/chipsea/mode/RoleInfo;)V
    .registers 3

    .line 477
    iget-object v0, p0, Lcom/chipsea/code/engine/DataEngine;->mRoleDBUtil:Lcom/chipsea/code/db/RoleDBUtil;

    invoke-virtual {v0, p1}, Lcom/chipsea/code/db/RoleDBUtil;->modifyRole(Lcom/chipsea/mode/RoleInfo;)I

    return-void
.end method

.method public updateRoles(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_9e

    .line 486
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_9e

    .line 489
    :cond_a
    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->findRoleALL()Ljava/util/ArrayList;

    move-result-object v0

    .line 490
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 491
    :goto_15
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_62

    .line 493
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chipsea/mode/RoleInfo;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 494
    :goto_23
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_5a

    .line 495
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v7}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v7

    invoke-virtual {p0}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v8

    invoke-virtual {v8}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v8

    if-ne v7, v8, :cond_46

    .line 496
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p0, v7}, Lcom/chipsea/code/engine/DataEngine;->setMainRole(Lcom/chipsea/mode/RoleInfo;)V

    .line 498
    :cond_46
    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v7

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v8}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v8

    if-ne v7, v8, :cond_57

    const/4 v6, 0x1

    :cond_57
    add-int/lit8 v5, v5, 0x1

    goto :goto_23

    :cond_5a
    if-nez v6, :cond_5f

    .line 503
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5f
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 507
    :cond_62
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_7c

    .line 508
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    .line 509
    invoke-virtual {p0, v1}, Lcom/chipsea/code/engine/DataEngine;->clearRoleAndRoleData(Lcom/chipsea/mode/RoleInfo;)V

    goto :goto_6c

    .line 513
    :cond_7c
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_80
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleInfo;

    .line 514
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/chipsea/code/engine/DataEngine;->findRole(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object v1

    if-nez v1, :cond_9a

    .line 515
    invoke-virtual {p0, v0}, Lcom/chipsea/code/engine/DataEngine;->storeRole(Lcom/chipsea/mode/RoleInfo;)V

    goto :goto_80

    .line 517
    :cond_9a
    invoke-virtual {p0, v0}, Lcom/chipsea/code/engine/DataEngine;->updateRole(Lcom/chipsea/mode/RoleInfo;)V

    goto :goto_80

    :cond_9e
    :goto_9e
    return-void
.end method
