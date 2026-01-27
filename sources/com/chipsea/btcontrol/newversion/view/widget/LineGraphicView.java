package com.chipsea.btcontrol.newversion.view.widget;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.WindowManager;
import com.leaone.btcontrol.main.R;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class LineGraphicView extends View {
    private static final int CIRCLE_SIZE = 10;
    private int averageValue;
    private int bheight;
    private int blwidh;
    private int canvasHeight;
    private int canvasWidth;
    private DisplayMetrics dm;
    private boolean isMeasure;
    private Context mContext;
    private Paint mPaint;
    private Point[] mPoints;
    private Linestyle mStyle;
    private int marginBottom;
    private int marginTop;
    private int maxValue;
    private Resources res;
    private int spacingHeight;
    private ArrayList<Integer> xList;
    private ArrayList<String> xRawDatas;
    private ArrayList<Double> yRawData;

    /* loaded from: classes.dex */
    private enum Linestyle {
        Line,
        Curve
    }

    public LineGraphicView(Context context) {
        this(context, null);
    }

    public LineGraphicView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mStyle = Linestyle.Curve;
        this.bheight = 0;
        this.isMeasure = true;
        this.marginTop = 20;
        this.marginBottom = 40;
        this.xList = new ArrayList<>();
        this.mContext = context;
        initView();
    }

    private void initView() {
        this.res = this.mContext.getResources();
        this.mPaint = new Paint(1);
        this.dm = new DisplayMetrics();
        ((WindowManager) this.mContext.getSystemService("window")).getDefaultDisplay().getMetrics(this.dm);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        if (this.isMeasure) {
            this.canvasHeight = getHeight();
            this.canvasWidth = getWidth();
            if (this.bheight == 0) {
                this.bheight = this.canvasHeight - this.marginBottom;
            }
            this.blwidh = dip2px(30.0f);
            this.isMeasure = false;
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        this.mPaint.setColor(this.res.getColor(R.color.activityBackground));
        drawAllXLine(canvas);
        drawAllYLine(canvas);
        this.mPoints = getPoints();
        this.mPaint.setColor(this.res.getColor(R.color.activityBackground));
        this.mPaint.setStrokeWidth((float) dip2px(2.5f));
        this.mPaint.setStyle(Paint.Style.STROKE);
        if (this.mStyle == Linestyle.Curve) {
            drawScrollLine(canvas);
        } else {
            drawLine(canvas);
        }
        this.mPaint.setStyle(Paint.Style.FILL);
        int i = 0;
        while (true) {
            Point[] pointArr = this.mPoints;
            if (i < pointArr.length) {
                canvas.drawCircle((float) pointArr[i].x, (float) this.mPoints[i].y, 5.0f, this.mPaint);
                i++;
            } else {
                return;
            }
        }
    }

    private void drawAllXLine(Canvas canvas) {
        int i = 0;
        while (true) {
            int i2 = this.spacingHeight;
            if (i < i2 + 1) {
                int i3 = this.blwidh;
                int i4 = this.bheight;
                int i5 = this.marginTop;
                canvas.drawLine((float) i3, (float) ((i4 - ((i4 / i2) * i)) + i5), (float) (this.canvasWidth - i3), (float) ((i4 - ((i4 / i2) * i)) + i5), this.mPaint);
                int i6 = this.bheight;
                drawText(String.valueOf(this.averageValue * i), this.blwidh / 2, (i6 - ((i6 / this.spacingHeight) * i)) + this.marginTop, canvas);
                i++;
            } else {
                return;
            }
        }
    }

    private void drawAllYLine(Canvas canvas) {
        for (int i = 0; i < this.yRawData.size(); i++) {
            ArrayList<Integer> arrayList = this.xList;
            int i2 = this.blwidh;
            arrayList.add(Integer.valueOf(i2 + (((this.canvasWidth - i2) / this.yRawData.size()) * i)));
            int i3 = this.blwidh;
            float size = (float) (i3 + (((this.canvasWidth - i3) / this.yRawData.size()) * i));
            float f = (float) this.marginTop;
            int i4 = this.blwidh;
            canvas.drawLine(size, f, (float) (i4 + (((this.canvasWidth - i4) / this.yRawData.size()) * i)), (float) (this.bheight + this.marginTop), this.mPaint);
            int i5 = this.blwidh;
            drawText(this.xRawDatas.get(i), i5 + (((this.canvasWidth - i5) / this.yRawData.size()) * i), this.bheight + dip2px(26.0f), canvas);
        }
    }

    private void drawScrollLine(Canvas canvas) {
        new Point();
        new Point();
        int i = 0;
        while (true) {
            Point[] pointArr = this.mPoints;
            if (i < pointArr.length - 1) {
                Point point = pointArr[i];
                i++;
                Point point2 = pointArr[i];
                int i2 = (point.x + point2.x) / 2;
                Point point3 = new Point();
                Point point4 = new Point();
                point3.y = point.y;
                point3.x = i2;
                point4.y = point2.y;
                point4.x = i2;
                Path path = new Path();
                path.moveTo((float) point.x, (float) point.y);
                path.cubicTo((float) point3.x, (float) point3.y, (float) point4.x, (float) point4.y, (float) point2.x, (float) point2.y);
                canvas.drawPath(path, this.mPaint);
            } else {
                return;
            }
        }
    }

    private void drawLine(Canvas canvas) {
        new Point();
        new Point();
        int i = 0;
        while (true) {
            Point[] pointArr = this.mPoints;
            if (i < pointArr.length - 1) {
                Point point = pointArr[i];
                i++;
                Point point2 = pointArr[i];
                canvas.drawLine((float) point.x, (float) point.y, (float) point2.x, (float) point2.y, this.mPaint);
            } else {
                return;
            }
        }
    }

    private void drawText(String str, int i, int i2, Canvas canvas) {
        Paint paint = new Paint(1);
        paint.setTextSize((float) dip2px(12.0f));
        paint.setColor(this.res.getColor(R.color.activityBackground));
        paint.setTextAlign(Paint.Align.LEFT);
        canvas.drawText(str, (float) i, (float) i2, paint);
    }

    private Point[] getPoints() {
        Point[] pointArr = new Point[this.yRawData.size()];
        for (int i = 0; i < this.yRawData.size(); i++) {
            int i2 = this.bheight;
            pointArr[i] = new Point(this.xList.get(i).intValue(), (i2 - ((int) (((double) i2) * (this.yRawData.get(i).doubleValue() / ((double) this.maxValue))))) + this.marginTop);
        }
        return pointArr;
    }

    public void setData(ArrayList<Double> arrayList, ArrayList<String> arrayList2, int i, int i2) {
        this.maxValue = i;
        this.averageValue = i2;
        this.mPoints = new Point[arrayList.size()];
        this.xRawDatas = arrayList2;
        this.yRawData = arrayList;
        this.spacingHeight = i / i2;
    }

    public void setTotalvalue(int i) {
        this.maxValue = i;
    }

    public void setPjvalue(int i) {
        this.averageValue = i;
    }

    public void setMargint(int i) {
        this.marginTop = i;
    }

    public void setMarginb(int i) {
        this.marginBottom = i;
    }

    public void setMstyle(Linestyle linestyle) {
        this.mStyle = linestyle;
    }

    public void setBheight(int i) {
        this.bheight = i;
    }

    private int dip2px(float f) {
        return (int) ((f * this.dm.density) + 0.5f);
    }
}
