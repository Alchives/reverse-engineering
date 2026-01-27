.class public Lcom/chipsea/btcontrol/newversion/utils/Account;
.super Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;
.source "Account.java"


# static fields
.field public static final KEY_ACCOUNT_LOAD_DATA_FINISHED:Ljava/lang/String; = "KEY_ACCOUNT_LOAD_DATA_FINISHED"

.field private static instance:Lcom/chipsea/btcontrol/newversion/utils/Account;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;-><init>(Landroid/content/Context;)V

    .line 48
    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/Account;->context:Landroid/content/Context;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/btcontrol/newversion/utils/Account;
    .registers 3

    .line 22
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/Account;->instance:Lcom/chipsea/btcontrol/newversion/utils/Account;

    if-nez v0, :cond_1b

    .line 23
    const-class v0, Lcom/chipsea/btcontrol/newversion/utils/Account;

    monitor-enter v0

    .line 24
    :try_start_7
    sget-object v1, Lcom/chipsea/btcontrol/newversion/utils/Account;->instance:Lcom/chipsea/btcontrol/newversion/utils/Account;

    if-nez v1, :cond_16

    .line 25
    new-instance v1, Lcom/chipsea/btcontrol/newversion/utils/Account;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/utils/Account;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/chipsea/btcontrol/newversion/utils/Account;->instance:Lcom/chipsea/btcontrol/newversion/utils/Account;

    .line 27
    :cond_16
    monitor-exit v0

    goto :goto_1b

    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw p0

    .line 29
    :cond_1b
    :goto_1b
    sget-object p0, Lcom/chipsea/btcontrol/newversion/utils/Account;->instance:Lcom/chipsea/btcontrol/newversion/utils/Account;

    return-object p0
.end method


# virtual methods
.method public clearLoadFinishedAccounts()V
    .registers 3

    const-string v0, "KEY_ACCOUNT_LOAD_DATA_FINISHED"

    const-string v1, ""

    .line 74
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/Account;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getLoadFinishedAccounts()Ljava/lang/String;
    .registers 3

    const-string v0, "KEY_ACCOUNT_LOAD_DATA_FINISHED"

    const-string v1, ""

    .line 78
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/Account;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isCurrentAccountDataLoaded()Z
    .registers 7

    .line 55
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/Account;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getAccount()Lcom/chipsea/mode/AccountInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v0

    .line 58
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/newversion/utils/Account;->getLoadFinishedAccounts()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_13
    const-string v3, ","

    .line 60
    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 61
    array-length v3, v1

    const/4 v4, 0x0

    :goto_1b
    if-ge v4, v3, :cond_2f

    aget-object v5, v1, v4

    .line 62
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_23
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_23} :catch_2b

    if-ne v0, v5, :cond_28

    const/4 v0, 0x1

    const/4 v2, 0x1

    goto :goto_2f

    :cond_28
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :catch_2b
    move-exception v0

    .line 69
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    :cond_2f
    :goto_2f
    return v2
.end method

.method public setLoadFinishedAccounts(Ljava/lang/String;)V
    .registers 5

    const-string v0, "KEY_ACCOUNT_LOAD_DATA_FINISHED"

    const-string v1, ""

    .line 34
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/Account;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 35
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 36
    invoke-virtual {p0, v0, p1}, Lcom/chipsea/btcontrol/newversion/utils/Account;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_30

    .line 38
    :cond_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/btcontrol/newversion/utils/Account;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    :goto_30
    return-void
.end method
