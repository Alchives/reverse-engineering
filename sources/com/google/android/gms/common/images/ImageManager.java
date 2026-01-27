package com.google.android.gms.common.images;

import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.ResultReceiver;
import android.os.SystemClock;
import android.util.Log;
import android.widget.ImageView;
import androidx.collection.LruCache;
import com.google.android.gms.internal.zzbfl;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* loaded from: classes.dex */
public final class ImageManager {
    private static final Object zzfwr = new Object();
    private static HashSet<Uri> zzfws = new HashSet<>();
    private static ImageManager zzfwt;
    private final Context mContext;
    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private final ExecutorService zzfwu = Executors.newFixedThreadPool(4);
    private final zza zzfwv = null;
    private final zzbfl zzfww = new zzbfl();
    private final Map<zza, ImageReceiver> zzfwx = new HashMap();
    private final Map<Uri, ImageReceiver> zzfwy = new HashMap();
    private final Map<Uri, Long> zzfwz = new HashMap();

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public final class ImageReceiver extends ResultReceiver {
        private final Uri mUri;
        private final ArrayList<zza> zzfxa = new ArrayList<>();

        ImageReceiver(Uri uri) {
            super(new Handler(Looper.getMainLooper()));
            this.mUri = uri;
        }

        @Override // android.os.ResultReceiver
        public final void onReceiveResult(int i, Bundle bundle) {
            ImageManager.this.zzfwu.execute(new zzb(this.mUri, (ParcelFileDescriptor) bundle.getParcelable("com.google.android.gms.extra.fileDescriptor")));
        }

        public final void zzakd() {
            Intent intent = new Intent("com.google.android.gms.common.images.LOAD_IMAGE");
            intent.putExtra("com.google.android.gms.extras.uri", this.mUri);
            intent.putExtra("com.google.android.gms.extras.resultReceiver", this);
            intent.putExtra("com.google.android.gms.extras.priority", 3);
            ImageManager.this.mContext.sendBroadcast(intent);
        }

        public final void zzb(zza zza) {
            com.google.android.gms.common.internal.zzc.zzge("ImageReceiver.addImageRequest() must be called in the main thread");
            this.zzfxa.add(zza);
        }

        public final void zzc(zza zza) {
            com.google.android.gms.common.internal.zzc.zzge("ImageReceiver.removeImageRequest() must be called in the main thread");
            this.zzfxa.remove(zza);
        }
    }

    /* loaded from: classes.dex */
    public interface OnImageLoadedListener {
        void onImageLoaded(Uri uri, Drawable drawable, boolean z);
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static final class zza extends LruCache<zzb, Bitmap> {
        /* JADX DEBUG: Method arguments types fixed to match base method, original types: [boolean, java.lang.Object, java.lang.Object, java.lang.Object] */
        /* access modifiers changed from: protected */
        @Override // androidx.collection.LruCache
        public final /* synthetic */ void entryRemoved(boolean z, zzb zzb, Bitmap bitmap, Bitmap bitmap2) {
            super.entryRemoved(z, zzb, bitmap, bitmap2);
        }

        /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object, java.lang.Object] */
        @Override // androidx.collection.LruCache
        protected final /* synthetic */ int sizeOf(zzb zzb, Bitmap bitmap) {
            Bitmap bitmap2 = bitmap;
            return bitmap2.getHeight() * bitmap2.getRowBytes();
        }
    }

    /* loaded from: classes.dex */
    final class zzb implements Runnable {
        private final Uri mUri;
        private final ParcelFileDescriptor zzfxc;

        public zzb(Uri uri, ParcelFileDescriptor parcelFileDescriptor) {
            this.mUri = uri;
            this.zzfxc = parcelFileDescriptor;
        }

