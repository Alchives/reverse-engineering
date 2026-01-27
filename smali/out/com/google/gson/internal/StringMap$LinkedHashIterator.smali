.class abstract Lcom/google/gson/internal/StringMap$LinkedHashIterator;
.super Ljava/lang/Object;
.source "StringMap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/gson/internal/StringMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "LinkedHashIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field lastReturned:Lcom/google/gson/internal/StringMap$LinkedEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/gson/internal/StringMap$LinkedEntry<",
            "TV;>;"
        }
    .end annotation
.end field

.field next:Lcom/google/gson/internal/StringMap$LinkedEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/gson/internal/StringMap$LinkedEntry<",
            "TV;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/google/gson/internal/StringMap;


# direct methods
.method private constructor <init>(Lcom/google/gson/internal/StringMap;)V
    .registers 2

    .line 374
    iput-object p1, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->this$0:Lcom/google/gson/internal/StringMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 375
    invoke-static {p1}, Lcom/google/gson/internal/StringMap;->access$300(Lcom/google/gson/internal/StringMap;)Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-result-object p1

    iget-object p1, p1, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object p1, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    const/4 p1, 0x0

    .line 376
    iput-object p1, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->lastReturned:Lcom/google/gson/internal/StringMap$LinkedEntry;

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/gson/internal/StringMap;Lcom/google/gson/internal/StringMap$1;)V
    .registers 3

    .line 374
    invoke-direct {p0, p1}, Lcom/google/gson/internal/StringMap$LinkedHashIterator;-><init>(Lcom/google/gson/internal/StringMap;)V

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .registers 3

    .line 379
    iget-object v0, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iget-object v1, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->this$0:Lcom/google/gson/internal/StringMap;

    invoke-static {v1}, Lcom/google/gson/internal/StringMap;->access$300(Lcom/google/gson/internal/StringMap;)Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-result-object v1

    if-eq v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method final nextEntry()Lcom/google/gson/internal/StringMap$LinkedEntry;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/gson/internal/StringMap$LinkedEntry<",
            "TV;>;"
        }
    .end annotation

    .line 383
    iget-object v0, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 384
    iget-object v1, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->this$0:Lcom/google/gson/internal/StringMap;

    invoke-static {v1}, Lcom/google/gson/internal/StringMap;->access$300(Lcom/google/gson/internal/StringMap;)Lcom/google/gson/internal/StringMap$LinkedEntry;

    move-result-object v1

    if-eq v0, v1, :cond_11

    .line 387
    iget-object v1, v0, Lcom/google/gson/internal/StringMap$LinkedEntry;->nxt:Lcom/google/gson/internal/StringMap$LinkedEntry;

    iput-object v1, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->next:Lcom/google/gson/internal/StringMap$LinkedEntry;

    .line 388
    iput-object v0, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->lastReturned:Lcom/google/gson/internal/StringMap$LinkedEntry;

    return-object v0

    .line 385
    :cond_11
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 3

    .line 392
    iget-object v0, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->lastReturned:Lcom/google/gson/internal/StringMap$LinkedEntry;

    if-eqz v0, :cond_f

    .line 395
    iget-object v1, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->this$0:Lcom/google/gson/internal/StringMap;

    iget-object v0, v0, Lcom/google/gson/internal/StringMap$LinkedEntry;->key:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/google/gson/internal/StringMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 396
    iput-object v0, p0, Lcom/google/gson/internal/StringMap$LinkedHashIterator;->lastReturned:Lcom/google/gson/internal/StringMap$LinkedEntry;

    return-void

    .line 393
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
