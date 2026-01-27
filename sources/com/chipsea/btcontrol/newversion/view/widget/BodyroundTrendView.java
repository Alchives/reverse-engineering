package com.chipsea.btcontrol.newversion.view.widget;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import android.graphics.Shader;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.widget.Scroller;
import com.chipsea.btcontrol.newversion.intface.DataSelectCallback;
import com.chipsea.btcontrol.newversion.utils.PointUtil;
import com.chipsea.btcontrol.newversion.utils.Utili;
import com.chipsea.btlib.util.LogUtil;
import com.leaone.btcontrol.main.R;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class BodyroundTrendView extends View {
    public static final float MAX_SCALE = 1.05f;
    public static final float MIN_SCALE = 0.95f;
    private static final int MOVE = 1;
    private static final int NONE = 0;
    private static final int POINT = 10;
    private static final int RADIUS = 3;
    private static final int TE_SHU_POINT = 7;
    private static final int ZOOM = 2;
    public static final int ZOOM_MIN_DISTANCE = 10;
    private double afterLength;
    private int basePadding;
    private double beforeLength;
    private int bgColor;
    private Paint bgPaint;
    private Paint bigcirclePaint;
    private float centerx;
    private Paint circlePaint;
    private RectF contentArea;
    private DataSelectCallback dataSelectCallback;
    private ArrayList<PointUtil> datas;
    private float defaultValueSize;
    private float defaultXySize;
    private float firstX;
    private float firstY;
    private int havePoint;
    private boolean isFrist;
    private boolean isMinimumLevel;
    private boolean isZoom;
    private float lastX;
    float lastXRight;
    private float lastY;
    private Paint linePaint;
    private float maxOffsetX;
    private float maxRealBetween;
    float maxScale;
    private int maxVelocity;
    private PointUtil maxY;
    private float minRealBetween;
    private PointUtil minY;
    private int mode;
    private float offsetX;
    public View.OnTouchListener onTouchListener;
    float orientationX;
    float orientationY;
    private Paint paints;
    private Path path;
    private int postion;
    private int radius;
    private float realBetween;
    private float realHeight;
    private Scroller scroller;
    private float startOffset;
    private float textHeight;
    private Paint textPaint;
    private float textWidth;
    private RectF validArea;
    private Paint valuePaint;
    private VelocityTracker velocityTracker;
    private RectF xArea;
    private RectF yArea;
    private double zoomScale;

    public void setData(ArrayList<PointUtil> arrayList, int i, boolean z, int i2, DataSelectCallback dataSelectCallback) {
        this.datas = arrayList;
        this.bgColor = i;
        this.isFrist = z;
        this.dataSelectCallback = dataSelectCallback;
        this.postion = i2;
        calYMaxMin(getMaxYPoint());
        calcAreas();
        refrshBetween();
        calcDataXY();
        calcMaxOffset();
        float f = this.realBetween;
        this.offsetX = ((-this.maxOffsetX) + (((float) (arrayList.size() - this.postion)) * f)) - f;
        LogUtil.i("ContentValues", "++setData++offsetX+" + this.offsetX + "++postion++" + this.postion);
        invalidate();
    }

    public List<PointUtil> getMaxYPoint() {
        ArrayList arrayList = new ArrayList();
        PointUtil clone = this.datas.get(0).clone();
        PointUtil clone2 = this.datas.get(0).clone();
        for (int i = 1; i < this.datas.size(); i++) {
            if (clone.getValue() > this.datas.get(i).getValue()) {
                clone = this.datas.get(i).clone();
            } else if (clone2.getValue() < this.datas.get(i).getValue()) {
                clone2 = this.datas.get(i).clone();
            }
        }
        arrayList.add(clone);
        arrayList.add(clone2);
        return arrayList;
    }

    private void calYMaxMin(List<PointUtil> list) {
        PointUtil pointUtil = list.get(0);
        PointUtil pointUtil2 = list.get(1);
        float abs = Math.abs(pointUtil2.getValue() - pointUtil.getValue());
        if (abs == 0.0f) {
            pointUtil2.setValue(pointUtil2.getValue() + 5.0f);
            this.maxY = pointUtil2;
            pointUtil.setValue(pointUtil.getValue() - 5.0f);
            this.minY = pointUtil;
            return;
        }
        pointUtil2.setValue(pointUtil2.getValue() + abs);
        this.maxY = pointUtil2;
        pointUtil.setValue(pointUtil.getValue() - abs);
        this.minY = pointUtil;
    }

    public BodyroundTrendView(Context context) {
        this(context, null);
    }

    public BodyroundTrendView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public BodyroundTrendView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.basePadding = 4;
        this.defaultXySize = 8.0f;
        this.defaultValueSize = 12.0f;
        this.postion = 0;
        this.isFrist = false;
        this.isZoom = false;
        this.isMinimumLevel = false;
        this.onTouchListener = new View.OnTouchListener() { // from class: com.chipsea.btcontrol.newversion.view.widget.BodyroundTrendView.1
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 1) {
                    BodyroundTrendView.this.getParent().requestDisallowInterceptTouchEvent(false);
                } else if (BodyroundTrendView.this.maxOffsetX > 0.0f) {
                    BodyroundTrendView.this.getParent().requestDisallowInterceptTouchEvent(true);
                }
                return false;
            }
        };
        this.paints = new Paint();
        this.path = new Path();
        this.lastXRight = 0.0f;
        this.mode = 0;
        this.beforeLength = 0.0d;
        this.afterLength = 0.0d;
        this.basePadding = Utili.dip2px((float) this.basePadding);
        this.radius = (int) (Resources.getSystem().getDisplayMetrics().density * 3.0f);
        this.scroller = new Scroller(context);
        Paint paint = new Paint(1);
        this.textPaint = paint;
        paint.setTextSize(Utili.size2sp(this.defaultXySize, getContext()));
        this.textPaint.setColor(Color.parseColor("#ffffff"));
        Paint paint2 = new Paint(1);
        this.valuePaint = paint2;
        paint2.setTextSize(Utili.size2sp(this.defaultValueSize, getContext()));
        this.valuePaint.setColor(Color.parseColor("#ffffff"));
        Paint paint3 = new Paint(1);
        this.linePaint = paint3;
        paint3.setColor(Color.parseColor("#ffffff"));
        this.linePaint.setStrokeWidth(Utili.size2sp(0.2f, getContext()));
        Paint paint4 = new Paint();
        this.circlePaint = paint4;
        paint4.setAntiAlias(true);
        this.circlePaint.setStyle(Paint.Style.STROKE);
        this.circlePaint.setColor(Color.parseColor("#ffffff"));
        this.circlePaint.setStrokeWidth((float) (((double) Resources.getSystem().getDisplayMetrics().density) * 1.5d));
        Paint paint5 = new Paint();
        this.bigcirclePaint = paint5;
        paint5.setAntiAlias(true);
        this.bigcirclePaint.setStyle(Paint.Style.STROKE);
        this.bigcirclePaint.setColor(Color.parseColor("#ffffff"));
        this.bigcirclePaint.setStrokeWidth(Resources.getSystem().getDisplayMetrics().density * 6.0f);
        Paint paint6 = new Paint();
        this.bgPaint = paint6;
        paint6.setAntiAlias(true);
        this.bgPaint.setColor(Color.parseColor("#00000000"));
        this.bgPaint.setStyle(Paint.Style.FILL_AND_STROKE);
        this.bgPaint.setStrokeWidth(Resources.getSystem().getDisplayMetrics().density);
        setOnTouchListener(this.onTouchListener);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        Log.i("TrendView", "onSizeChanged: 调用");
        ArrayList<PointUtil> arrayList = this.datas;
        if (arrayList != null && !arrayList.isEmpty()) {
            calcAreas();
            refrshBetween();
            calcDataXY();
            calcMaxOffset();
            float f = this.realBetween;
            this.offsetX = ((-this.maxOffsetX) + (((float) (this.datas.size() - this.postion)) * f)) - f;
            LogUtil.i("ContentValues", "++onSizeChanged++offsetX+" + this.offsetX + "++postion++" + this.postion);
            this.startOffset = -this.maxOffsetX;
            invalidate();
        }
    }

    private void calcAreas() {
        this.textWidth = this.textPaint.measureText("10-21");
        this.textHeight = Utili.getTextHeight(this.textPaint);
        this.validArea = new RectF((float) (getPaddingLeft() + this.basePadding), (float) (getPaddingTop() + (this.basePadding * 2)), (float) (getMeasuredWidth() - getPaddingRight()), (float) (getMeasuredHeight() - getPaddingBottom()));
        this.xArea = new RectF(this.validArea.left, (this.validArea.bottom - this.textHeight) - ((float) (this.basePadding * 5)), this.validArea.right - ((float) (this.basePadding * 2)), this.validArea.bottom);
        this.yArea = new RectF(this.validArea.left, this.validArea.top, this.validArea.left + this.textWidth + ((float) this.basePadding), this.xArea.top);
        this.contentArea = new RectF(this.yArea.left, this.yArea.top, this.xArea.right, this.xArea.top);
    }

    public void refrshBetween() {
        if (!this.datas.isEmpty()) {
            float width = (this.contentArea.width() - ((float) (this.radius * 2))) / 6.0f;
            this.maxRealBetween = width;
            this.realBetween = width;
            this.maxOffsetX = 0.0f;
            int size = this.datas.size();
            if (size > 7) {
                this.minRealBetween = (this.contentArea.width() - ((float) (this.radius * 2))) / ((float) (size - 1));
            }
            this.realHeight = this.yArea.height() - this.textHeight;
            this.maxScale = this.maxRealBetween / this.minRealBetween;
        }
    }

    private void calcDataXY() {
        ArrayList<PointUtil> arrayList = this.datas;
        if (!(arrayList == null || arrayList.isEmpty())) {
            for (int i = 0; i < this.datas.size(); i++) {
                this.datas.get(i).setXY(new PointF(getXCalAxle(this.datas.get(i).getPositon()), getYCalAxle(this.datas.get(i).getValue())));
            }
        }
    }

    public void calcMaxOffset() {
        float xCalAxle = getXCalAxle(this.datas.size() - 1) - (((this.contentArea.width() - this.contentArea.left) + ((float) (this.radius * 2))) / 2.0f);
        if (xCalAxle < 0.0f) {
            xCalAxle = 0.0f;
        }
        this.maxOffsetX = xCalAxle;
        Log.i("maxOffsetX", "maxOffsetX:" + this.maxOffsetX);
    }

    private double getMiddleX(MotionEvent motionEvent) {
        return (double) ((((motionEvent.getX(0) + motionEvent.getX(1)) / 2.0f) - this.offsetX) - this.contentArea.left);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        ArrayList<PointUtil> arrayList = this.datas;
        if (arrayList != null && !arrayList.isEmpty()) {
            canvas.save();
            canvas.clipRect(this.xArea.left, this.xArea.top, this.xArea.right, this.xArea.bottom + 1.0f);
            canvas.translate(this.offsetX, 0.0f);
            drawXAxle(canvas);
            canvas.restore();
            canvas.save();
            canvas.clipRect(this.contentArea.left, this.contentArea.top, this.contentArea.right, this.contentArea.bottom);
            canvas.translate(this.offsetX, 0.0f);
            drawData(canvas);
            canvas.restore();
            Log.i("ContentValues", "+++onDraw执行完毕+++");
        }
    }

    private void drawData(Canvas canvas) {
        ArrayList<PointUtil> arrayList = this.datas;
        if (!(arrayList == null || arrayList.isEmpty())) {
            this.bgPaint.setColor(getResources().getColor(this.bgColor));
            drawLineAndShade(canvas);
            for (int i = 0; i < this.datas.size(); i++) {
                float f = this.datas.get(i).getXY().x;
                float f2 = this.datas.get(i).getXY().y;
                if (i == 0) {
                    f = f + ((float) this.radius) + Resources.getSystem().getDisplayMetrics().density;
                }
                if (this.havePoint <= 10) {
                    if (i == this.postion) {
                        canvas.drawCircle(f, f2, (float) (this.radius * 2), this.bgPaint);
                        canvas.drawCircle(f, f2, (float) (this.radius * 2), this.bigcirclePaint);
                        DataSelectCallback dataSelectCallback = this.dataSelectCallback;
                        if (dataSelectCallback != null) {
                            dataSelectCallback.getData(i);
                        }
                    } else {
                        canvas.drawCircle(f, f2, (float) this.radius, this.bgPaint);
                        canvas.drawCircle(f, f2, (float) this.radius, this.circlePaint);
                    }
                }
            }
            this.textPaint.setTextAlign(Paint.Align.RIGHT);
        }
    }

    public void drawValueText(Canvas canvas) {
        for (int i = 0; i < this.datas.size(); i++) {
            String str = this.datas.get(i).getValue() + "";
            if (i == 0) {
                this.valuePaint.setTextAlign(this.datas.size() <= 7 ? Paint.Align.CENTER : Paint.Align.LEFT);
            } else if (i == this.datas.size() - 1) {
                this.valuePaint.setTextAlign(this.datas.size() <= 7 ? Paint.Align.CENTER : Paint.Align.RIGHT);
            } else {
                this.valuePaint.setTextAlign(Paint.Align.CENTER);
            }
            canvas.drawText(str, this.datas.get(i).getXY().x, this.datas.get(i).getXY().y - Utili.size2sp(10.0f, getContext()), this.valuePaint);
        }
    }

    public void drawLineAndShade(Canvas canvas) {
        this.path.reset();
        LogUtil.i("ContentValues", "++++datas.size():++" + this.datas.size());
        for (int i = 0; i < this.datas.size(); i++) {
            if (this.havePoint > 10) {
                PointUtil pointUtil = this.datas.get(i);
                this.path.cubicTo((pointUtil.getXY().x + this.datas.get(i).getXY().x) / 2.0f, this.contentArea.bottom - ((this.contentArea.bottom - pointUtil.getXY().y) * pointUtil.getPercent()), (pointUtil.getXY().x + this.datas.get(i).getXY().x) / 2.0f, this.datas.get(i).getXY().y, this.datas.get(i).getXY().x, this.datas.get(i).getXY().y);
            }
            if (i < this.datas.size() - 1) {
                int i2 = i + 1;
                canvas.drawLine(this.datas.get(i).getXY().x + ((float) this.radius), this.datas.get(i).getXY().y, this.datas.get(i2).getXY().x + ((float) this.radius), this.datas.get(i2).getXY().y, this.circlePaint);
            }
        }
        Path path = this.path;
        ArrayList<PointUtil> arrayList = this.datas;
        path.lineTo(arrayList.get(arrayList.size() - 1).getXY().x, this.contentArea.bottom);
        this.path.lineTo(this.datas.get(0).getXY().x, this.contentArea.bottom);
        this.path.close();
        this.paints.setShader(buildPaintColor());
        this.path.reset();
    }

    private LinearGradient buildPaintColor() {
        return new LinearGradient(this.contentArea.left, this.contentArea.top, this.contentArea.left, this.contentArea.bottom, new int[]{getContext().getResources().getColor(R.color.white), getContext().getResources().getColor(R.color.transparent)}, (float[]) null, Shader.TileMode.CLAMP);
    }

    private void drawXAxle(Canvas canvas) {
        float f;
        float f2;
        float f3;
        this.lastXRight = 0.0f;
        for (int i = 0; i < this.datas.size(); i++) {
            String str = this.datas.get(i).getxText();
            if (!TextUtils.isEmpty(str)) {
                if (i == 0) {
                    this.textPaint.setTextAlign(this.datas.size() <= 7 ? Paint.Align.CENTER : Paint.Align.LEFT);
                    f = this.datas.get(i).getXY().x;
                } else {
                    if (i == this.datas.size() - 1) {
                        this.textPaint.setTextAlign(this.datas.size() <= 7 ? Paint.Align.CENTER : Paint.Align.RIGHT);
                        f3 = this.datas.get(i).getXY().x;
                        f2 = this.textWidth;
                    } else {
                        this.textPaint.setTextAlign(Paint.Align.CENTER);
                        f3 = this.datas.get(i).getXY().x;
                        f2 = this.textWidth / 2.0f;
                    }
                    f = f3 - f2;
                }
                if (f >= this.lastXRight) {
                    canvas.drawText(str, this.datas.get(i).getXY().x, this.xArea.bottom, this.textPaint);
                    this.lastXRight = f + (this.textWidth * 2.0f);
                }
            }
        }
    }

    public float getYCalAxle(float f) {
        float value = this.yArea.top + (this.textHeight / 2.0f) + (this.realHeight * ((this.maxY.getValue() - f) / (this.maxY.getValue() - this.minY.getValue())));
        return value >= (this.xArea.top - ((float) this.radius)) - Resources.getSystem().getDisplayMetrics().density ? (this.xArea.top - ((float) this.radius)) - Resources.getSystem().getDisplayMetrics().density : value;
    }

    public float getXCalAxle(int i) {
        float f;
        float f2;
        if (this.datas.size() <= 7) {
            f = this.contentArea.left + (((this.contentArea.width() - ((float) (this.radius * 2))) - (((float) (this.datas.size() - 1)) * this.maxRealBetween)) / 2.0f);
            f2 = this.realBetween;
        } else {
            f = this.contentArea.left;
            f2 = this.realBetween;
        }
        return f + (f2 * ((float) i));
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        ArrayList<PointUtil> arrayList = this.datas;
        if (arrayList == null || arrayList.isEmpty()) {
            recycleVelocityTracker();
            return false;
        }
        Log.i("MotionEvent", motionEvent.getActionMasked() + "");
        Log.i("MotionEvent", "offsetX---->" + this.offsetX);
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked == 2) {
                    int i = this.mode;
                    float f = 0.0f;
                    if (i == 2) {
                        double distance = getDistance(motionEvent);
                        this.afterLength = distance;
                        if (Math.abs(distance - this.beforeLength) >= ((double) (getResources().getDisplayMetrics().density * 10.0f)) && this.datas.size() > 7) {
                            double d = this.afterLength;
                            double d2 = d / this.beforeLength;
                            this.zoomScale = d2;
                            float f2 = d2 < 1.0d ? 0.95f : 1.05f;
                            float f3 = this.realBetween;
                            float f4 = this.minRealBetween;
                            if (f3 < this.maxScale * f4 || f2 <= 1.0f) {
                                float f5 = f3 * f2;
                                this.realBetween = f5;
                                if (f5 > f4) {
                                    f4 = f5;
                                }
                                this.realBetween = f4;
                                float f6 = this.maxRealBetween;
                                if (f4 >= f6) {
                                    f4 = f6;
                                }
                                this.realBetween = f4;
                                calcMaxOffset();
                                calcDataXY();
                                double middleX = getMiddleX(motionEvent);
                                float f7 = (float) (((double) this.offsetX) - ((((double) f2) * middleX) - middleX));
                                this.offsetX = f7;
                                float f8 = Math.abs(f7) >= Math.abs(this.maxOffsetX) ? -this.maxOffsetX : this.offsetX;
                                this.offsetX = f8;
                                if (f8 <= 0.0f) {
                                    f = f8;
                                }
                                this.offsetX = f;
                                float width = ((this.contentArea.width() - this.contentArea.left) + ((float) (this.radius * 2))) / 2.0f;
                                this.centerx = width;
                                if (this.isFrist) {
                                    this.havePoint = (int) (width / this.realBetween);
                                } else {
                                    this.havePoint = (int) ((width * 2.0f) / this.realBetween);
                                }
                                LogUtil.i("ContentValues", "+++havePoint+++" + this.havePoint);
                                invalidate();
                                this.beforeLength = this.afterLength;
                            } else {
                                this.beforeLength = d;
                            }
                        }
                    } else if (i == 1 && !this.isMinimumLevel) {
                        if (this.isFrist) {
                            clickAction(motionEvent);
                        }
                        this.orientationX = motionEvent.getX() - this.lastX;
                        this.orientationY = motionEvent.getY() - this.lastY;
                        this.lastX = motionEvent.getX();
                        this.lastY = motionEvent.getY();
                        Log.i("ACTION_MOVE", "orientationX---->" + this.orientationX + " ,orientationY--->" + this.orientationY);
                        this.orientationX = ((double) Math.abs(this.orientationX)) < 1.5d ? 0.0f : this.orientationX;
                        if (((double) Math.abs(this.orientationY)) >= 1.5d) {
                            f = this.orientationY;
                        }
                        this.orientationY = f;
                        onScrollX(this.orientationX, f);
                        this.velocityTracker.addMovement(motionEvent);
                    }
                } else if (actionMasked != 3) {
                    if (actionMasked != 5) {
                        if (actionMasked == 6) {
                            if (this.mode == 1) {
                                int pointerId = motionEvent.getPointerId(0);
                                for (int i2 = 0; i2 < motionEvent.getPointerCount(); i2++) {
                                    if (motionEvent.getPointerId(i2) <= pointerId) {
                                        pointerId = motionEvent.getPointerId(i2);
                                    }
                                }
                                if (motionEvent.getPointerId(motionEvent.getActionIndex()) == pointerId) {
                                    pointerId = motionEvent.getPointerId(motionEvent.getActionIndex() + 1);
                                }
                                this.lastX = motionEvent.getX(motionEvent.findPointerIndex(pointerId));
                                this.lastY = motionEvent.getY(motionEvent.findPointerIndex(pointerId));
                            }
                            this.mode = 0;
                        }
                    } else if (motionEvent.getPointerCount() == 2 && this.datas.size() > 3) {
                        this.isZoom = true;
                        this.mode = 2;
                        this.beforeLength = getDistance(motionEvent);
                        Log.i("ACTION_POINTER_DOWN", "获取初始两点的距离");
                    }
                }
                return super.onTouchEvent(motionEvent);
            }
            if (this.mode == 1) {
                if (Math.abs(motionEvent.getX() - this.firstX) < 20.0f && Math.abs(motionEvent.getY() - this.firstY) < 20.0f) {
                    Log.i("点击", "点击 +　event.getX() -offset " + (motionEvent.getX() - this.offsetX));
                    Log.i("ContentValues", "+event.getX()++" + motionEvent.getX() + "++offsetX+++" + this.offsetX + "++realBetween++" + this.realBetween + "++maxOffsetX+" + this.maxOffsetX + "++startOffset++" + this.startOffset);
                    clickAction(motionEvent);
                }
                this.velocityTracker.addMovement(motionEvent);
                this.velocityTracker.computeCurrentVelocity(1000, (float) this.maxVelocity);
                this.velocityTracker.clear();
                this.lastX = motionEvent.getX();
                this.lastY = motionEvent.getY();
            }
            this.mode = 0;
            return super.onTouchEvent(motionEvent);
        }
        if (motionEvent.getPointerCount() == 1) {
            this.isZoom = false;
            this.mode = 1;
            float x = motionEvent.getX();
            this.lastX = x;
            this.firstX = x;
            float y = motionEvent.getY();
            this.lastY = y;
            this.firstY = y;
            this.scroller.abortAnimation();
            initOrResetVelocityTracker();
            this.velocityTracker.addMovement(motionEvent);
            super.onTouchEvent(motionEvent);
        }
        return true;
    }

    private void clickAction(MotionEvent motionEvent) {
        if (!this.isMinimumLevel && this.mode != 2) {
            this.centerx = ((this.contentArea.width() - this.contentArea.left) + ((float) (this.radius * 2))) / 2.0f;
            float x = motionEvent.getX();
            float f = this.centerx;
            if (x < f) {
                double floor = Math.floor((double) ((f - motionEvent.getX()) / this.realBetween));
                if (floor > 1.0d) {
                    this.offsetX = (float) (((double) this.offsetX) + (((double) this.realBetween) * floor));
                } else {
                    this.offsetX += this.realBetween;
                }
                float f2 = this.offsetX;
                float f3 = this.centerx;
                if (f2 >= f3) {
                    this.offsetX = f3;
                }
            } else {
                double floor2 = Math.floor((double) ((motionEvent.getX() - this.centerx) / this.realBetween));
                if (floor2 > 1.0d) {
                    this.offsetX = (float) (((double) this.offsetX) - (((double) this.realBetween) * floor2));
                } else {
                    this.offsetX -= this.realBetween;
                }
                float f4 = this.offsetX;
                float f5 = this.startOffset;
                if (f4 <= f5) {
                    this.offsetX = f5;
                }
            }
            this.postion = (int) ((this.centerx - this.offsetX) / this.realBetween);
            Log.i("ContentValues", "++postion++" + this.postion);
            invalidate();
            this.isFrist = false;
        }
    }

    private double getDistance(MotionEvent motionEvent) {
        double x = (double) (motionEvent.getX(0) - motionEvent.getX(1));
        double y = (double) (motionEvent.getY(0) - motionEvent.getY(1));
        return Math.sqrt((x * x) + (y * y));
    }

    private void initOrResetVelocityTracker() {
        VelocityTracker velocityTracker = this.velocityTracker;
        if (velocityTracker == null) {
            this.velocityTracker = VelocityTracker.obtain();
        } else {
            velocityTracker.clear();
        }
    }

    private void recycleVelocityTracker() {
        VelocityTracker velocityTracker = this.velocityTracker;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.velocityTracker = null;
        }
    }

    private void onScrollX(float f, float f2) {
        float f3;
        if (this.mode != 2) {
            float f4 = this.offsetX + f;
            this.offsetX = f4;
            if (f4 > ((this.contentArea.width() - this.contentArea.left) + ((float) (this.radius * 2))) / 2.0f) {
                f3 = ((this.contentArea.width() - this.contentArea.left) + ((float) (this.radius * 2))) / 2.0f;
            } else {
                float abs = Math.abs(this.offsetX);
                float f5 = this.maxOffsetX;
                f3 = abs > f5 ? -f5 : this.offsetX;
            }
            this.offsetX = f3;
            Log.i("ContentValues", "+offsetX++" + this.offsetX);
            this.postion = (int) ((this.centerx - this.offsetX) / this.realBetween);
            Log.i("ContentValues", "++postion++" + this.postion);
            invalidate();
        }
    }

    @Override // android.view.View
    public void computeScroll() {
        if (this.scroller.computeScrollOffset()) {
            onScrollX(((float) this.scroller.getCurrX()) - this.lastX, ((float) this.scroller.getCurrY()) - this.lastY);
            this.lastX = (float) this.scroller.getCurrX();
            this.lastY = (float) this.scroller.getCurrY();
            postInvalidate();
        }
    }
}
