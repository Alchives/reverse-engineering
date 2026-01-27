.class public Lcom/chipsea/code/business/NewGoogleFit;
.super Ljava/lang/Object;
.source "NewGoogleFit.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "NewGoogleFit"


# instance fields
.field public final GOOGLE_FIT_PERMISSIONS_REQUEST_CODE:I

.field private context:Landroidx/fragment/app/FragmentActivity;

.field private fitnessOptions:Lcom/google/android/gms/fitness/FitnessOptions;

.field private mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .registers 4

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    iput v0, p0, Lcom/chipsea/code/business/NewGoogleFit;->GOOGLE_FIT_PERMISSIONS_REQUEST_CODE:I

    .line 37
    iput-object p1, p0, Lcom/chipsea/code/business/NewGoogleFit;->context:Landroidx/fragment/app/FragmentActivity;

    .line 38
    invoke-static {p1}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/business/NewGoogleFit;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    .line 39
    invoke-static {}, Lcom/google/android/gms/fitness/FitnessOptions;->builder()Lcom/google/android/gms/fitness/FitnessOptions$Builder;

    move-result-object p1

    sget-object v0, Lcom/google/android/gms/fitness/data/DataType;->TYPE_WEIGHT:Lcom/google/android/gms/fitness/data/DataType;

    const/4 v1, 0x1

    .line 41
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/fitness/FitnessOptions$Builder;->addDataType(Lcom/google/android/gms/fitness/data/DataType;I)Lcom/google/android/gms/fitness/FitnessOptions$Builder;

    move-result-object p1

    .line 42
    invoke-virtual {p1}, Lcom/google/android/gms/fitness/FitnessOptions$Builder;->build()Lcom/google/android/gms/fitness/FitnessOptions;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/business/NewGoogleFit;->fitnessOptions:Lcom/google/android/gms/fitness/FitnessOptions;

    return-void
.end method