        @Override // java.lang.Runnable
        public final void run() {
            if (Looper.getMainLooper().getThread() != Thread.currentThread()) {
                boolean z = false;
                Bitmap bitmap = null;
                ParcelFileDescriptor parcelFileDescriptor = this.zzfxc;
                if (parcelFileDescriptor != null) {
                    try {
                        bitmap = BitmapFactory.decodeFileDescriptor(parcelFileDescriptor.getFileDescriptor());
                    } catch (OutOfMemoryError e) {
                        String valueOf = String.valueOf(this.mUri);
                        Log.e("ImageManager", new StringBuilder(String.valueOf(valueOf).length() + 34).append("OOM while loading bitmap for uri: ").append(valueOf).toString(), e);
                        z = true;
                    }
                    try {
                        this.zzfxc.close();
                    } catch (IOException e2) {
                        Log.e("ImageManager", "closed failed", e2);
                    }
                } else {
                    bitmap = null;
                    z = false;
                }
                CountDownLatch countDownLatch = new CountDownLatch(1);
                ImageManager.this.mHandler.post(new zzd(this.mUri, bitmap, z, countDownLatch));
                try {
                    countDownLatch.await();
                } catch (InterruptedException unused) {
                    String valueOf2 = String.valueOf(this.mUri);
                    Log.w("ImageManager", new StringBuilder(String.valueOf(valueOf2).length() + 32).append("Latch interrupted while posting ").append(valueOf2).toString());
                }
            } else {
                String valueOf3 = String.valueOf(Thread.currentThread());
                String valueOf4 = String.valueOf(Looper.getMainLooper().getThread());
                Log.e("Asserts", new StringBuilder(String.valueOf(valueOf3).length() + 56 + String.valueOf(valueOf4).length()).append("checkNotMainThread: current thread ").append(valueOf3).append(" IS the main thread ").append(valueOf4).append("!").toString());
                throw new IllegalStateException("LoadBitmapFromDiskRunnable can't be executed in the main thread");
            }
        }
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public final class zzc implements Runnable {
        private final zza zzfxd;

        public zzc(zza zza) {
            this.zzfxd = zza;
        }

        @Override // java.lang.Runnable
        public final void run() {
            com.google.android.gms.common.internal.zzc.zzge("LoadImageRunnable must be executed on the main thread");
            ImageReceiver imageReceiver = (ImageReceiver) ImageManager.this.zzfwx.get(this.zzfxd);
            if (imageReceiver != null) {
                ImageManager.this.zzfwx.remove(this.zzfxd);
                imageReceiver.zzc(this.zzfxd);
            }
            zzb zzb = this.zzfxd.zzfxf;
            if (zzb.uri == null) {
                this.zzfxd.zza(ImageManager.this.mContext, ImageManager.this.zzfww, true);
                return;
            }
            Bitmap zza = ImageManager.this.zza(zzb);
            if (zza != null) {
                this.zzfxd.zza(ImageManager.this.mContext, zza, true);
                return;
            }
            Long l = (Long) ImageManager.this.zzfwz.get(zzb.uri);
            if (l != null) {
                if (SystemClock.elapsedRealtime() - l.longValue() < 3600000) {
                    this.zzfxd.zza(ImageManager.this.mContext, ImageManager.this.zzfww, true);
                    return;
                }
                ImageManager.this.zzfwz.remove(zzb.uri);
            }
            this.zzfxd.zza(ImageManager.this.mContext, ImageManager.this.zzfww);
            ImageReceiver imageReceiver2 = (ImageReceiver) ImageManager.this.zzfwy.get(zzb.uri);
            if (imageReceiver2 == null) {
                imageReceiver2 = new ImageReceiver(zzb.uri);
                ImageManager.this.zzfwy.put(zzb.uri, imageReceiver2);
            }
            imageReceiver2.zzb(this.zzfxd);
            if (!(this.zzfxd instanceof zzd)) {
                ImageManager.this.zzfwx.put(this.zzfxd, imageReceiver2);
            }
            synchronized (ImageManager.zzfwr) {
                if (!ImageManager.zzfws.contains(zzb.uri)) {
                    ImageManager.zzfws.add(zzb.uri);
                    imageReceiver2.zzakd();
                }
            }
        }
    }

    /* loaded from: classes.dex */
    final class zzd implements Runnable {
        private final Bitmap mBitmap;
        private final Uri mUri;
        private final CountDownLatch zzapd;
        private boolean zzfxe;

        public zzd(Uri uri, Bitmap bitmap, boolean z, CountDownLatch countDownLatch) {
            this.mUri = uri;
            this.mBitmap = bitmap;
            this.zzfxe = z;
            this.zzapd = countDownLatch;
        }

        @Override // java.lang.Runnable
        public final void run() {
            com.google.android.gms.common.internal.zzc.zzge("OnBitmapLoadedRunnable must be executed in the main thread");
            boolean z = this.mBitmap != null;
            if (ImageManager.this.zzfwv != null) {
                if (this.zzfxe) {
                    ImageManager.this.zzfwv.evictAll();
                    System.gc();
                    this.zzfxe = false;
                    ImageManager.this.mHandler.post(this);
                    return;
                } else if (z) {
                    ImageManager.this.zzfwv.put(new zzb(this.mUri), this.mBitmap);
                }
            }
            ImageReceiver imageReceiver = (ImageReceiver) ImageManager.this.zzfwy.remove(this.mUri);
            if (imageReceiver != null) {
                ArrayList arrayList = imageReceiver.zzfxa;
                int size = arrayList.size();
                for (int i = 0; i < size; i++) {
                    zza zza = (zza) arrayList.get(i);
                    ImageManager imageManager = ImageManager.this;
                    if (z) {
                        zza.zza(imageManager.mContext, this.mBitmap, false);
                    } else {
                        imageManager.zzfwz.put(this.mUri, Long.valueOf(SystemClock.elapsedRealtime()));
                        zza.zza(ImageManager.this.mContext, ImageManager.this.zzfww, false);
                    }
                    if (!(zza instanceof zzd)) {
                        ImageManager.this.zzfwx.remove(zza);
                    }
                }
            }
            this.zzapd.countDown();
            synchronized (ImageManager.zzfwr) {
                ImageManager.zzfws.remove(this.mUri);
            }
        }
    }

    private ImageManager(Context context, boolean z) {
        this.mContext = context.getApplicationContext();
    }

    public static ImageManager create(Context context) {
        if (zzfwt == null) {
            zzfwt = new ImageManager(context, false);
        }
        return zzfwt;
    }

    /* access modifiers changed from: private */
    public final Bitmap zza(zzb zzb2) {
        zza zza2 = this.zzfwv;
        if (zza2 == null) {
            return null;
        }
        return zza2.get(zzb2);
    }

    private final void zza(zza zza2) {
        com.google.android.gms.common.internal.zzc.zzge("ImageManager.loadImage() must be called in the main thread");
        new zzc(zza2).run();
    }

    public final void loadImage(ImageView imageView, int i) {
        zza(new zzc(imageView, i));
    }

    public final void loadImage(ImageView imageView, Uri uri) {
        zza(new zzc(imageView, uri));
    }

    public final void loadImage(ImageView imageView, Uri uri, int i) {
        zzc zzc2 = new zzc(imageView, uri);
        zzc2.zzfxh = i;
        zza(zzc2);
    }

    public final void loadImage(OnImageLoadedListener onImageLoadedListener, Uri uri) {
        zza(new zzd(onImageLoadedListener, uri));
    }

    public final void loadImage(OnImageLoadedListener onImageLoadedListener, Uri uri, int i) {
        zzd zzd2 = new zzd(onImageLoadedListener, uri);
        zzd2.zzfxh = i;
        zza(zzd2);
    }
}
