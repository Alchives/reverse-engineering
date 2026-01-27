package com.google.android.gms.fitness;

import android.app.Activity;
import android.content.Context;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.common.internal.zzbj;
import com.google.android.gms.fitness.data.Goal;
import com.google.android.gms.fitness.request.GoalsReadRequest;
import com.google.android.gms.internal.zzbvq;
import com.google.android.gms.internal.zzbyv;
import com.google.android.gms.tasks.Task;
import java.util.List;

/* loaded from: classes.dex */
public class GoalsClient extends GoogleApi<FitnessOptions> {
    private static final GoalsApi zzgzf = new zzbyv();

    /* access modifiers changed from: package-private */
    public GoalsClient(Activity activity, FitnessOptions fitnessOptions) {
        super(activity, zzbvq.zzhen, fitnessOptions, GoogleApi.zza.zzfmj);
    }

    /* access modifiers changed from: package-private */
    public GoalsClient(Context context, FitnessOptions fitnessOptions) {
        super(context, zzbvq.zzhen, fitnessOptions, GoogleApi.zza.zzfmj);
    }

    public Task<List<Goal>> readCurrentGoals(GoalsReadRequest goalsReadRequest) {
        return zzbj.zza(zzgzf.readCurrentGoals(zzago(), goalsReadRequest), zzi.zzgnw);
    }
}
