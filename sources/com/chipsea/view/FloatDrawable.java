package com.chipsea.view;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;

/* compiled from: CropImageView.java */
/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public class FloatDrawable extends Drawable {
    private Context mContext;
    private int offset = 50;
    private Paint mLinePaint = new Paint();
    private Paint mLinePaint2 = new Paint();

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return 0;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }

    public FloatDrawable(Context context) {
        this.mLinePaint.setARGB(200, 50, 50, 50);
        this.mLinePaint.setStrokeWidth(1.0f);
        this.mLinePaint.setStyle(Paint.Style.STROKE);
        this.mLinePaint.setAntiAlias(true);
        this.mLinePaint.setColor(-1);
        this.mLinePaint2.setARGB(200, 50, 50, 50);
        this.mLinePaint2.setStrokeWidth(7.0f);
        this.mLinePaint2.setStyle(Paint.Style.STROKE);
        this.mLinePaint2.setAntiAlias(true);
        this.mLinePaint2.setColor(-1);
        this.mContext = context;
    }

    public int getBorderWidth() {
        return dipTopx(this.mContext, (float) this.offset);
    }

    public int getBorderHeight() {
        return dipTopx(this.mContext, (float) this.offset);
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        int i = getBounds().left;
        int i2 = getBounds().top;
        int i3 = getBounds().right;
        int i4 = getBounds().bottom;
        canvas.drawRect(new Rect((dipTopx(this.mContext, (float) this.offset) / 2) + i, (dipTopx(this.mContext, (float) this.offset) / 2) + i2, i3 - (dipTopx(this.mContext, (float) this.offset) / 2), i4 - (dipTopx(this.mContext, (float) this.offset) / 2)), this.mLinePaint);
        canvas.drawLine(((float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i)) - 3.5f, (float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i2), ((float) (dipTopx(this.mContext, (float) this.offset) + i)) - 8.0f, (float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i2), this.mLinePaint2);
        canvas.drawLine((float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i), (float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i2), (float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i), (float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i2 + 30), this.mLinePaint2);
        canvas.drawLine(((float) (i3 - dipTopx(this.mContext, (float) this.offset))) + 8.0f, (float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i2), (float) (i3 - (dipTopx(this.mContext, (float) this.offset) / 2)), (float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i2), this.mLinePaint2);
        canvas.drawLine((float) (i3 - (dipTopx(this.mContext, (float) this.offset) / 2)), ((float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i2)) - 3.5f, (float) (i3 - (dipTopx(this.mContext, (float) this.offset) / 2)), (float) (i2 + (dipTopx(this.mContext, (float) this.offset) / 2) + 30), this.mLinePaint2);
        canvas.drawLine(((float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i)) - 3.5f, (float) (i4 - (dipTopx(this.mContext, (float) this.offset) / 2)), ((float) (dipTopx(this.mContext, (float) this.offset) + i)) - 8.0f, (float) (i4 - (dipTopx(this.mContext, (float) this.offset) / 2)), this.mLinePaint2);
        canvas.drawLine((float) ((dipTopx(this.mContext, (float) this.offset) / 2) + i), (float) (i4 - (dipTopx(this.mContext, (float) this.offset) / 2)), (float) (i + (dipTopx(this.mContext, (float) this.offset) / 2)), ((float) (i4 - (dipTopx(this.mContext, (float) this.offset) / 2))) - 30.0f, this.mLinePaint2);
        canvas.drawLine(((float) (i3 - dipTopx(this.mContext, (float) this.offset))) + 8.0f, (float) (i4 - (dipTopx(this.mContext, (float) this.offset) / 2)), (float) (i3 - (dipTopx(this.mContext, (float) this.offset) / 2)), (float) (i4 - (dipTopx(this.mContext, (float) this.offset) / 2)), this.mLinePaint2);
        canvas.drawLine((float) (i3 - (dipTopx(this.mContext, (float) this.offset) / 2)), ((float) (i4 - (dipTopx(this.mContext, (float) this.offset) / 2))) - 30.0f, (float) (i3 - (dipTopx(this.mContext, (float) this.offset) / 2)), ((float) (i4 - (dipTopx(this.mContext, (float) this.offset) / 2))) + 3.5f, this.mLinePaint2);
    }

    @Override // android.graphics.drawable.Drawable
    public void setBounds(Rect rect) {
        super.setBounds(new Rect(rect.left - (dipTopx(this.mContext, (float) this.offset) / 2), rect.top - (dipTopx(this.mContext, (float) this.offset) / 2), rect.right + (dipTopx(this.mContext, (float) this.offset) / 2), rect.bottom + (dipTopx(this.mContext, (float) this.offset) / 2)));
    }

    public int dipTopx(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }
}
