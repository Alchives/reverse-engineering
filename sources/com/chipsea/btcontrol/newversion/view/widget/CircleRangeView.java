package com.chipsea.btcontrol.newversion.view.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import androidx.core.content.ContextCompat;
import com.chipsea.btcontrol.newversion.utils.AngleUtils;
import com.leaone.btcontrol.main.R;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class CircleRangeView extends View {
    private static final String TAG = "CircleRangeView";
    private int borderColor;
    private int borderSize;
    private String currentValue;
    private int cursorColor;
    private float endSarte;
    private float endSweep;
    private List<String> extraList;
    private int extraTextColor;
    private int extraTextSize;
    private float fristSweep;
    private int index;
    private boolean isAnimFinish;
    private float mAngleWhenAnim;
    private int mBackgroundColor;
    private int mCalibrationWidth;
    private float mCenterX;
    private float mCenterY;
    private float mLength1;
    private int mPadding;
    private Paint mPaint;
    private Path mPath;
    private int mRadius;
    private RectF mRectFCalibrationFArc;
    private RectF mRectFProgressArc;
    private Rect mRectText;
    private int mSection;
    private int mSparkleWidth;
    private int mStartAngle;
    private int mSweepAngle;
    private String max;
    private float midleSarte;
    private float midleSweep;
    private String mix;
    private List<String> rangeColorArray;
    private List<String> rangeTextArray;
    private int rangeTextSize;
    private int rangeUnitTextSize;
    private List<String> rangeValueArray;
    private Typeface tf;
    private Typeface tf_num;
    private String unit;
    private float useAngles;
    private List<String> values;
    private String weight;

    public CircleRangeView(Context context) {
        this(context, null);
    }

    public CircleRangeView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public CircleRangeView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mStartAngle = 140;
        this.mSweepAngle = 260;
        this.borderColor = ContextCompat.getColor(getContext(), R.color.wdiget_circlerange_border_color);
        this.cursorColor = ContextCompat.getColor(getContext(), R.color.wdiget_circlerange_cursor_color);
        this.extraTextColor = ContextCompat.getColor(getContext(), R.color.widget_circlerange_extra_color);
        this.rangeTextSize = sp2px(50);
        this.rangeUnitTextSize = sp2px(14);
        this.extraTextSize = sp2px(12);
        this.borderSize = dp2px(5);
        this.mSection = 0;
        this.extraList = new ArrayList();
        this.values = new ArrayList();
        this.isAnimFinish = true;
        this.midleSarte = 218.17276f;
        this.midleSweep = 103.6648f;
        this.fristSweep = 78.17276f;
        this.endSarte = 321.83755f;
        this.endSweep = 77.35498f;
        this.mix = "";
        this.max = "";
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.CircleRangeView);
        List<String> angle = AngleUtils.getAngle();
        this.rangeColorArray = AngleUtils.getCorlor(angle);
        this.rangeValueArray = angle;
        this.rangeTextArray = angle;
        this.borderColor = obtainStyledAttributes.getColor(R.styleable.CircleRangeView_borderColor, this.borderColor);
        this.cursorColor = obtainStyledAttributes.getColor(R.styleable.CircleRangeView_cursorColor, this.cursorColor);
        this.extraTextColor = obtainStyledAttributes.getColor(R.styleable.CircleRangeView_extraTextColor, this.extraTextColor);
        this.rangeTextSize = obtainStyledAttributes.getDimensionPixelSize(R.styleable.CircleRangeView_rangeTextSize, this.rangeTextSize);
        this.extraTextSize = obtainStyledAttributes.getDimensionPixelSize(R.styleable.CircleRangeView_extraTextSize, this.extraTextSize);
        obtainStyledAttributes.recycle();
        List<String> list = this.rangeColorArray;
        if (list == null || this.rangeValueArray == null || this.rangeTextArray == null) {
            throw new IllegalArgumentException("CircleRangeView : rangeColorArray、 rangeValueArray、rangeTextArray  must be not null ");
        } else if (list.size() == this.rangeValueArray.size() && this.rangeColorArray.size() == this.rangeTextArray.size() && this.rangeValueArray.size() == this.rangeTextArray.size()) {
            this.mSection = this.rangeColorArray.size();
            this.mSparkleWidth = dp2px(10);
            this.mCalibrationWidth = dp2px(10);
            Paint paint = new Paint();
            this.mPaint = paint;
            paint.setAntiAlias(true);
            this.mPaint.setStrokeCap(Paint.Cap.ROUND);
            this.mRectFProgressArc = new RectF();
            this.mRectFCalibrationFArc = new RectF();
            this.mRectText = new Rect();
            this.mBackgroundColor = 17170445;
            this.tf = Typeface.createFromAsset(context.getAssets(), "fonts/DINCond-Medium.otf");
            this.tf_num = Typeface.createFromAsset(context.getAssets(), "fonts/DINCond-Black.otf");
            this.mPath = new Path();
        } else {
            throw new IllegalArgumentException("arrays must be equal length");
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int max = Math.max(Math.max(getPaddingLeft(), getPaddingTop()), Math.max(getPaddingRight(), getPaddingBottom()));
        this.mPadding = max;
        setPadding(max, max, max, max);
        this.mLength1 = ((float) this.mPadding) + (((float) this.mSparkleWidth) / 2.0f) + ((float) dp2px(12));
        int resolveSize = resolveSize(dp2px(220), i);
        this.mRadius = (resolveSize - (this.mPadding * 2)) / 2;
        setMeasuredDimension(resolveSize, resolveSize - dp2px(30));
        float measuredWidth = ((float) getMeasuredWidth()) / 2.0f;
        this.mCenterY = measuredWidth;
        this.mCenterX = measuredWidth;
        RectF rectF = this.mRectFProgressArc;
        int i3 = this.mPadding;
        int i4 = this.mSparkleWidth;
        rectF.set(((float) i3) + (((float) i4) / 2.0f), ((float) i3) + (((float) i4) / 2.0f), ((float) (getMeasuredWidth() - this.mPadding)) - (((float) this.mSparkleWidth) / 2.0f), ((float) (getMeasuredWidth() - this.mPadding)) - (((float) this.mSparkleWidth) / 2.0f));
        RectF rectF2 = this.mRectFCalibrationFArc;
        float f = this.mLength1;
        int i5 = this.mCalibrationWidth;
        rectF2.set((((float) i5) / 2.0f) + f, f + (((float) i5) / 2.0f), (((float) getMeasuredWidth()) - this.mLength1) - (((float) this.mCalibrationWidth) / 2.0f), (((float) getMeasuredWidth()) - this.mLength1) - (((float) this.mCalibrationWidth) / 2.0f));
        this.mPaint.setTextSize((float) sp2px(10));
        this.mPaint.getTextBounds("0", 0, 1, this.mRectText);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.drawColor(ContextCompat.getColor(getContext(), this.mBackgroundColor));
        this.mPaint.setStrokeCap(Paint.Cap.ROUND);
        this.mPaint.setStyle(Paint.Style.STROKE);
        this.mPaint.setStrokeWidth((float) this.mCalibrationWidth);
        this.mPaint.setAlpha(80);
        this.mPaint.setColor(this.borderColor);
        canvas.drawArc(this.mRectFProgressArc, (float) (this.mStartAngle + 1), (float) (this.mSweepAngle - 2), false, this.mPaint);
        this.mPaint.setAlpha(255);
        this.mPaint.setColor(-1);
        this.mPaint.setAlpha(255);
        this.mPaint.setStyle(Paint.Style.FILL);
        canvas.save();
        this.useAngles = calculateAngleWithValue1(this.currentValue, this.values);
        if (((double) Float.valueOf(this.currentValue).floatValue()) <= 18.5d) {
            canvas.rotate(-(((this.midleSweep / 2.0f) + this.fristSweep) - this.useAngles), this.mCenterX, this.mCenterY);
        } else if (((double) Float.valueOf(this.currentValue).floatValue()) <= 18.5d || ((double) Float.valueOf(this.currentValue).floatValue()) > 23.9d) {
            canvas.rotate((this.midleSweep / 2.0f) + this.useAngles, this.mCenterX, this.mCenterY);
        } else {
            float f = this.useAngles;
            float f2 = this.midleSweep;
            if (f <= f2 / 2.0f) {
                float f3 = this.fristSweep;
                canvas.rotate(-(((f2 / 2.0f) + f3) - (f3 + f)), this.mCenterX, this.mCenterY);
            } else {
                canvas.rotate(f - (f2 / 2.0f), this.mCenterX, this.mCenterY);
            }
        }
        this.mPath.reset();
        this.mPath.moveTo(this.mCenterX, (float) (this.mSparkleWidth * 2));
        this.mPath.rLineTo((float) (-dp2px(2)), (float) dp2px(11));
        this.mPath.rLineTo((float) dp2px(6), -2.0f);
        this.mPath.close();
        canvas.drawPath(this.mPath, this.mPaint);
        this.mPaint.setStrokeWidth((float) dp2px(4));
        this.mPaint.setStrokeCap(Paint.Cap.SQUARE);
        this.mPaint.setStyle(Paint.Style.STROKE);
        float dp2px = ((float) dp2px(1)) + this.mCenterX;
        int i = this.mCalibrationWidth;
        canvas.drawLine(dp2px, (float) (i * 3), this.mCenterX + 4.0f, (float) ((i * 3) + 12), this.mPaint);
        canvas.restore();
        this.mPaint.setStyle(Paint.Style.FILL);
        float[] coordinatePoint = getCoordinatePoint((float) (this.mRadius - (this.mSparkleWidth * 2)), this.endSarte);
        float f4 = coordinatePoint[0];
        float f5 = coordinatePoint[1];
        this.mPaint.setAlpha(160);
        this.mPaint.setColor(this.extraTextColor);
        this.mPaint.setTextSize((float) this.extraTextSize);
        this.mPaint.setTypeface(this.tf);
        String str = this.max;
        int i2 = this.extraTextSize;
        canvas.drawText(str, f4 + ((float) i2) + ((float) i2), f5 - ((float) i2), this.mPaint);
        float[] coordinatePoint2 = getCoordinatePoint((float) (this.mRadius - (this.mSparkleWidth * 2)), this.midleSarte);
        float f6 = coordinatePoint2[0];
        float f7 = coordinatePoint2[1];
        this.mPaint.setAlpha(160);
        this.mPaint.setColor(this.extraTextColor);
        this.mPaint.setTextSize((float) this.extraTextSize);
        this.mPaint.setTypeface(this.tf);
        String str2 = this.mix;
        int i3 = this.extraTextSize;
        canvas.drawText(str2, (f6 - ((float) i3)) - ((float) i3), f7 - ((float) i3), this.mPaint);
        this.mPaint.setStrokeCap(Paint.Cap.SQUARE);
        this.mPaint.setStyle(Paint.Style.STROKE);
        this.mPaint.setStrokeWidth((float) this.mCalibrationWidth);
        this.mPaint.setAlpha(80);
        this.mPaint.setColor(-1);
        canvas.drawArc(this.mRectFProgressArc, this.midleSarte, this.midleSweep, false, this.mPaint);
        this.mPaint.setStrokeCap(Paint.Cap.ROUND);
        this.mPaint.setStyle(Paint.Style.FILL);
        this.mPaint.setShader(null);
        this.mPaint.setAlpha(255);
        if (this.rangeColorArray != null && this.rangeValueArray != null && this.rangeTextArray != null && !TextUtils.isEmpty(this.currentValue)) {
            this.mPaint.setColor(Color.parseColor("#ffffff"));
            this.mPaint.setTextAlign(Paint.Align.CENTER);
            this.mPaint.setTextSize((float) this.rangeTextSize);
            this.mPaint.setTypeface(this.tf_num);
            canvas.drawText(this.weight, this.mCenterX, this.mCenterY + ((float) dp2px(5)), this.mPaint);
            this.mPaint.setTextSize((float) this.rangeUnitTextSize);
            this.mPaint.setTypeface(this.tf);
            canvas.drawText(this.unit, this.mCenterX, this.mCenterY + ((float) (this.rangeTextSize / 2)), this.mPaint);
        }
    }

    private int dp2px(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, Resources.getSystem().getDisplayMetrics());
    }

    private int sp2px(int i) {
        return (int) TypedValue.applyDimension(2, (float) i, Resources.getSystem().getDisplayMetrics());
    }

    private float[] getCoordinatePoint(float f, float f2) {
        float[] fArr = new float[2];
        double radians = Math.toRadians((double) f2);
        if (f2 < 90.0f) {
            double d = (double) f;
            fArr[0] = (float) (((double) this.mCenterX) + (Math.cos(radians) * d));
            fArr[1] = (float) (((double) this.mCenterY) + (Math.sin(radians) * d));
        } else {
            int i = (f2 > 90.0f ? 1 : (f2 == 90.0f ? 0 : -1));
            if (i == 0) {
                fArr[0] = this.mCenterX;
                fArr[1] = this.mCenterY + f;
            } else if (i <= 0 || f2 >= 180.0f) {
                int i2 = (f2 > 180.0f ? 1 : (f2 == 180.0f ? 0 : -1));
                if (i2 == 0) {
                    fArr[0] = this.mCenterX - f;
                    fArr[1] = this.mCenterY;
                } else if (i2 > 0 && f2 < 270.0f) {
                    double d2 = (((double) (f2 - 180.0f)) * 3.141592653589793d) / 180.0d;
                    double d3 = (double) f;
                    fArr[0] = (float) (((double) this.mCenterX) - (Math.cos(d2) * d3));
                    fArr[1] = (float) (((double) this.mCenterY) - (Math.sin(d2) * d3));
                } else if (f2 == 270.0f) {
                    fArr[0] = this.mCenterX;
                    fArr[1] = this.mCenterY - f;
                } else {
                    double d4 = (((double) (360.0f - f2)) * 3.141592653589793d) / 180.0d;
                    double d5 = (double) f;
                    fArr[0] = (float) (((double) this.mCenterX) + (Math.cos(d4) * d5));
                    fArr[1] = (float) (((double) this.mCenterY) - (Math.sin(d4) * d5));
                }
            } else {
                double d6 = (((double) (180.0f - f2)) * 3.141592653589793d) / 180.0d;
                double d7 = (double) f;
                fArr[0] = (float) (((double) this.mCenterX) - (Math.cos(d6) * d7));
                fArr[1] = (float) (((double) this.mCenterY) + (Math.sin(d6) * d7));
            }
        }
        return fArr;
    }

    private float calculateAngleWithValue1(String str, List<String> list) {
        float f;
        int size;
        int i = 0;
        while (true) {
            if (i >= list.size()) {
                i = -1;
                break;
            } else if (list.get(i).equals(str)) {
                break;
            } else {
                i++;
            }
        }
        int i2 = this.index;
        if (i2 == 1) {
            f = this.fristSweep * 1.0f;
            size = list.size();
        } else if (i2 == 2) {
            f = this.midleSweep * 1.0f;
            size = list.size();
        } else {
            f = this.endSweep * 1.0f;
            size = list.size();
        }
        float f2 = f / ((float) size);
        if (i == -1) {
            return 0.0f;
        }
        return i == 0 ? f2 / 2.0f : (((float) i) * f2) + (f2 / 2.0f);
    }

    public void setValueWithAnim(String str, List<String> list, int i, String str2, String str3, String str4, String str5) {
        ValueAnimator valueAnimator;
        this.currentValue = str;
        this.values = list;
        this.index = i;
        this.weight = str2;
        this.unit = str3;
        this.mix = str4;
        this.max = str5;
        float calculateAngleWithValue1 = calculateAngleWithValue1(str, list);
        if (i == 1) {
            int i2 = this.mStartAngle;
            valueAnimator = ValueAnimator.ofFloat((float) i2, ((float) i2) + calculateAngleWithValue1);
        } else if (i == 2) {
            valueAnimator = ValueAnimator.ofFloat((float) this.mStartAngle, this.midleSarte + calculateAngleWithValue1);
        } else {
            valueAnimator = ValueAnimator.ofFloat((float) this.mStartAngle, this.endSarte + calculateAngleWithValue1);
        }
        valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.chipsea.btcontrol.newversion.view.widget.CircleRangeView.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator2) {
                CircleRangeView.this.mAngleWhenAnim = ((Float) valueAnimator2.getAnimatedValue()).floatValue();
                CircleRangeView.this.postInvalidate();
            }
        });
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.setDuration(1500L).playTogether(valueAnimator);
        animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.chipsea.btcontrol.newversion.view.widget.CircleRangeView.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                super.onAnimationStart(animator);
                CircleRangeView.this.isAnimFinish = false;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                super.onAnimationEnd(animator);
                CircleRangeView.this.isAnimFinish = true;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                super.onAnimationCancel(animator);
                CircleRangeView.this.isAnimFinish = true;
            }
        });
        animatorSet.start();
    }
}
