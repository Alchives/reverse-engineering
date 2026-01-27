.class public Lcom/chipsea/code/MyAplication;
.super Landroid/app/Application;
.source "MyAplication.java"


# static fields
.field private static context:Landroid/content/Context;

.field public static final dangerousPermissions:[Ljava/lang/String;

.field public static final dangerousPermissions31:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    const-string v1, "android.permission.BLUETOOTH"

    const-string v2, "android.permission.BLUETOOTH_ADMIN"

    const-string v3, "android.permission.BLUETOOTH_SCAN"

    const-string v4, "android.permission.BLUETOOTH_CONNECT"

    .line 13
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/chipsea/code/MyAplication;->dangerousPermissions31:[Ljava/lang/String;

    .line 20
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chipsea/code/MyAplication;->dangerousPermissions:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static getContext()Landroid/content/Context;
    .registers 1

    .line 31
    sget-object v0, Lcom/chipsea/code/MyAplication;->context:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method public onCreate()V
    .registers 2

    .line 26
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 27
    invoke-virtual {p0}, Lcom/chipsea/code/MyAplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/chipsea/code/MyAplication;->context:Landroid/content/Context;

    return-void
.end method
