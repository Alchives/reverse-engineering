.class public Lcom/chipsea/btcontrol/application/CSApplication;
.super Lcom/chipsea/code/MyAplication;
.source "CSApplication.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Lcom/chipsea/code/MyAplication;-><init>()V

    return-void
.end method

.method private initDebug()V
    .registers 1

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 2

    .line 24
    invoke-super {p0, p1}, Lcom/chipsea/code/MyAplication;->attachBaseContext(Landroid/content/Context;)V

    .line 25
    invoke-static {p0}, Landroidx/multidex/MultiDex;->install(Landroid/content/Context;)V

    return-void
.end method

.method public onCreate()V
    .registers 1

    .line 17
    invoke-super {p0}, Lcom/chipsea/code/MyAplication;->onCreate()V

    .line 19
    invoke-direct {p0}, Lcom/chipsea/btcontrol/application/CSApplication;->initDebug()V

    return-void
.end method
