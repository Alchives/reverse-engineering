package com.chipsea.btcontrol.upscale.widget;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Interpolator;
import com.leaone.btcontrol.main.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class WaveView extends View {
    private List<ValueAnimator> mAnimatorList;
    private Bitmap mCenterBitmap;
    private Rect mCenterBitmapArea;
    private Paint mCenterBitmapPaint;
    private Bitmap mCenterCircleBitmap;
    private Interpolator mInterpolator;
    private boolean mIsCenterClick;
    private boolean mIsRuning;
    private float mMaxRadius;
    private float mMiniRadius;
    private long mSpeed;
    private int mWaveColor;
    private long mWaveDuration;
    private Paint mWavePaint;
    private Runnable mWaveRunable;

    public WaveView(Context context) {
        this(context, null);
    }

    public WaveView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public void start() {
        if (!this.mIsRuning) {
            this.mIsRuning = true;
            this.mWaveRunable.run();
        }
    }

    public boolean isStart() {
        return this.mIsRuning;
    }

    public void stop() {
        this.mIsRuning = false;
    }

    public void setColor(int i) {
        this.mWaveColor = i;
    }

    public void setInterpolator(Interpolator interpolator) {
        this.mInterpolator = interpolator;
    }

    public void setDuration(long j) {
        this.mWaveDuration = j;
    }

    public void setSpeed(long j) {
        this.mSpeed = j;
    }

    public float getMiniRadius() {
        return this.mMiniRadius;
    }

    /* access modifiers changed from: private */
    public ValueAnimator newWaveAnimator() {
        ValueAnimator valueAnimator = new ValueAnimator();
        valueAnimator.setFloatValues(this.mMiniRadius, this.mMaxRadius);
        valueAnimator.setDuration(this.mWaveDuration);
        valueAnimator.setRepeatCount(0);
        valueAnimator.setInterpolator(this.mInterpolator);
        valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.chipsea.btcontrol.upscale.widget.WaveView.2
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator2) {
            }
        });
        this.mAnimatorList.add(valueAnimator);
        valueAnimator.start();
        return valueAnimator;
    }

    public WaveView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mMiniRadius = 30.0f;
        this.mWaveDuration = 4000;
        this.mSpeed = 1000;
        this.mWavePaint = new Paint(1);
        this.mCenterBitmapPaint = new Paint(1);
        this.mCenterBitmapArea = new Rect();
        this.mWaveColor = 13164275;
        this.mInterpolator = new AccelerateInterpolator();
        this.mAnimatorList = new ArrayList();
        this.mIsRuning = false;
        this.mIsCenterClick = false;
        this.mWaveRunable = new Runnable() { // from class: com.chipsea.btcontrol.upscale.widget.WaveView.1
            @Override // java.lang.Runnable
            public void run() {
                if (WaveView.this.mIsRuning) {
                    WaveView.this.newWaveAnimator();
                    WaveView.this.invalidate();
                    WaveView waveView = WaveView.this;
                    waveView.postDelayed(waveView.mWaveRunable, WaveView.this.mSpeed);
                }
            }
        };
        this.mWavePaint.setStrokeWidth(1.0f);
        this.mWavePaint.setColor(this.mWaveColor);
        this.mWavePaint.setDither(true);
        this.mWavePaint.setStyle(Paint.Style.FILL);
        Bitmap decodeResource = BitmapFactory.decodeResource(getResources(), R.mipmap.wave_center);
        this.mCenterBitmap = decodeResource;
        this.mMiniRadius = (float) (Math.min(decodeResource.getWidth(), this.mCenterBitmap.getHeight()) / 2);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.mIsCenterClick = false;
            if (this.mCenterBitmapArea.contains((int) motionEvent.getX(), (int) motionEvent.getY())) {
                this.mIsCenterClick = true;
            }
        } else if (actionMasked == 1 && this.mIsCenterClick && !this.mIsRuning) {
            start();
        }
        return true;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.mMaxRadius = (float) (Math.min(i, i2) / 2);
        this.mCenterBitmapArea.set((i - this.mCenterBitmap.getWidth()) / 2, (i2 - this.mCenterBitmap.getHeight()) / 2, (i + this.mCenterBitmap.getWidth()) / 2, (i2 + this.mCenterBitmap.getHeight()) / 2);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Iterator<ValueAnimator> it = this.mAnimatorList.iterator();
        while (it.hasNext()) {
            ValueAnimator next = it.next();
            if (!next.getAnimatedValue().equals(Float.valueOf(this.mMaxRadius))) {
                this.mWavePaint.setAlpha(getAlpha(((Float) next.getAnimatedValue()).floatValue()));
                canvas.drawCircle((float) (getMeasuredWidth() / 2), (float) (getMeasuredHeight() / 2), ((Float) next.getAnimatedValue()).floatValue(), this.mWavePaint);
            } else {
                next.cancel();
                it.remove();
            }
        }
        drawCenterBitmap(canvas);
        if (this.mAnimatorList.size() > 0) {
            postInvalidateDelayed(10);
        }
    }

    private void drawCenterBitmap(Canvas canvas) {
        if (this.mCenterCircleBitmap == null) {
            Bitmap bitmap = this.mCenterBitmap;
            this.mCenterCircleBitmap = createCircleImage(bitmap, bitmap.getWidth());
        }
        canvas.drawBitmap(this.mCenterCircleBitmap, (Rect) null, this.mCenterBitmapArea, this.mCenterBitmapPaint);
    }

    private Bitmap createCircleImage(Bitmap bitmap, int i) {
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        Bitmap createBitmap = Bitmap.createBitmap(i, i, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        float f = (float) (i / 2);
        canvas.drawCircle(f, f, f, paint);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        return createBitmap;
    }

    private int getAlpha(float f) {
        float f2 = this.mMaxRadius;
        if (f2 <= 0.0f) {
            return 1;
        }
        float f3 = this.mMiniRadius;
        return (int) ((1.0f - ((f - f3) / (f2 - f3))) * 255.0f);
    }
}
