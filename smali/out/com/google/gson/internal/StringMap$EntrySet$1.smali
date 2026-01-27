.class Lcom/google/gson/internal/StringMap$EntrySet$1;
.super Lcom/google/gson/internal/StringMap$LinkedHashIterator;
.source "StringMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/gson/internal/StringMap$EntrySet;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/internal/StringMap<",
        "TV;>.",
        "LinkedHashIterator<",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "TV;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/gson/internal/StringMap$EntrySet;


# direct methods
.method constructor <init>(Lcom/google/gson/internal/StringMap$EntrySet;)V
    .registers 3

    .line 452
    iput-object p1, p0, Lcom/google/gson/internal/StringMap$EntrySet$1;->this$1:Lcom/google/gson/internal/StringMap$EntrySet;

    iget-object p1, p1, Lcom/google/gson/internal/StringMap$EntrySet;->this$0:Lcom/google/gson/internal/StringMap;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/gson/internal/StringMap$LinkedHashIterator;-><init>(Lcom/google/gson/internal/StringMap;Lcom/google/gson/internal/StringMap$1;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 452
    invoke-virtual {p0}, Lcom/google/gson/internal/StringMap$EntrySet$1;->next()Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public final next()Ljava/util/Map$Entry;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "TV;>;"
        }
    .end annotation

    .line 454
    invoke-virtual {p0}, Lcom/google/gson/internal/StringMap$EntrySet$1;->nextEntry()Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-result-object v0

    return-object v0
.end method
