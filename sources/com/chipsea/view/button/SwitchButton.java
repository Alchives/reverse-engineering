package com.chipsea.view.button;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public class SwitchButton extends View implements View.OnTouchListener {
    private Bitmap bg_off;
    private Bitmap bg_on;
    private float downX;
    private OnChangedListener listener;
    private float nowX;
    private Bitmap slipper_btn;
    private boolean onSlip = false;
    private boolean nowStatus = false;

    /* loaded from: classes.dex */
    public interface OnChangedListener {
        void OnChanged(SwitchButton switchButton, boolean z);
    }

    public SwitchButton(Context context) {
        super(context);
        init();
    }

    public SwitchButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    public SwitchButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init();
    }

    public void init() {
        this.bg_on = BitmapFactory.decodeResource(getResources(), R.mipmap.remind_switch_on);
        this.bg_off = BitmapFactory.decodeResource(getResources(), R.mipmap.remind_switch_off);
        this.slipper_btn = BitmapFactory.decodeResource(getResources(), R.mipmap.remind_switch_thumb);
        setOnTouchListener(this);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(this.bg_on.getWidth(), this.bg_on.getHeight());
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float f;
        super.onDraw(canvas);
        Matrix matrix = new Matrix();
        Paint paint = new Paint();
        canvas.drawBitmap(this.bg_off, matrix, paint);
        if (this.onSlip) {
            if (this.nowX >= ((float) this.bg_on.getWidth())) {
                f = (float) (this.bg_on.getWidth() - (this.slipper_btn.getWidth() / 2));
            } else {
                f = this.nowX - ((float) (this.slipper_btn.getWidth() / 2));
            }
        } else if (this.nowStatus) {
            float width = (float) (this.bg_on.getWidth() - this.slipper_btn.getWidth());
            canvas.drawBitmap(this.bg_on, matrix, paint);
            OnChangedListener onChangedListener = this.listener;
            if (onChangedListener != null) {
                onChangedListener.OnChanged(this, this.nowStatus);
            }
            f = width;
        } else {
            canvas.drawBitmap(this.bg_off, matrix, paint);
            OnChangedListener onChangedListener2 = this.listener;
            if (onChangedListener2 != null) {
                onChangedListener2.OnChanged(this, this.nowStatus);
            }
            f = 0.0f;
        }
        if (f < 0.0f) {
            f = 0.0f;
        } else if (f > ((float) (this.bg_on.getWidth() - this.slipper_btn.getWidth()))) {
            f = (float) (this.bg_on.getWidth() - this.slipper_btn.getWidth());
        }
        canvas.drawBitmap(this.slipper_btn, f, 0.0f, paint);
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action != 0) {
            if (action == 1) {
                this.onSlip = false;
                if (motionEvent.getX() >= ((float) (this.bg_on.getWidth() / 2))) {
                    this.nowStatus = true;
                    this.nowX = (float) (this.bg_on.getWidth() - this.slipper_btn.getWidth());
                } else {
                    this.nowStatus = false;
                    this.nowX = 0.0f;
                }
            } else if (action == 2) {
                this.nowX = motionEvent.getX();
            }
        } else if (motionEvent.getX() > ((float) this.bg_off.getWidth()) || motionEvent.getY() > ((float) this.bg_off.getHeight())) {
            return false;
        } else {
            this.onSlip = true;
            float x = motionEvent.getX();
            this.downX = x;
            this.nowX = x;
        }
        invalidate();
        return true;
    }

    public void setOnChangedListener(OnChangedListener onChangedListener) {
        this.listener = onChangedListener;
    }

    public void setChecked(boolean z) {
        if (z) {
            this.nowX = (float) this.bg_off.getWidth();
        } else {
            this.nowX = 0.0f;
        }
        this.nowStatus = z;
        invalidate();
    }

    private int getFontSize(Context context, int i) {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getMetrics(displayMetrics);
        return (int) ((((float) i) * ((float) displayMetrics.heightPixels)) / 1280.0f);
    }
}
