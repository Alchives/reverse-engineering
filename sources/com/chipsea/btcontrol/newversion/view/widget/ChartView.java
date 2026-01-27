package com.chipsea.btcontrol.newversion.view.widget;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import com.chipsea.btcontrol.newversion.intface.DataSelectCallback;
import com.chipsea.btlib.util.LogUtil;
import com.leaone.btcontrol.main.R;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public class ChartView extends View {
    private static final String TAG = "ChartView";
    private int bgcolor;
    private float centerX;
    private String curValue;
    private float curX;
    private DataSelectCallback dataSelectCallback;
    private float endX;
    private float eventX;
    private float eventY;
    private List<Integer> haseValues;
    private int height;
    private int interval;
    private boolean isAotoScroll1;
    boolean isFnish;
    private boolean isScroll;
    private boolean isScrolling;
    private Paint linePaint;
    private int linecolor;
    private int maxValue;
    private float maxXInit;
    private float minXInit;
    private int mixValue;
    private Bitmap noSelectBt;
    private float satrtX;
    private Bitmap selectBt;
    private int selectIndex;
    private float startX;
    private Map<String, Integer> value;
    private VelocityTracker velocityTracker;
    private int width;
    private float xInit;
    private int xOri;
    private List<String> xValue;
    private Rect xValueRect;
    private Paint xyPaint;
    private Paint xyTextPaint;
    private int xylinecolor;
    private int xylinewidth;
    private int xytextcolor;
    private int xytextsize;
    private int yOri;
    private List<Integer> yValue;

    public ChartView(Context context) {
        this(context, null);
    }

    public ChartView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ChartView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.xylinecolor = -1907998;
        this.xylinewidth = dpToPx(1);
        this.xytextcolor = -8487298;
        this.xytextsize = spToPx(12);
        this.linecolor = -16598089;
        this.interval = dpToPx(50);
        this.bgcolor = -1;
        this.isScroll = false;
        this.xValue = new ArrayList();
        this.yValue = new ArrayList();
        this.value = new HashMap();
        this.selectIndex = 1;
        this.isFnish = true;
        this.isAotoScroll1 = false;
        this.isScrolling = false;
        init(context, attributeSet, i);
        initPaint();
    }

    private void initPaint() {
        Paint paint = new Paint();
        this.xyPaint = paint;
        paint.setAntiAlias(true);
        this.xyPaint.setStrokeWidth((float) this.xylinewidth);
        this.xyPaint.setStrokeCap(Paint.Cap.ROUND);
        this.xyPaint.setColor(this.xylinecolor);
        Paint paint2 = new Paint();
        this.xyTextPaint = paint2;
        paint2.setAntiAlias(true);
        this.xyTextPaint.setTextSize((float) this.xytextsize);
        this.xyTextPaint.setStrokeCap(Paint.Cap.ROUND);
        this.xyTextPaint.setColor(this.xytextcolor);
        this.xyTextPaint.setStyle(Paint.Style.STROKE);
        Paint paint3 = new Paint();
        this.linePaint = paint3;
        paint3.setAntiAlias(true);
        this.linePaint.setStrokeWidth((float) this.xylinewidth);
        this.linePaint.setStrokeCap(Paint.Cap.ROUND);
        this.linePaint.setColor(this.linecolor);
        this.linePaint.setStyle(Paint.Style.STROKE);
        this.noSelectBt = BitmapFactory.decodeResource(getResources(), R.mipmap.weight_no_select);
        this.selectBt = BitmapFactory.decodeResource(getResources(), R.mipmap.weight_select);
    }

    private void init(Context context, AttributeSet attributeSet, int i) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.chartView, i, 0);
        int indexCount = obtainStyledAttributes.getIndexCount();
        for (int i2 = 0; i2 < indexCount; i2++) {
            int index = obtainStyledAttributes.getIndex(i2);
            if (index == R.styleable.chartView_xylinecolor) {
                this.xylinecolor = obtainStyledAttributes.getColor(index, this.xylinecolor);
            } else if (index == R.styleable.chartView_xylinewidth) {
                this.xylinewidth = (int) obtainStyledAttributes.getDimension(index, TypedValue.applyDimension(0, (float) this.xylinewidth, getResources().getDisplayMetrics()));
            } else if (index == R.styleable.chartView_xytextcolor) {
                this.xytextcolor = obtainStyledAttributes.getColor(index, this.xytextcolor);
            } else if (index == R.styleable.chartView_xytextsize) {
                this.xytextsize = (int) obtainStyledAttributes.getDimension(index, TypedValue.applyDimension(0, (float) this.xytextsize, getResources().getDisplayMetrics()));
            } else if (index == R.styleable.chartView_linecolor) {
                this.linecolor = obtainStyledAttributes.getColor(index, this.linecolor);
            } else if (index == R.styleable.chartView_interval) {
                this.interval = (int) obtainStyledAttributes.getDimension(index, TypedValue.applyDimension(0, (float) this.interval, getResources().getDisplayMetrics()));
            } else if (index == R.styleable.chartView_bgcolor) {
                this.bgcolor = obtainStyledAttributes.getColor(index, this.bgcolor);
            } else if (index == R.styleable.chartView_isScroll) {
                this.isScroll = obtainStyledAttributes.getBoolean(index, this.isScroll);
            }
        }
        obtainStyledAttributes.recycle();
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        if (z) {
            LogUtil.i(TAG, "+++onLayout++");
            this.width = getWidth();
            this.height = getHeight();
            float width = (float) getTextBounds("000", this.xyTextPaint).width();
            for (int i5 = 0; i5 < this.yValue.size(); i5++) {
                float width2 = (float) getTextBounds(this.yValue.get(i5) + "", this.xyTextPaint).width();
                if (width2 > width) {
                    width = width2;
                }
            }
            dpToPx(2);
            dpToPx(3);
            this.xOri = 0;
            Rect textBounds = getTextBounds("000", this.xyTextPaint);
            this.xValueRect = textBounds;
            float height = (float) textBounds.height();
            for (int i6 = 0; i6 < this.xValue.size(); i6++) {
                Rect textBounds2 = getTextBounds(this.xValue.get(i6) + "", this.xyTextPaint);
                if (((float) textBounds2.height()) > height) {
                    height = (float) textBounds2.height();
                }
                if (textBounds2.width() > this.xValueRect.width()) {
                    this.xValueRect = textBounds2;
                }
            }
            this.yOri = this.height;
            LogUtil.i(TAG, "+++yOri+++" + this.yOri);
            int i7 = this.width;
            float size = (((float) i7) - (((float) (i7 - this.xOri)) * 0.5f)) - ((float) (this.interval * (this.xValue.size() - 1)));
            this.minXInit = size;
            if (this.isFnish) {
                this.xInit = size;
            } else {
                this.xInit = (float) (this.interval + this.xOri);
            }
            float f = (float) (this.width / 2);
            this.maxXInit = f;
            this.centerX = f;
            this.haseValues = new ArrayList();
            for (int i8 = 0; i8 < this.xValue.size(); i8++) {
                this.haseValues.add(this.value.get(this.xValue.get(i8)));
            }
            this.maxValue = ((Integer) Collections.max(this.haseValues)).intValue();
            this.mixValue = ((Integer) Collections.min(this.haseValues)).intValue();
        }
        super.onLayout(z, i, i2, i3, i4);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        canvas.drawColor(this.bgcolor);
        drawBrokenLineAndPoint(canvas);
        if (this.isFnish) {
            this.xInit = this.curX;
            this.isFnish = false;
            invalidate();
        }
        this.isAotoScroll1 = false;
    }

    private void drawBrokenLineAndPoint(Canvas canvas) {
        if (this.xValue.size() > 0) {
            int saveLayer = canvas.saveLayer(0.0f, 0.0f, (float) this.width, (float) this.height, null, 31);
            drawBrokenLine(canvas);
            drawBrokenPoint(canvas);
            this.linePaint.setStyle(Paint.Style.FILL);
            this.linePaint.setColor(this.bgcolor);
            this.linePaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
            canvas.drawRect(new RectF(0.0f, 0.0f, (float) this.xOri, (float) this.height), this.linePaint);
            this.linePaint.setXfermode(null);
            canvas.restoreToCount(saveLayer);
        }
    }

    private void drawBrokenPoint(Canvas canvas) {
        for (int i = 0; i < this.xValue.size(); i++) {
            float f = this.xInit + ((float) (this.interval * i));
            float floatValue = new BigDecimal((double) (((float) this.yOri) / ((float) (this.maxValue - this.mixValue)))).setScale(2, 4).floatValue();
            Map<String, Integer> map = this.value;
            List<String> list = this.xValue;
            float abs = Math.abs(((float) this.yOri) - (floatValue * ((float) (map.get(list.get((list.size() - 1) - i)).intValue() - this.mixValue))));
            if (abs < 15.0f) {
                abs = 20.0f;
            } else {
                int i2 = this.yOri;
                if (abs == ((float) i2)) {
                    abs = (float) (i2 - 20);
                }
            }
            float f2 = this.centerX;
            int i3 = this.interval;
            if (f > f2 - ((float) (i3 / 2)) && f < f2 + ((float) (i3 / 2))) {
                canvas.drawBitmap(this.selectBt, f - ((float) dpToPx(14)), abs - ((float) dpToPx(14)), this.linePaint);
                DataSelectCallback dataSelectCallback = this.dataSelectCallback;
                if (dataSelectCallback != null) {
                    dataSelectCallback.getData(i);
                }
            }
            canvas.drawBitmap(this.noSelectBt, f - ((float) dpToPx(2)), abs - ((float) dpToPx(2)), this.linePaint);
        }
    }

    private void drawBrokenLine(Canvas canvas) {
        this.linePaint.setStyle(Paint.Style.STROKE);
        this.linePaint.setAntiAlias(true);
        this.linePaint.setColor(this.linecolor);
        new Path();
        float f = this.xInit + ((float) (this.interval * 0));
        float floatValue = new BigDecimal((double) (((float) this.yOri) / ((float) (this.maxValue - this.mixValue)))).setScale(2, 4).floatValue();
        Map<String, Integer> map = this.value;
        List<String> list = this.xValue;
        float abs = Math.abs(((float) this.yOri) - (floatValue * ((float) (map.get(list.get(list.size() - 1)).intValue() - this.mixValue))));
        if (abs >= 15.0f) {
            int i = (abs > ((float) this.yOri) ? 1 : (abs == ((float) this.yOri) ? 0 : -1));
        }
        this.satrtX = f;
        for (int i2 = 0; i2 < this.xValue.size(); i2++) {
            if (i2 != this.xValue.size() - 1) {
                float f2 = this.xInit;
                int i3 = this.interval;
                float f3 = f2 + ((float) (i3 * i2));
                int i4 = i2 + 1;
                float f4 = f2 + ((float) (i3 * i4));
                float floatValue2 = new BigDecimal((double) (((float) this.yOri) / ((float) (this.maxValue - this.mixValue)))).setScale(2, 4).floatValue();
                Map<String, Integer> map2 = this.value;
                List<String> list2 = this.xValue;
                float abs2 = Math.abs(((float) this.yOri) - (((float) (map2.get(list2.get((list2.size() - 1) - i2)).intValue() - this.mixValue)) * floatValue2));
                Map<String, Integer> map3 = this.value;
                List<String> list3 = this.xValue;
                float abs3 = Math.abs(((float) this.yOri) - (floatValue2 * ((float) (map3.get(list3.get((list3.size() - 1) - i4)).intValue() - this.mixValue))));
                if (i2 == Integer.valueOf(this.curValue).intValue()) {
                    this.curX = f;
                }
                this.endX = f;
                canvas.drawLine(f3, abs2, f4, abs3, this.linePaint);
            }
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.isScrolling) {
            return super.onTouchEvent(motionEvent);
        }
        getParent().requestDisallowInterceptTouchEvent(true);
        obtainVelocityTracker(motionEvent);
        int action = motionEvent.getAction();
        if (action == 0) {
            LogUtil.i(TAG, "+++ACTION_DOWN++");
            this.startX = motionEvent.getX();
        } else if (action == 1) {
            LogUtil.i(TAG, "+++ACTION_UP++");
            if (!this.isAotoScroll1) {
                clickAction(motionEvent);
            }
            scrollAfterActionUp();
            getParent().requestDisallowInterceptTouchEvent(false);
            recycleVelocityTracker();
        } else if (action == 2) {
            LogUtil.i(TAG, "+++ACTION_MOVE++");
            if (this.interval * this.xValue.size() > this.width - this.xOri) {
                LogUtil.i(TAG, "+++当前的宽度不足以呈现全部数据+++");
                this.isAotoScroll1 = true;
                float x = motionEvent.getX() - this.startX;
                this.startX = motionEvent.getX();
                float f = this.xInit;
                float f2 = this.minXInit;
                if (f + x < f2) {
                    this.xInit = f2;
                } else {
                    float f3 = this.maxXInit;
                    if (f + x > f3) {
                        this.xInit = f3;
                    } else {
                        this.xInit = f + x;
                    }
                }
                invalidate();
            } else {
                LogUtil.i(TAG, "+++当前的宽度足以呈现全部数据+++");
                this.isAotoScroll1 = false;
            }
        } else if (action == 3) {
            LogUtil.i(TAG, "+++ACTION_CANCEL++");
            getParent().requestDisallowInterceptTouchEvent(false);
            recycleVelocityTracker();
        }
        return true;
    }

    private void scrollAfterActionUp() {
        if (this.isScroll) {
            final float velocity = getVelocity();
            float f = this.maxXInit - this.minXInit;
            if (Math.abs(velocity) < 10000.0f) {
                f = ((this.maxXInit - this.minXInit) * Math.abs(velocity)) / 10000.0f;
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, f);
            ofFloat.setDuration((long) ((f / (this.maxXInit - this.minXInit)) * 1000.0f));
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.chipsea.btcontrol.newversion.view.widget.ChartView.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                    if (velocity >= 0.0f || ChartView.this.xInit <= ChartView.this.minXInit) {
                        if (velocity > 0.0f && ChartView.this.xInit < ChartView.this.maxXInit) {
                            if (ChartView.this.xInit + floatValue >= ChartView.this.maxXInit) {
                                ChartView chartView = ChartView.this;
                                chartView.xInit = chartView.maxXInit;
                            } else {
                                ChartView.this.xInit += floatValue;
                            }
                        }
                    } else if (ChartView.this.xInit - floatValue <= ChartView.this.minXInit) {
                        ChartView chartView2 = ChartView.this;
                        chartView2.xInit = chartView2.minXInit;
                    } else {
                        ChartView.this.xInit -= floatValue;
                    }
                    ChartView.this.invalidate();
                }
            });
            ofFloat.addListener(new Animator.AnimatorListener() { // from class: com.chipsea.btcontrol.newversion.view.widget.ChartView.2
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    ChartView.this.isScrolling = true;
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    ChartView.this.isScrolling = false;
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    ChartView.this.isScrolling = false;
                }
            });
            ofFloat.start();
        }
    }

    private float getVelocity() {
        VelocityTracker velocityTracker = this.velocityTracker;
        if (velocityTracker == null) {
            return 0.0f;
        }
        velocityTracker.computeCurrentVelocity(1000);
        return this.velocityTracker.getXVelocity();
    }

    private void clickAction(MotionEvent motionEvent) {
        this.eventX = motionEvent.getX();
        this.eventY = motionEvent.getY();
        Log.i(TAG, "+++点击点x++" + this.eventX);
        Log.i(TAG, "+++点击点y++" + this.eventY);
        float f = this.eventX;
        if (f >= this.satrtX && f <= this.endX) {
            float f2 = this.centerX;
            if (f < f2) {
                double floor = Math.floor((double) ((f2 - f) / ((float) this.interval)));
                if (floor > 1.0d) {
                    this.xInit = (float) (((double) this.xInit) + (((double) this.interval) * floor));
                } else {
                    this.xInit += (float) this.interval;
                }
            } else {
                double floor2 = Math.floor((double) ((f - f2) / ((float) this.interval)));
                if (floor2 > 1.0d) {
                    this.xInit = (float) (((double) this.xInit) - (((double) this.interval) * floor2));
                } else {
                    this.xInit -= (float) this.interval;
                }
            }
            invalidate();
            this.isAotoScroll1 = false;
        }
    }

    private void obtainVelocityTracker(MotionEvent motionEvent) {
        if (this.isScroll) {
            if (this.velocityTracker == null) {
                this.velocityTracker = VelocityTracker.obtain();
            }
            this.velocityTracker.addMovement(motionEvent);
        }
    }

    private void recycleVelocityTracker() {
        VelocityTracker velocityTracker = this.velocityTracker;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.velocityTracker = null;
        }
    }

    public int getSelectIndex() {
        return this.selectIndex;
    }

    public void setSelectIndex(int i) {
        this.selectIndex = i;
        invalidate();
    }

    public void setxValue(List<String> list) {
        this.xValue = list;
    }

    public void setyValue(List<Integer> list) {
        this.yValue = list;
        invalidate();
    }

    public void setValue(Map<String, Integer> map) {
        this.value = map;
        invalidate();
    }

    public void setValue(Map<String, Integer> map, List<String> list, List<Integer> list2, String str, DataSelectCallback dataSelectCallback) {
        this.value = map;
        this.xValue = list;
        this.yValue = list2;
        this.curValue = str;
        this.dataSelectCallback = dataSelectCallback;
        invalidate();
    }

    public List<String> getxValue() {
        return this.xValue;
    }

    public List<Integer> getyValue() {
        return this.yValue;
    }

    public Map<String, Integer> getValue() {
        return this.value;
    }

    private Rect getTextBounds(String str, Paint paint) {
        Rect rect = new Rect();
        paint.getTextBounds(str, 0, str.length(), rect);
        return rect;
    }

    private int dpToPx(int i) {
        return (int) ((((float) i) * getContext().getResources().getDisplayMetrics().density) + (((float) (i >= 0 ? 1 : -1)) * 0.5f));
    }

    private int spToPx(int i) {
        return (int) ((getContext().getResources().getDisplayMetrics().scaledDensity * ((float) i)) + (((float) (i >= 0 ? 1 : -1)) * 0.5f));
    }

    public double getZeroValue(float f) {
        return new BigDecimal((double) f).setScale(0, 4).doubleValue();
    }
}
