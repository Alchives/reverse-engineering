.class public interface abstract Lcom/chipsea/code/business/Api;
.super Ljava/lang/Object;
.source "Api.java"


# static fields
.field public static final ACTION_BROADCAST_LIST:Ljava/lang/String; = "/broadcastlist/"

.field public static final ACTION_CONFIG_REMINDER:Ljava/lang/String; = "/config/reminder"

.field public static final ACTION_DBCATEGORIES:Ljava/lang/String; = "/public/bdcategories"

.field public static final ACTION_FEEDBACK:Ljava/lang/String; = "/feedback"

.field public static final ACTION_LATEESTAPP:Ljava/lang/String; = "/latestapp/"

.field public static final ACTION_LOGIN:Ljava/lang/String; = "/account/login"

.field public static final ACTION_PRODUCT:Ljava/lang/String; = "/product/"

.field public static final ACTION_PWD_RESET:Ljava/lang/String; = "/pwdreset"

.field public static final ACTION_PWD_UPDATE:Ljava/lang/String; = "/account/pwd/update"

.field public static final ACTION_REGIST:Ljava/lang/String; = "/account/regist"

.field public static final ACTION_ROLE:Ljava/lang/String; = "/role"

.field public static final ACTION_ROLEDATA:Ljava/lang/String; = "/mdata"

.field public static final ACTION_ROLES:Ljava/lang/String; = "/roles"

.field public static final ACTION_ROLE_DATA_STATS:Ljava/lang/String; = "/mdata/stats"

.field public static final ACTION_THIRD:Ljava/lang/String; = "/third/"

.field public static final ACTION_UNIT:Ljava/lang/String; = "/config/unit"

.field public static final ACTION_VERICODE:Ljava/lang/String; = "/vericode"

.field public static final ACTION_WEIGHT_DISTRIBUTION:Ljava/lang/String; = "/bigdata/byheight"

.field public static final ERROR:I = 0x194

.field public static final METHOD_DELETE:Ljava/lang/String; = "DELETE"

.field public static final METHOD_GET:Ljava/lang/String; = "GET"

.field public static final METHOD_POST:Ljava/lang/String; = "POST"

.field public static final METHOD_PUT:Ljava/lang/String; = "PUT"


# virtual methods
.method public abstract accountBound(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract accountUnbound(Ljava/lang/String;)V
.end method

.method public abstract createRole(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract deleteRole(I)V
.end method

.method public abstract deleteRoleData([J)V
.end method

.method public abstract downloadRoleData(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract feedback(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract getBdcategories()V
.end method

.method public abstract getBroadcastlist(JLjava/util/ArrayList;ILjava/lang/String;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation
.end method

.method public abstract getHeightDistribution(J)V
.end method

.method public abstract getProductInfo(ILjava/lang/String;)V
.end method

.method public abstract getProfile(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract getRoleData(IIJJ)V
.end method

.method public abstract getRoles()V
.end method

.method public abstract getVericode(Ljava/lang/String;I)V
.end method

.method public abstract login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract passwordChange(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract passwordReset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract regist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract softUpdateCheck(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract syncRoleData(JJJJ)V
.end method

.method public abstract updateIcon(ILjava/lang/String;)V
.end method

.method public abstract updateRemind(Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RemindeWeightTimeInfo;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract updateRole(Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract updateRoleData(Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract updateUnit(II)V
.end method
