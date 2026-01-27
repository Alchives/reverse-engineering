.class public Lcom/leaone/btcontrol/en/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Lcom/chipsea/btcontrol/DilogClickListener;


# static fields
.field private static final ACCESS_COARSE_LOCATION_REQUEST_CODE:I = 0x7


# instance fields
.field private _context:Landroid/content/Context;

.field private privacyPermissionDilog:Lcom/chipsea/btcontrol/PrivacyPermissionDilog;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private initPermistion()V
    .registers 3

    .line 45
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1d

    .line 47
    invoke-static {}, Lcom/leaone/btcontrol/en/PermissionUtils;->getPermistion()[Ljava/lang/String;

    move-result-object v0

    .line 46
    invoke-static {p0, v0}, Lcom/leaone/btcontrol/en/PermissionUtils;->hasSelfPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 49
    invoke-static {}, Lcom/leaone/btcontrol/en/PermissionUtils;->getPermistion()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x7

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_20

    .line 52
    :cond_19
    invoke-direct {p0}, Lcom/leaone/btcontrol/en/MainActivity;->startApp()V

    goto :goto_20

    .line 55
    :cond_1d
    invoke-direct {p0}, Lcom/leaone/btcontrol/en/MainActivity;->startApp()V

    :goto_20
    return-void
.end method

.method private startApp()V
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/leaone/btcontrol/en/MainActivity;->_context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/btcontrol/AppEntry;->welcome(Landroid/content/Context;)V

    .line 75
    invoke-virtual {p0}, Lcom/leaone/btcontrol/en/MainActivity;->finish()V

    return-void
.end method


# virtual methods
.method public canle()V
    .registers 1

    .line 80
    invoke-virtual {p0}, Lcom/leaone/btcontrol/en/MainActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 27
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 28
    iput-object p0, p0, Lcom/leaone/btcontrol/en/MainActivity;->_context:Landroid/content/Context;

    .line 31
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/PrefsUtil;->getPrivacyAgreementStatus()Z

    move-result p1

    if-nez p1, :cond_22

    .line 33
    iget-object p1, p0, Lcom/leaone/btcontrol/en/MainActivity;->privacyPermissionDilog:Lcom/chipsea/btcontrol/PrivacyPermissionDilog;

    if-nez p1, :cond_1c

    .line 34
    new-instance p1, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;

    iget-object v0, p0, Lcom/leaone/btcontrol/en/MainActivity;->_context:Landroid/content/Context;

    invoke-direct {p1, v0, p0}, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;-><init>(Landroid/content/Context;Lcom/chipsea/btcontrol/DilogClickListener;)V

    iput-object p1, p0, Lcom/leaone/btcontrol/en/MainActivity;->privacyPermissionDilog:Lcom/chipsea/btcontrol/PrivacyPermissionDilog;

    .line 36
    :cond_1c
    iget-object p1, p0, Lcom/leaone/btcontrol/en/MainActivity;->privacyPermissionDilog:Lcom/chipsea/btcontrol/PrivacyPermissionDilog;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/PrivacyPermissionDilog;->show()V

    goto :goto_25

    .line 38
    :cond_22
    invoke-direct {p0}, Lcom/leaone/btcontrol/en/MainActivity;->initPermistion()V

    :goto_25
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    const/4 p2, 0x7

    if-eq p1, p2, :cond_4

    goto :goto_11

    .line 62
    :cond_4
    invoke-static {p3}, Lcom/leaone/btcontrol/en/PermissionUtils;->verifyPermissions([I)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 64
    invoke-direct {p0}, Lcom/leaone/btcontrol/en/MainActivity;->startApp()V

    goto :goto_11

    .line 66
    :cond_e
    invoke-virtual {p0}, Lcom/leaone/btcontrol/en/MainActivity;->finish()V

    :goto_11
    return-void
.end method

.method public sure()V
    .registers 3

    .line 85
    iget-object v0, p0, Lcom/leaone/btcontrol/en/MainActivity;->_context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->setPrivacyAgreementStatus(Z)V

    .line 86
    invoke-direct {p0}, Lcom/leaone/btcontrol/en/MainActivity;->initPermistion()V

    return-void
.end method
