.class public Lcom/chipsea/code/business/ActivityBusiness;
.super Ljava/lang/Object;
.source "ActivityBusiness.java"


# static fields
.field private static activityStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static instance:Lcom/chipsea/code/business/ActivityBusiness;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/chipsea/code/business/ActivityBusiness;
    .registers 1

    .line 26
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->instance:Lcom/chipsea/code/business/ActivityBusiness;

    if-nez v0, :cond_b

    .line 27
    new-instance v0, Lcom/chipsea/code/business/ActivityBusiness;

    invoke-direct {v0}, Lcom/chipsea/code/business/ActivityBusiness;-><init>()V

    sput-object v0, Lcom/chipsea/code/business/ActivityBusiness;->instance:Lcom/chipsea/code/business/ActivityBusiness;

    .line 29
    :cond_b
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->instance:Lcom/chipsea/code/business/ActivityBusiness;

    return-object v0
.end method


# virtual methods
.method public AppExit(Landroid/content/Context;)V
    .registers 3

    .line 100
    :try_start_0
    invoke-virtual {p0}, Lcom/chipsea/code/business/ActivityBusiness;->finishAllActivity()V

    const-string v0, "activity"

    .line 102
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 103
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 104
    invoke-static {p1}, Ljava/lang/System;->exit(I)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_16

    :catch_16
    return-void
.end method

.method public addActivity(Landroid/app/Activity;)V
    .registers 3

    .line 36
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    if-nez v0, :cond_b

    .line 37
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    sput-object v0, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    .line 39
    :cond_b
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public currentActivity()Landroid/app/Activity;
    .registers 2

    .line 46
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0
.end method

.method public finishActivity()V
    .registers 2

    .line 54
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 55
    invoke-virtual {p0, v0}, Lcom/chipsea/code/business/ActivityBusiness;->finishActivity(Landroid/app/Activity;)V

    return-void
.end method

.method public finishActivity(Landroid/app/Activity;)V
    .registers 3

    if-eqz p1, :cond_a

    .line 63
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->remove(Ljava/lang/Object;)Z

    .line 64
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_a
    return-void
.end method

.method public finishActivity(Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 73
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 74
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 75
    invoke-virtual {p0, v1}, Lcom/chipsea/code/business/ActivityBusiness;->finishActivity(Landroid/app/Activity;)V

    goto :goto_6

    :cond_20
    return-void
.end method

.method public finishAllActivity()V
    .registers 4

    .line 84
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 86
    :goto_6
    sget-object v1, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result v1

    if-ge v0, v1, :cond_48

    .line 87
    sget-object v1, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v1, v0}, Ljava/util/Stack;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_45

    .line 88
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "finish activity:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v2, v0}, Ljava/util/Stack;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TEST==="

    invoke-static {v2, v1}, Lcom/chipsea/btlib/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    sget-object v1, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v1, v0}, Ljava/util/Stack;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    :cond_45
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 92
    :cond_48
    sget-object v0, Lcom/chipsea/code/business/ActivityBusiness;->activityStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->clear()V

    return-void
.end method
