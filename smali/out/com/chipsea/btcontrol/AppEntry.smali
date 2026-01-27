.class public Lcom/chipsea/btcontrol/AppEntry;
.super Ljava/lang/Object;
.source "AppEntry.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static welcome(Landroid/content/Context;)V
    .registers 3

    .line 13
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/chipsea/btcontrol/activity/InitActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 14
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
