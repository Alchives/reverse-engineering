package zrc.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.TypedValue;

/* loaded from: classes.dex */
public class SimpleFooter implements Footable {
    private int mHeight;
    private Paint mPaint;
    private float PI = 3.1415927f;
    private int mPice = 6;
    private int mTime = 0;
    private int mCircleColor = -1;

    public SimpleFooter(Context context) {
        Paint paint = new Paint();
        this.mPaint = paint;
        paint.setAntiAlias(true);
        this.mPaint.setStyle(Paint.Style.FILL);
        this.mPaint.setTextSize((float) ((int) TypedValue.applyDimension(2, 20.0f, context.getResources().getDisplayMetrics())));
        this.mPaint.setTextAlign(Paint.Align.CENTER);
        this.mHeight = (int) TypedValue.applyDimension(1, 30.0f, context.getResources().getDisplayMetrics());
    }

    public void setCircleColor(int i) {
        this.mCircleColor = i;
    }

    @Override // zrc.widget.Footable
    public boolean draw(Canvas canvas, int i, int i2, int i3, int i4) {
        int i5 = i3 - i;
        int i6 = this.mHeight;
        int i7 = i4 - i2;
        canvas.save();
        canvas.clipRect(i + 5, i2 + 1, i3 + 5, i4 - 1);
        this.mPaint.setColor(this.mCircleColor);
        int i8 = 0;
        while (true) {
            int i9 = this.mPice;
            if (i8 < i9) {
                double d = (double) ((float) (i6 / 4));
                double d2 = (double) ((((float) (-(((360 / i9) * i8) - (this.mTime * 5)))) * this.PI) / 180.0f);
                canvas.drawCircle((float) (((double) (i5 / 2)) + (Math.cos(d2) * d)), (float) (((double) (i2 + (Math.max(i6, i7) / 2))) + (d * Math.sin(d2))), (float) (i6 / 15), this.mPaint);
                i8++;
            } else {
                this.mTime++;
                canvas.restore();
                return true;
            }
        }
    }

    @Override // zrc.widget.Footable
    public int getHeight() {
        return this.mHeight;
    }
}
