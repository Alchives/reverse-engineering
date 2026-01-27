package com.chipsea.view.ruler;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.GradientDrawable;
import android.text.Layout;
import android.text.TextPaint;
import android.util.AttributeSet;
import android.view.View;
import androidx.core.view.ViewCompat;
import com.chipsea.view.ruler.WheelHorizontalScroller;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public class RulerWheel extends View {
    public static final int MOD_TYPE_HALF = 2;
    public static final int MOD_TYPE_SCALE = 5;
    private final int[] SHADOWS_COLORS;
    private Context context;
    private boolean isDisallowIntercept;
    private boolean isScaleValue;
    private boolean isScrollingPerformed;
    private Paint linePaint;
    private int mCurrValue;
    private float mDownFocusX;
    private float mDownFocusY;
    private GradientDrawable mLeftShadow;
    private int mLineColorMax;
    private int mLineColorMid;
    private int mLineColorMin;
    private int mLineDivder;
    private int mLineHeighMax;
    private int mLineHeighMid;
    private int mLineHeighMin;
    private int mMaxValue;
    private int mModType;
    private GradientDrawable mRightShadow;
    private int mTextColor;
    private int mTextSize;
    private float mTpDesiredWidth;
    private Paint markPaint;
    private Bitmap midBitmap;
    private OnWheelScrollListener onWheelListener;
    private WheelHorizontalScroller scroller;
    WheelHorizontalScroller.ScrollingListener scrollingListener;
    private int scrollingOffset;
    private TextPaint textPaint;

    /* loaded from: classes.dex */
    public interface OnWheelScrollListener {
        void onChanged(RulerWheel rulerWheel, int i, int i2);

        void onScrollingFinished(RulerWheel rulerWheel);

        void onScrollingStarted(RulerWheel rulerWheel);
    }

    private int obtainMode(int i) {
        return i == 1 ? 2 : 5;
    }

    public RulerWheel(Context context) {
        this(context, null);
        this.context = context;
        init();
    }

    public RulerWheel(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
        this.context = context;
        init();
    }

    public RulerWheel(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mTextSize = 36;
        this.mTextColor = ViewCompat.MEASURED_STATE_MASK;
        this.mModType = 5;
        this.linePaint = new Paint(1);
        this.markPaint = new Paint(1);
        this.textPaint = new TextPaint(1);
        this.mLeftShadow = null;
        this.mRightShadow = null;
        this.SHADOWS_COLORS = new int[]{-15557633, 1880267775, 806525951, 538090495, 269655039, 1219583};
        this.scrollingListener = new WheelHorizontalScroller.ScrollingListener() { // from class: com.chipsea.view.ruler.RulerWheel.1
            @Override // com.chipsea.view.ruler.WheelHorizontalScroller.ScrollingListener
            public void onStarted() {
                RulerWheel.this.isScrollingPerformed = true;
                RulerWheel.this.notifyScrollingListenersAboutStart();
            }

            @Override // com.chipsea.view.ruler.WheelHorizontalScroller.ScrollingListener
            public void onScroll(int i2) {
                RulerWheel.this.doScroll(i2);
            }

            @Override // com.chipsea.view.ruler.WheelHorizontalScroller.ScrollingListener
            public void onFinished() {
                if (!RulerWheel.this.thatExceed()) {
                    if (RulerWheel.this.isScrollingPerformed) {
                        RulerWheel.this.notifyScrollingListenersAboutEnd();
                        RulerWheel.this.isScrollingPerformed = false;
                    }
                    RulerWheel.this.scrollingOffset = 0;
                    RulerWheel.this.invalidate();
                }
            }

            @Override // com.chipsea.view.ruler.WheelHorizontalScroller.ScrollingListener
            public void onJustify() {
                if (RulerWheel.this.thatExceed() || Math.abs(RulerWheel.this.scrollingOffset) <= 1) {
                    return;
                }
                if (RulerWheel.this.scrollingOffset < (-RulerWheel.this.mLineDivder) / 2) {
                    RulerWheel.this.scroller.scroll(RulerWheel.this.mLineDivder + RulerWheel.this.scrollingOffset, 0);
                } else if (RulerWheel.this.scrollingOffset > RulerWheel.this.mLineDivder / 2) {
                    RulerWheel.this.scroller.scroll(RulerWheel.this.scrollingOffset - RulerWheel.this.mLineDivder, 0);
                } else {
                    RulerWheel.this.scroller.scroll(RulerWheel.this.scrollingOffset, 0);
                }
            }
        };
        this.scroller = new WheelHorizontalScroller(context, this.scrollingListener);
        this.context = context;
        init();
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.RulerWheel);
        this.midBitmap = BitmapFactory.decodeResource(getResources(), obtainStyledAttributes.getResourceId(R.styleable.RulerWheel_maskBg, R.mipmap.ruler_line));
        this.linePaint.setStrokeWidth((float) obtainStyledAttributes.getDimensionPixelSize(R.styleable.RulerWheel_scaleWidth, 4));
        this.mLineColorMax = obtainStyledAttributes.getColor(R.styleable.RulerWheel_lineColorMax, ViewCompat.MEASURED_STATE_MASK);
        this.mLineColorMid = obtainStyledAttributes.getColor(R.styleable.RulerWheel_lineColorMid, ViewCompat.MEASURED_STATE_MASK);
        this.mLineColorMin = obtainStyledAttributes.getColor(R.styleable.RulerWheel_lineColorMin, ViewCompat.MEASURED_STATE_MASK);
        this.mTextColor = obtainStyledAttributes.getColor(R.styleable.RulerWheel_rulerTextColor, ViewCompat.MEASURED_STATE_MASK);
        this.mTextSize = obtainStyledAttributes.getInteger(R.styleable.RulerWheel_rulerTextSize, 30);
        this.mCurrValue = obtainStyledAttributes.getInteger(R.styleable.RulerWheel_defValue, 0);
        this.mMaxValue = obtainStyledAttributes.getInteger(R.styleable.RulerWheel_maxValue, 100);
        this.mModType = obtainMode(obtainStyledAttributes.getInteger(R.styleable.RulerWheel_mode, 0));
        this.mLineDivder = obtainLineDivder(obtainStyledAttributes.getDimensionPixelSize(R.styleable.RulerWheel_lineDivider, 0));
        this.isScaleValue = obtainStyledAttributes.getBoolean(R.styleable.RulerWheel_showScaleValue, false);
        this.textPaint.setTextSize((float) dip2px((float) this.mTextSize));
        this.textPaint.setColor(this.mTextColor);
        this.textPaint.setTextAlign(Paint.Align.CENTER);
        this.mTpDesiredWidth = Layout.getDesiredWidth("0", this.textPaint);
        obtainStyledAttributes.recycle();
    }

    public int dip2px(float f) {
        return (int) ((f * this.context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    private void init() {
        this.mLeftShadow = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, this.SHADOWS_COLORS);
        this.mRightShadow = new GradientDrawable(GradientDrawable.Orientation.RIGHT_LEFT, this.SHADOWS_COLORS);
    }

    @Override // android.view.View
    protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        this.mLeftShadow.setBounds(0, 0, getWidth() / 3, getHeight());
        this.mLeftShadow.draw(canvas);
        this.mRightShadow.setBounds(getWidth() - (getWidth() / 3), 0, getWidth(), getHeight());
        this.mRightShadow.draw(canvas);
    }

    private int obtainLineDivder(int i) {
        if (i != 0) {
            return i;
        }
        if (this.mModType == 2) {
            this.mLineDivder = 80;
        } else {
            this.mLineDivder = 20;
        }
        return this.mLineDivder;
    }

    /* access modifiers changed from: private */
    /* JADX WARNING: Removed duplicated region for block: B:11:0x0015  */
    /* JADX WARNING: Removed duplicated region for block: B:13:0x0021 A[RETURN] */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public boolean thatExceed() {
        /*
            r3 = this;
            int r0 = r3.mCurrValue
            r1 = 0
            if (r0 >= 0) goto L_0x000a
            int r2 = r3.mLineDivder
        L_0x0007:
            int r0 = r0 * r2
            goto L_0x0013
        L_0x000a:
            int r2 = r3.mMaxValue
            if (r0 <= r2) goto L_0x0012
            int r0 = r0 - r2
            int r2 = r3.mLineDivder
            goto L_0x0007
        L_0x0012:
            r0 = 0
        L_0x0013:
            if (r0 == 0) goto L_0x0021
            r3.scrollingOffset = r1
            com.chipsea.view.ruler.WheelHorizontalScroller r1 = r3.scroller
            int r0 = -r0
            r2 = 100
            r1.scroll(r0, r2)
            r0 = 1
            return r0
        L_0x0021:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.view.ruler.RulerWheel.thatExceed():boolean");
    }

    public void setValue(int i, int i2) {
        if (i < 0) {
            i = 0;
        }
        if (i2 < 0) {
            i2 = 100;
        }
        this.mCurrValue = i;
        this.mMaxValue = i2;
        invalidate();
    }

    public int getValue() {
        return Math.min(Math.max(0, this.mCurrValue), this.mMaxValue);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(getDefaultSize(getSuggestedMinimumWidth(), i), this.midBitmap.getHeight() + getPaddingTop() + getPaddingBottom() + dip2px(20.0f));
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        if (i != 0 && i2 != 0) {
            int paddingTop = (i2 - getPaddingTop()) - getPaddingBottom();
            int i5 = paddingTop / 2;
            this.mLineHeighMax = i5;
            this.mLineHeighMid = i5;
            this.mLineHeighMin = paddingTop / 3;
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.mLineHeighMin != 0) {
            int width = (getWidth() - getPaddingLeft()) - getPaddingRight();
            int height = (getHeight() - getPaddingTop()) - getPaddingBottom();
            drawScaleLine(canvas, width, height, getPaddingTop() + ((height - this.mLineHeighMax) / 2));
        }
    }

    /* access modifiers changed from: private */
    public void doScroll(int i) {
        int i2 = this.scrollingOffset + i;
        this.scrollingOffset = i2;
        int i3 = i2 / this.mLineDivder;
        if (i3 != 0) {
            int min = Math.min(Math.max(0, this.mCurrValue), this.mMaxValue);
            int i4 = this.mCurrValue - i3;
            this.mCurrValue = i4;
            this.scrollingOffset -= i3 * this.mLineDivder;
            OnWheelScrollListener onWheelScrollListener = this.onWheelListener;
            if (onWheelScrollListener != null) {
                onWheelScrollListener.onChanged(this, min, Math.min(Math.max(0, i4), this.mMaxValue));
            }
        }
        invalidate();
    }

    private void drawScaleLine(Canvas canvas, int i, int i2, int i3) {
        float f;
        float f2;
        int i4;
        float f3;
        float f4;
        float f5;
        float f6 = (float) i;
        float f7 = f6 / 2.0f;
        int i5 = 2;
        int ceil = ((int) Math.ceil((double) (f7 / ((float) this.mLineDivder)))) + 2;
        int i6 = this.scrollingOffset;
        int i7 = this.mCurrValue;
        int i8 = 0;
        while (i8 < ceil) {
            float f8 = (float) i6;
            float f9 = ((float) (this.mLineDivder * i8)) + f7 + f8;
            int i9 = i7 + i8;
            if (f9 > f6 || i9 < 0 || i9 > this.mMaxValue) {
                f2 = f8;
                i4 = i8;
                f = f6;
            } else {
                int i10 = this.mModType;
                if (i9 % i10 != 0) {
                    f2 = f8;
                    i4 = i8;
                    f = f6;
                    f3 = 6.0f;
                    this.linePaint.setColor(this.mLineColorMin);
                    int i11 = this.mLineHeighMax;
                    int i12 = this.mLineHeighMin;
                    canvas.drawLine(f9, (float) (((i11 - i12) / 2) + i3), f9, (float) (((i11 - i12) / 2) + i3 + i12), this.linePaint);
                } else if (i10 == i5) {
                    this.linePaint.setColor(this.mLineColorMax);
                    f = f6;
                    f2 = f8;
                    i4 = i8;
                    canvas.drawLine(f9, (float) i3, f9, (float) (this.mLineHeighMax + i3), this.linePaint);
                    if (this.isScaleValue) {
                        int i13 = i9 / 2;
                        float f10 = (float) i2;
                        canvas.drawText(String.valueOf(i13), f9, f10 - this.mTpDesiredWidth, this.textPaint);
                        canvas.drawText(String.valueOf(i13), f9, f10, this.textPaint);
                    }
                } else {
                    f2 = f8;
                    i4 = i8;
                    f = f6;
                    if (i10 == 5) {
                        if (i9 % 5 == 0) {
                            this.linePaint.setColor(this.mLineColorMax);
                            canvas.drawLine(f9, (float) i3, f9, (float) (this.mLineHeighMax + i3), this.linePaint);
                            if (this.isScaleValue) {
                                f3 = 6.0f;
                                canvas.drawText(String.valueOf(((float) i9) / 10.0f), f9, (((float) i2) - this.mTpDesiredWidth) + ((float) dip2px(6.0f)), this.textPaint);
                            }
                        } else {
                            f3 = 6.0f;
                            this.linePaint.setColor(this.mLineColorMid);
                            canvas.drawLine(f9, (float) i3, f9, (float) (this.mLineHeighMid + i3), this.linePaint);
                        }
                    }
                }
                f4 = (f7 - ((float) (i4 * this.mLineDivder))) + f2;
                int i14 = i7 - i4;
                if (f4 > ((float) getPaddingLeft()) || i14 < 0 || i14 > this.mMaxValue) {
                    f5 = f7;
                } else {
                    int i15 = this.mModType;
                    if (i14 % i15 != 0) {
                        f5 = f7;
                        this.linePaint.setColor(this.mLineColorMin);
                        int i16 = this.mLineHeighMax;
                        int i17 = this.mLineHeighMin;
                        canvas.drawLine(f4, (float) (((i16 - i17) / 2) + i3), f4, (float) (((i16 - i17) / 2) + i3 + i17), this.linePaint);
                        i8 = i4 + 1;
                        f6 = f;
                        f7 = f5;
                        i5 = 2;
                    } else if (i15 == 2) {
                        this.linePaint.setColor(this.mLineColorMax);
                        f5 = f7;
                        canvas.drawLine(f4, (float) i3, f4, (float) (this.mLineHeighMax + i3), this.linePaint);
                        if (this.isScaleValue) {
                            canvas.drawText(String.valueOf((float) (i14 / 2)), f4, ((float) i2) - this.mTpDesiredWidth, this.textPaint);
                        }
                    } else {
                        f5 = f7;
                        if (i15 == 5) {
                            if (i14 % 5 == 0) {
                                this.linePaint.setColor(this.mLineColorMax);
                                canvas.drawLine(f4, (float) i3, f4, (float) (this.mLineHeighMax + i3), this.linePaint);
                                if (this.isScaleValue) {
                                    canvas.drawText(String.valueOf(((float) i14) / 10.0f), f4, (((float) i2) - this.mTpDesiredWidth) + ((float) dip2px(f3)), this.textPaint);
                                }
                            } else {
                                this.linePaint.setColor(this.mLineColorMid);
                                canvas.drawLine(f4, (float) i3, f4, (float) (this.mLineHeighMid + i3), this.linePaint);
                            }
                        }
                    }
                }
                i8 = i4 + 1;
                f6 = f;
                f7 = f5;
                i5 = 2;
            }
            f3 = 6.0f;
            f4 = (f7 - ((float) (i4 * this.mLineDivder))) + f2;
            int i14 = i7 - i4;
            if (f4 > ((float) getPaddingLeft())) {
            }
            f5 = f7;
            i8 = i4 + 1;
            f6 = f;
            f7 = f5;
            i5 = 2;
        }
    }

    private void drawMiddleLine(Canvas canvas, int i, int i2) {
        Bitmap bitmap = this.midBitmap;
        canvas.drawBitmap(bitmap, (float) ((i - bitmap.getWidth()) / 2), (float) ((i2 - this.midBitmap.getHeight()) / 2), this.markPaint);
    }

    /* JADX WARNING: Code restructure failed: missing block: B:11:0x0014, code lost:
        if (r0 != 3) goto L_0x0062;
     */
    @Override // android.view.View
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public boolean onTouchEvent(android.view.MotionEvent r5) {
        /*
            r4 = this;
            boolean r0 = r4.isEnabled()
            r1 = 1
            if (r0 != 0) goto L_0x0008
            return r1
        L_0x0008:
            int r0 = r5.getAction()
            if (r0 == 0) goto L_0x0056
            if (r0 == r1) goto L_0x0045
            r2 = 2
            if (r0 == r2) goto L_0x0017
            r1 = 3
            if (r0 == r1) goto L_0x0045
            goto L_0x0062
        L_0x0017:
            boolean r0 = r4.isDisallowIntercept
            if (r0 != 0) goto L_0x0062
            float r0 = r5.getY()
            float r2 = r4.mDownFocusY
            float r0 = r0 - r2
            float r0 = java.lang.Math.abs(r0)
            float r2 = r5.getX()
            float r3 = r4.mDownFocusX
            float r2 = r2 - r3
            float r2 = java.lang.Math.abs(r2)
            int r0 = (r0 > r2 ? 1 : (r0 == r2 ? 0 : -1))
            if (r0 >= 0) goto L_0x0062
            r4.isDisallowIntercept = r1
            android.view.ViewParent r0 = r4.getParent()
            if (r0 == 0) goto L_0x0062
            android.view.ViewParent r0 = r4.getParent()
            r0.requestDisallowInterceptTouchEvent(r1)
            goto L_0x0062
        L_0x0045:
            android.view.ViewParent r0 = r4.getParent()
            r1 = 0
            if (r0 == 0) goto L_0x0053
            android.view.ViewParent r0 = r4.getParent()
            r0.requestDisallowInterceptTouchEvent(r1)
        L_0x0053:
            r4.isDisallowIntercept = r1
            goto L_0x0062
        L_0x0056:
            float r0 = r5.getX()
            r4.mDownFocusX = r0
            float r0 = r5.getY()
            r4.mDownFocusY = r0
        L_0x0062:
            com.chipsea.view.ruler.WheelHorizontalScroller r0 = r4.scroller
            boolean r5 = r0.onTouchEvent(r5)
            return r5
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.view.ruler.RulerWheel.onTouchEvent(android.view.MotionEvent):boolean");
    }

    public void setScrollingListener(OnWheelScrollListener onWheelScrollListener) {
        this.onWheelListener = onWheelScrollListener;
    }

    public void removeScrollingListener() {
        this.onWheelListener = null;
    }

    protected void notifyScrollingListeners(int i, int i2) {
        this.onWheelListener.onChanged(this, i, i2);
    }

    /* access modifiers changed from: private */
    public void notifyScrollingListenersAboutStart() {
        OnWheelScrollListener onWheelScrollListener = this.onWheelListener;
        if (onWheelScrollListener != null) {
            onWheelScrollListener.onScrollingStarted(this);
        }
    }

    /* access modifiers changed from: private */
    public void notifyScrollingListenersAboutEnd() {
        OnWheelScrollListener onWheelScrollListener = this.onWheelListener;
        if (onWheelScrollListener != null) {
            onWheelScrollListener.onScrollingFinished(this);
        }
    }
}
