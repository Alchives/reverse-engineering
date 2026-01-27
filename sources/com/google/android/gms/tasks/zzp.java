package com.google.android.gms.tasks;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.List;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzp implements Continuation<Void, List<TResult>> {
    private /* synthetic */ Collection zzkus;

    /* access modifiers changed from: package-private */
    public zzp(Collection collection) {
        this.zzkus = collection;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.tasks.Task] */
    @Override // com.google.android.gms.tasks.Continuation
    public final /* synthetic */ Object then(Task<Void> task) throws Exception {
        if (this.zzkus.size() == 0) {
            return Collections.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        for (Task task2 : this.zzkus) {
            arrayList.add(task2.getResult());
        }
        return arrayList;
    }
}
