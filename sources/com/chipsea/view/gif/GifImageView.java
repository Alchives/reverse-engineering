package com.chipsea.view.gif;

import android.content.Context;
import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.util.Log;
import android.widget.ImageView;

/* loaded from: classes.dex */
public class GifImageView extends ImageView implements Runnable {
    private static final String TAG = "GifDecoderView";
    private boolean animating;
    private Thread animationThread;
    private GifDecoder gifDecoder;
    private boolean shouldClear;
    private Bitmap tmpBitmap;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private OnFrameAvailable frameCallback = null;
    private long framesDisplayDuration = -1;
    private int repeatCount = -1;
    private final Runnable updateResults = new Runnable() { // from class: com.chipsea.view.gif.GifImageView.1
        @Override // java.lang.Runnable
        public void run() {
            if (GifImageView.this.tmpBitmap != null && !GifImageView.this.tmpBitmap.isRecycled()) {
                GifImageView gifImageView = GifImageView.this;
                gifImageView.setImageBitmap(gifImageView.tmpBitmap);
            }
        }
    };
    private final Runnable cleanupRunnable = new Runnable() { // from class: com.chipsea.view.gif.GifImageView.2
        @Override // java.lang.Runnable
        public void run() {
            GifImageView.this.tmpBitmap = null;
            GifImageView.this.gifDecoder = null;
            GifImageView.this.animationThread = null;
            GifImageView.this.shouldClear = false;
        }
    };

    /* loaded from: classes.dex */
    public interface OnFrameAvailable {
        Bitmap onFrameAvailable(Bitmap bitmap);
    }

    public GifImageView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public GifImageView(Context context) {
        super(context);
    }

    public void setBytes(byte[] bArr) {
        GifDecoder gifDecoder = new GifDecoder();
        this.gifDecoder = gifDecoder;
        try {
            gifDecoder.read(bArr);
            this.gifDecoder.advance();
            if (canStart()) {
                Thread thread = new Thread(this);
                this.animationThread = thread;
                thread.start();
            }
        } catch (OutOfMemoryError e) {
            this.gifDecoder = null;
            Log.e(TAG, e.getMessage(), e);
        }
    }

    public long getFramesDisplayDuration() {
        return this.framesDisplayDuration;
    }

    public void setFramesDisplayDuration(long j) {
        this.framesDisplayDuration = j;
    }

    public void startAnimation() {
        this.animating = true;
        if (canStart()) {
            Thread thread = new Thread(this);
            this.animationThread = thread;
            thread.start();
        }
        Bitmap bitmap = this.tmpBitmap;
        if (bitmap != null) {
            bitmap.recycle();
        }
    }

    public boolean isAnimating() {
        return this.animating;
    }

    public void stopAnimation() {
        this.animating = false;
        Thread thread = this.animationThread;
        if (thread != null) {
            thread.interrupt();
            this.animationThread = null;
        }
        System.gc();
    }

    public void clear() {
        this.animating = false;
        this.shouldClear = true;
        this.repeatCount = 0;
        stopAnimation();
        this.handler.post(this.cleanupRunnable);
    }

    private boolean canStart() {
        return this.animating && this.gifDecoder != null && this.animationThread == null;
    }

    public int getGifWidth() {
        return this.gifDecoder.getWidth();
    }

    public int getGifHeight() {
        return this.gifDecoder.getHeight();
    }

    public void setRepeatCount(int i) {
        this.repeatCount = i;
    }

