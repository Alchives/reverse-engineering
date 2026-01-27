.class public Lcom/chipsea/mode/CategoryInfo;
.super Ljava/lang/Object;
.source "CategoryInfo.java"


# instance fields
.field private bgcolor:Ljava/lang/String;

.field private id:I

.field private title:Ljava/lang/String;

.field private title_en:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBgcolor()Ljava/lang/String;
    .registers 2

    .line 11
    iget-object v0, p0, Lcom/chipsea/mode/CategoryInfo;->bgcolor:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .registers 2

    .line 35
    iget v0, p0, Lcom/chipsea/mode/CategoryInfo;->id:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 27
    iget-object v0, p0, Lcom/chipsea/mode/CategoryInfo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle_en()Ljava/lang/String;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/chipsea/mode/CategoryInfo;->title_en:Ljava/lang/String;

    return-object v0
.end method

.method public setBgcolor(Ljava/lang/String;)V
    .registers 2

    .line 15
    iput-object p1, p0, Lcom/chipsea/mode/CategoryInfo;->bgcolor:Ljava/lang/String;

    return-void
.end method

.method public setId(I)V
    .registers 2

    .line 39
    iput p1, p0, Lcom/chipsea/mode/CategoryInfo;->id:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcom/chipsea/mode/CategoryInfo;->title:Ljava/lang/String;

    return-void
.end method

.method public setTitle_en(Ljava/lang/String;)V
    .registers 2

    .line 23
    iput-object p1, p0, Lcom/chipsea/mode/CategoryInfo;->title_en:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JsonCategoryInfo{bgcolor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/CategoryInfo;->bgcolor:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", title_en=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/mode/CategoryInfo;->title_en:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", title=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/mode/CategoryInfo;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chipsea/mode/CategoryInfo;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
