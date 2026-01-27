package com.chipsea.btcontrol.newversion.view.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.VelocityTracker;
import android.view.View;
import com.chipsea.btlib.util.LogUtil;
import com.leaone.btcontrol.main.R;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public class WeightTrendView extends View {
    private BigDecimal b;
    private int bgcolor;
    private Bitmap bitmap;
    private Bitmap bitmap1;
    private BigDecimal c;
    private List<Integer> haseValue;
    private int height;
    private int index;
    private int interval;
    private boolean isScroll;
    private Paint linePaint;
    private int linecolor;
    private Paint mPaintShader;
    private Path mPathShader;
    private int max;
    private int maxValue;
    private float maxXInit;
    private float minXInit;
    private int mix;
    private int mixValue;
    private int selectIndex;
    private int[] shadeColors;
    private int standard1;
    private int standard2;
    private int textColor;
    private Typeface tf;
    private Map<String, Integer> value;
    private VelocityTracker velocityTracker;
    private int width;
    private float xInit;
    private int xOri;
    private List<String> xValue;
    private Rect xValueRect;
    private float xishu;
    private Paint xyPaint;
    private Paint xyTextPaint;
    private int xylinecolor;
    private int xylinewidth;
    private int xytextcolor;
    private int xytextsize;
    private int yOri;
    private List<Integer> yValue;

    public WeightTrendView(Context context) {
        this(context, null);
    }

    public WeightTrendView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public WeightTrendView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.xylinecolor = -1907998;
        this.xylinewidth = dpToPx(1);
        this.xytextcolor = -8487298;
        this.xytextsize = spToPx(12);
        this.linecolor = -16598089;
        this.bgcolor = -1;
        this.textColor = -4934476;
        this.isScroll = false;
        this.xValue = new ArrayList();
        this.yValue = new ArrayList();
        this.value = new HashMap();
        this.haseValue = new ArrayList();
        this.selectIndex = 1;
        this.index = 0;
        this.standard1 = 0;
        this.standard2 = 0;
        init(context, attributeSet, i);
        initPaint();
        this.tf = Typeface.createFromAsset(context.getAssets(), "fonts/DINCond-Medium.otf");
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
        Paint paint4 = new Paint();
        this.mPaintShader = paint4;
        paint4.setAntiAlias(true);
        this.mPaintShader.setStrokeWidth(2.0f);
        this.shadeColors = new int[]{Color.argb(200, 254, 205, 77), Color.argb(100, 254, 205, 77), Color.argb(0, 254, 205, 77)};
        this.bitmap = BitmapFactory.decodeResource(getResources(), R.mipmap.weight_trend_is_icon);
        this.bitmap1 = BitmapFactory.decodeResource(getResources(), R.mipmap.weight_trend_is_icon_1);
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
            this.width = getWidth();
            this.height = getHeight();
            Log.i("ContentValues", "+++height++++" + this.height);
            this.xOri = 0;
            int dpToPx = dpToPx(2);
            int dpToPx2 = dpToPx(3);
            Rect textBounds = getTextBounds("000", this.xyTextPaint);
            this.xValueRect = textBounds;
            float height = (float) textBounds.height();
            for (int i5 = 0; i5 < this.xValue.size(); i5++) {
                Rect textBounds2 = getTextBounds(this.xValue.get(i5) + "", this.xyTextPaint);
                if (((float) textBounds2.height()) > height) {
                    height = (float) textBounds2.height();
                }
                if (textBounds2.width() > this.xValueRect.width()) {
                    this.xValueRect = textBounds2;
                }
            }
            this.yOri = (int) ((((((float) (this.height - dpToPx)) - height) - ((float) dpToPx2)) - ((float) this.xylinewidth)) + ((float) dpToPx(2)));
            LogUtil.i("ContentValues", "+++yOri++" + this.yOri);
            for (int i6 = 0; i6 < this.xValue.size(); i6++) {
                this.haseValue.add(this.value.get(this.xValue.get(i6)));
            }
            this.maxValue = ((Integer) Collections.max(this.haseValue)).intValue();
            this.mixValue = ((Integer) Collections.min(this.haseValue)).intValue();
            float width = (float) getTextBounds("000", this.xyTextPaint).width();
            for (int i7 = 0; i7 < this.yValue.size(); i7++) {
                float width2 = (float) getTextBounds(this.yValue.get(i7) + "", this.xyTextPaint).width();
                if (width2 > width) {
                    width = width2;
                }
            }
            if (this.xValue.size() > 0) {
                this.interval = this.width / this.xValue.size();
            }
            int i8 = this.interval;
            int i9 = this.xOri;
            this.xInit = (float) (i8 + i9);
            int i10 = this.width;
            this.minXInit = (((float) i10) - (((float) (i10 - i9)) * 0.1f)) - ((float) (i8 * (this.xValue.size() - 1)));
            this.maxXInit = this.xInit;
        }
        super.onLayout(z, i, i2, i3, i4);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        canvas.drawColor(this.bgcolor);
        drawXY(canvas);
        drawBrokenLineAndPoint(canvas);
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
            float abs = Math.abs(((float) this.yOri) - (new BigDecimal((double) (((float) this.yOri) / ((float) (this.maxValue - this.mixValue)))).setScale(2, 4).floatValue() * ((float) (this.value.get(this.xValue.get(i)).intValue() - this.mixValue))));
            if (i == this.standard1) {
                this.linePaint.setColor(-15320);
                canvas.drawLine(f, (float) this.yOri, f, abs, this.linePaint);
                this.linePaint.setStyle(Paint.Style.FILL);
                this.linePaint.setColor(-3083278);
                this.linePaint.setColor(-8266277);
                canvas.drawBitmap(this.bitmap1, f - ((float) (this.bitmap.getWidth() / 2)), abs - ((float) (this.bitmap.getHeight() / 2)), this.linePaint);
            }
            if (i == this.standard2) {
                this.linePaint.setColor(-15320);
                canvas.drawLine(f, (float) this.yOri, f, abs, this.linePaint);
                this.linePaint.setStyle(Paint.Style.FILL);
                this.linePaint.setColor(-3083278);
                this.linePaint.setColor(-8266277);
                canvas.drawBitmap(this.bitmap1, f - ((float) (this.bitmap.getWidth() / 2)), abs - ((float) (this.bitmap.getHeight() / 2)), this.linePaint);
            }
            if (i == this.index) {
                this.linePaint.setColor(-15320);
                this.linePaint.setStyle(Paint.Style.FILL);
                this.linePaint.setColor(-3083278);
                this.linePaint.setColor(-8266277);
                Bitmap bitmap = this.bitmap;
                canvas.drawBitmap(bitmap, f - ((float) (bitmap.getWidth() / 2)), abs - ((float) (this.bitmap.getHeight() / 2)), this.linePaint);
            }
        }
    }

    private void drawBrokenLine(Canvas canvas) {
        this.linePaint.setStyle(Paint.Style.STROKE);
        this.linePaint.setColor(this.linecolor);
        Path path = new Path();
        this.mPathShader = new Path();
        float f = this.xInit + ((float) (this.interval * 0));
        float abs = Math.abs(((float) this.yOri) - (new BigDecimal((double) (((float) this.yOri) / ((float) (this.maxValue - this.mixValue)))).setScale(2, 4).floatValue() * ((float) (this.value.get(this.xValue.get(0)).intValue() - this.mixValue))));
        path.moveTo(f, abs);
        this.mPathShader.moveTo(f, abs);
        for (int i = 0; i < this.xValue.size(); i++) {
            float f2 = this.xInit + ((float) (this.interval * i));
            float abs2 = Math.abs(((float) this.yOri) - (new BigDecimal((double) (((float) this.yOri) / ((float) (this.maxValue - this.mixValue)))).setScale(2, 4).floatValue() * ((float) (this.value.get(this.xValue.get(i)).intValue() - this.mixValue))));
            path.lineTo(f2, abs2);
            this.mPathShader.lineTo(f2, abs2);
            if (i == this.xValue.size() - 1) {
                this.mPathShader.lineTo(f2, (float) this.yOri);
                this.mPathShader.lineTo((float) this.xOri, (float) this.yOri);
                this.mPathShader.close();
            }
        }
        canvas.drawPath(path, this.linePaint);
        this.mPaintShader.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, (float) getHeight(), this.shadeColors, (float[]) null, Shader.TileMode.CLAMP));
        canvas.drawPath(this.mPathShader, this.mPaintShader);
    }

    private void drawXY(Canvas canvas) {
        this.xyPaint.setStyle(Paint.Style.STROKE);
        this.xyTextPaint.setColor(this.textColor);
        this.xyTextPaint.setTextSize((float) dpToPx(13));
        this.xyTextPaint.setTypeface(this.tf);
        for (int i = 0; i < this.xValue.size(); i++) {
            float f = this.xInit + ((float) (this.interval * i));
            if (f >= ((float) this.xOri)) {
                String str = this.mix + "";
                String str2 = this.max + "";
                if (i == 0) {
                    canvas.drawText(str, (float) this.xOri, (float) (this.yOri + this.xylinewidth + dpToPx(10)), this.xyTextPaint);
                } else if (i == this.xValue.size() - 1) {
                    canvas.drawText(str2, f - ((float) dpToPx(25)), (float) (this.yOri + this.xylinewidth + dpToPx(10)), this.xyTextPaint);
                }
            }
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

    public void setValue(Map<String, Integer> map, List<String> list, List<Integer> list2, int i, int i2, int i3, int i4, int i5) {
        this.value = map;
        this.xValue = list;
        this.yValue = list2;
        this.index = i;
        this.mix = i2;
        this.max = i3;
        this.standard1 = i4;
        this.standard2 = i5;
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
}