    /* JADX WARNING: Removed duplicated region for block: B:33:0x0067  */
    /* JADX WARNING: Removed duplicated region for block: B:59:0x0085 A[EDGE_INSN: B:59:0x0085->B:42:0x0085 ?: BREAK  , SYNTHETIC] */
    @Override // java.lang.Runnable
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public void run() {
        /*
            r9 = this;
            java.lang.String r0 = "GifDecoderView"
            boolean r1 = r9.shouldClear
            if (r1 == 0) goto L_0x000e
            android.os.Handler r0 = r9.handler
            java.lang.Runnable r1 = r9.cleanupRunnable
            r0.post(r1)
            return
        L_0x000e:
            com.chipsea.view.gif.GifDecoder r1 = r9.gifDecoder
            int r1 = r1.getFrameCount()
        L_0x0014:
            int r2 = r9.repeatCount
            if (r2 != 0) goto L_0x001b
            r9.stopAnimation()
        L_0x001b:
            r2 = 0
        L_0x001c:
            if (r2 >= r1) goto L_0x0085
            boolean r3 = r9.animating
            if (r3 != 0) goto L_0x0023
            goto L_0x0085
        L_0x0023:
            r3 = 0
            long r5 = java.lang.System.nanoTime()     // Catch: ArrayIndexOutOfBoundsException -> 0x005d, IllegalArgumentException -> 0x0057
            com.chipsea.view.gif.GifDecoder r7 = r9.gifDecoder     // Catch: ArrayIndexOutOfBoundsException -> 0x005d, IllegalArgumentException -> 0x0057
            android.graphics.Bitmap r7 = r7.getNextFrame()     // Catch: ArrayIndexOutOfBoundsException -> 0x005d, IllegalArgumentException -> 0x0057
            r9.tmpBitmap = r7     // Catch: ArrayIndexOutOfBoundsException -> 0x005d, IllegalArgumentException -> 0x0057
            long r7 = java.lang.System.nanoTime()     // Catch: ArrayIndexOutOfBoundsException -> 0x005d, IllegalArgumentException -> 0x0057
            long r7 = r7 - r5
            r5 = 1000000(0xf4240, double:4.940656E-318)
            long r7 = r7 / r5
            com.chipsea.view.gif.GifImageView$OnFrameAvailable r5 = r9.frameCallback     // Catch: ArrayIndexOutOfBoundsException -> 0x0055, IllegalArgumentException -> 0x0053
            if (r5 == 0) goto L_0x0046
            android.graphics.Bitmap r6 = r9.tmpBitmap     // Catch: ArrayIndexOutOfBoundsException -> 0x0055, IllegalArgumentException -> 0x0053
            android.graphics.Bitmap r5 = r5.onFrameAvailable(r6)     // Catch: ArrayIndexOutOfBoundsException -> 0x0055, IllegalArgumentException -> 0x0053
            r9.tmpBitmap = r5     // Catch: ArrayIndexOutOfBoundsException -> 0x0055, IllegalArgumentException -> 0x0053
        L_0x0046:
            boolean r5 = r9.animating     // Catch: ArrayIndexOutOfBoundsException -> 0x0055, IllegalArgumentException -> 0x0053
            if (r5 != 0) goto L_0x004b
            goto L_0x0085
        L_0x004b:
            android.os.Handler r5 = r9.handler     // Catch: ArrayIndexOutOfBoundsException -> 0x0055, IllegalArgumentException -> 0x0053
            java.lang.Runnable r6 = r9.updateResults     // Catch: ArrayIndexOutOfBoundsException -> 0x0055, IllegalArgumentException -> 0x0053
            r5.post(r6)     // Catch: ArrayIndexOutOfBoundsException -> 0x0055, IllegalArgumentException -> 0x0053
            goto L_0x0062
        L_0x0053:
            r5 = move-exception
            goto L_0x0059
        L_0x0055:
            r5 = move-exception
            goto L_0x005f
        L_0x0057:
            r5 = move-exception
            r7 = r3
        L_0x0059:
            android.util.Log.w(r0, r5)
            goto L_0x0062
        L_0x005d:
            r5 = move-exception
            r7 = r3
        L_0x005f:
            android.util.Log.w(r0, r5)
        L_0x0062:
            boolean r5 = r9.animating
            if (r5 != 0) goto L_0x0067
            goto L_0x0085
        L_0x0067:
            com.chipsea.view.gif.GifDecoder r5 = r9.gifDecoder
            r5.advance()
            com.chipsea.view.gif.GifDecoder r5 = r9.gifDecoder     // Catch: Exception -> 0x0082
            int r5 = r5.getNextDelay()     // Catch: Exception -> 0x0082
            long r5 = (long) r5     // Catch: Exception -> 0x0082
            long r5 = r5 - r7
            int r6 = (int) r5     // Catch: Exception -> 0x0082
            if (r6 <= 0) goto L_0x0082
            long r7 = r9.framesDisplayDuration     // Catch: Exception -> 0x0082
            int r5 = (r7 > r3 ? 1 : (r7 == r3 ? 0 : -1))
            if (r5 <= 0) goto L_0x007e
            goto L_0x007f
        L_0x007e:
            long r7 = (long) r6     // Catch: Exception -> 0x0082
        L_0x007f:
            java.lang.Thread.sleep(r7)     // Catch: Exception -> 0x0082
        L_0x0082:
            int r2 = r2 + 1
            goto L_0x001c
        L_0x0085:
            int r2 = r9.repeatCount
            r3 = -1
            if (r2 <= r3) goto L_0x008e
            int r2 = r2 + -1
            r9.repeatCount = r2
        L_0x008e:
            boolean r2 = r9.animating
            if (r2 != 0) goto L_0x0014
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.view.gif.GifImageView.run():void");
    }

    public OnFrameAvailable getOnFrameAvailable() {
        return this.frameCallback;
    }

    public void setOnFrameAvailable(OnFrameAvailable onFrameAvailable) {
        this.frameCallback = onFrameAvailable;
    }
}