.method private insertBodyData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 10

    .line 121
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 122
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 123
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 124
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    const/16 v1, 0xb

    const/4 v2, -0x1

    .line 125
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    .line 126
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    .line 127
    new-instance v0, Lcom/google/android/gms/fitness/data/DataSource$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/fitness/data/DataSource$Builder;-><init>()V

    iget-object v1, p0, Lcom/chipsea/code/business/NewGoogleFit;->context:Landroidx/fragment/app/FragmentActivity;

    .line 129
    invoke-virtual {v0, v1}, Lcom/google/android/gms/fitness/data/DataSource$Builder;->setAppPackageName(Landroid/content/Context;)Lcom/google/android/gms/fitness/data/DataSource$Builder;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/fitness/data/DataType;->TYPE_WEIGHT:Lcom/google/android/gms/fitness/data/DataType;

    .line 130
    invoke-virtual {v0, v1}, Lcom/google/android/gms/fitness/data/DataSource$Builder;->setDataType(Lcom/google/android/gms/fitness/data/DataType;)Lcom/google/android/gms/fitness/data/DataSource$Builder;

    move-result-object v0

    const-string v1, "NewGoogleFit - weight"

    .line 131
    invoke-virtual {v0, v1}, Lcom/google/android/gms/fitness/data/DataSource$Builder;->setStreamName(Ljava/lang/String;)Lcom/google/android/gms/fitness/data/DataSource$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 132
    invoke-virtual {v0, v1}, Lcom/google/android/gms/fitness/data/DataSource$Builder;->setType(I)Lcom/google/android/gms/fitness/data/DataSource$Builder;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Lcom/google/android/gms/fitness/data/DataSource$Builder;->build()Lcom/google/android/gms/fitness/data/DataSource;

    move-result-object v0

    .line 136
    invoke-static {v0}, Lcom/google/android/gms/fitness/data/DataSet;->create(Lcom/google/android/gms/fitness/data/DataSource;)Lcom/google/android/gms/fitness/data/DataSet;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Lcom/google/android/gms/fitness/data/DataSet;->createDataPoint()Lcom/google/android/gms/fitness/data/DataPoint;

    move-result-object v2

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual/range {v2 .. v7}, Lcom/google/android/gms/fitness/data/DataPoint;->setTimeInterval(JJLjava/util/concurrent/TimeUnit;)Lcom/google/android/gms/fitness/data/DataPoint;

    move-result-object v1

    .line 142
    sget-object v2, Lcom/google/android/gms/fitness/data/Field;->FIELD_WEIGHT:Lcom/google/android/gms/fitness/data/Field;

    invoke-virtual {v1, v2}, Lcom/google/android/gms/fitness/data/DataPoint;->getValue(Lcom/google/android/gms/fitness/data/Field;)Lcom/google/android/gms/fitness/data/Value;

    move-result-object v2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result p1

    invoke-virtual {v2, p1}, Lcom/google/android/gms/fitness/data/Value;->setFloat(F)V

    .line 143
    invoke-virtual {v0, v1}, Lcom/google/android/gms/fitness/data/DataSet;->add(Lcom/google/android/gms/fitness/data/DataPoint;)V

    .line 144
    iget-object p1, p0, Lcom/chipsea/code/business/NewGoogleFit;->context:Landroidx/fragment/app/FragmentActivity;

    invoke-static {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/google/android/gms/fitness/Fitness;->getHistoryClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/fitness/HistoryClient;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/google/android/gms/fitness/HistoryClient;->insertData(Lcom/google/android/gms/fitness/data/DataSet;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "+++\u4e0a\u4f20\u6210\u529f\uff01+++"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "NewGoogleFit"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public buildFitnessBody(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 3

    .line 98
    invoke-virtual {p0}, Lcom/chipsea/code/business/NewGoogleFit;->isGooglePlayOK()Z

    move-result v0

    if-nez v0, :cond_a

    .line 100
    invoke-virtual {p0}, Lcom/chipsea/code/business/NewGoogleFit;->connect()V

    goto :goto_d

    .line 103
    :cond_a
    invoke-direct {p0, p1}, Lcom/chipsea/code/business/NewGoogleFit;->insertBodyData(Lcom/chipsea/mode/RoleDataInfo;)V

    :goto_d
    return-void
.end method

.method public connect()V
    .registers 5

    .line 108
    iget-object v0, p0, Lcom/chipsea/code/business/NewGoogleFit;->context:Landroidx/fragment/app/FragmentActivity;

    iget v1, p0, Lcom/chipsea/code/business/NewGoogleFit;->GOOGLE_FIT_PERMISSIONS_REQUEST_CODE:I

    .line 111
    invoke-static {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/code/business/NewGoogleFit;->fitnessOptions:Lcom/google/android/gms/fitness/FitnessOptions;

    .line 108
    invoke-static {v0, v1, v2, v3}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->requestPermissions(Landroid/app/Activity;ILcom/google/android/gms/auth/api/signin/GoogleSignInAccount;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptionsExtension;)V

    return-void
.end method

.method public disConnect()V
    .registers 3

    .line 118
    iget-object v0, p0, Lcom/chipsea/code/business/NewGoogleFit;->context:Landroidx/fragment/app/FragmentActivity;

    invoke-static {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/google/android/gms/fitness/Fitness;->getConfigClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/fitness/ConfigClient;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/fitness/ConfigClient;->disableFit()Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public isGoogleFitEnable()Z
    .registers 4

    .line 83
    iget-object v0, p0, Lcom/chipsea/code/business/NewGoogleFit;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    const-string v1, "cur_google_fit"

    const-string v2, "false"

    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isGoogleFitInstall()Z
    .registers 6

    .line 62
    iget-object v0, p0, Lcom/chipsea/code/business/NewGoogleFit;->context:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    .line 63
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_29

    const/4 v2, 0x0

    .line 65
    :goto_e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_29

    .line 66
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/PackageInfo;

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const-string v4, "com.google.android.apps.fitness"

    .line 67
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    const/4 v0, 0x1

    return v0

    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_29
    return v1
.end method

.method public isGooglePlayOK()Z
    .registers 3

    .line 52
    iget-object v0, p0, Lcom/chipsea/code/business/NewGoogleFit;->context:Landroidx/fragment/app/FragmentActivity;

    invoke-static {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/code/business/NewGoogleFit;->fitnessOptions:Lcom/google/android/gms/fitness/FitnessOptions;

    invoke-static {v0, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->hasPermissions(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptionsExtension;)Z

    move-result v0

    return v0
.end method

.method public setGoogleFitEnable(Z)V
    .registers 4

    .line 91
    iget-object v0, p0, Lcom/chipsea/code/business/NewGoogleFit;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "cur_google_fit"

    invoke-virtual {v0, v1, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
