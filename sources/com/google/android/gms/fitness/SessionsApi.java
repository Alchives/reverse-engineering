package com.google.android.gms.fitness;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.fitness.data.Session;
import com.google.android.gms.fitness.request.SessionInsertRequest;
import com.google.android.gms.fitness.request.SessionReadRequest;
import com.google.android.gms.fitness.result.SessionReadResult;
import com.google.android.gms.fitness.result.SessionStopResult;
import com.google.android.gms.internal.zzbfr;

/* loaded from: classes.dex */
public interface SessionsApi {

    /* loaded from: classes.dex */
    public static class ViewIntentBuilder {
        private final Context mContext;
        private Session zzgzp;
        private String zzgzq;
        private boolean zzgzr = false;

        public ViewIntentBuilder(Context context) {
            this.mContext = context;
        }

        public Intent build() {
            Intent intent;
            ResolveInfo resolveActivity;
            zzbq.zza(this.zzgzp != null, "Session must be set");
            Intent intent2 = new Intent(Fitness.ACTION_VIEW);
            intent2.setType(Session.getMimeType(this.zzgzp.getActivity()));
            zzbfr.zza(this.zzgzp, intent2, Session.EXTRA_SESSION);
            if (!this.zzgzr) {
                this.zzgzq = this.zzgzp.getAppPackageName();
            }
            if (this.zzgzq == null || (resolveActivity = this.mContext.getPackageManager().resolveActivity((intent = new Intent(intent2).setPackage(this.zzgzq)), 0)) == null) {
                return intent2;
            }
            intent.setComponent(new ComponentName(this.zzgzq, resolveActivity.activityInfo.name));
            return intent;
        }

        public ViewIntentBuilder setPreferredApplication(String str) {
            this.zzgzq = str;
            this.zzgzr = true;
            return this;
        }

        public ViewIntentBuilder setSession(Session session) {
            this.zzgzp = session;
            return this;
        }
    }

    PendingResult<Status> insertSession(GoogleApiClient googleApiClient, SessionInsertRequest sessionInsertRequest);

    PendingResult<SessionReadResult> readSession(GoogleApiClient googleApiClient, SessionReadRequest sessionReadRequest);

    PendingResult<Status> registerForSessions(GoogleApiClient googleApiClient, PendingIntent pendingIntent);

    PendingResult<Status> startSession(GoogleApiClient googleApiClient, Session session);

    PendingResult<SessionStopResult> stopSession(GoogleApiClient googleApiClient, String str);

    PendingResult<Status> unregisterForSessions(GoogleApiClient googleApiClient, PendingIntent pendingIntent);
}
