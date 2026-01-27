.class public Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;
.super Ljava/lang/Object;
.source "SharedPreferencesUnit.java"


# static fields
.field private static sharedPreferencesUnit:Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;


# instance fields
.field private editor:Landroid/content/SharedPreferences$Editor;

.field private sharedPreferences:Landroid/content/SharedPreferences;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "info"

    const/4 v1, 0x0

    .line 19
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->sharedPreferences:Landroid/content/SharedPreferences;

    .line 20
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->editor:Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;
    .registers 2

    .line 24
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->sharedPreferencesUnit:Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;

    if-nez v0, :cond_b

    .line 25
    new-instance v0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->sharedPreferencesUnit:Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;

    .line 27
    :cond_b
    sget-object p0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->sharedPreferencesUnit:Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;

    return-object p0
.end method


# virtual methods
.method public clear()V
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 42
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public get(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 37
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 32
    iget-object v0, p0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 33
    iget-object p1, p0, Lcom/chipsea/btcontrol/newversion/utils/SharedPreferencesUnit;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
