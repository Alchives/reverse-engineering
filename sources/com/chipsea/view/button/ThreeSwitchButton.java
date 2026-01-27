package com.chipsea.view.button;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import com.chipsea.code.listener.OnChangedListener;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public class ThreeSwitchButton extends View implements View.OnTouchListener {
    public static final int STATE_LEFT = 0;
    public static final int STATE_MIDDLE = 1;
    public static final int STATE_RIGHT = 2;
    private Bitmap bg_m;
    private Context context;
    private float downX;
    private OnChangedListener listener;
    private float nowX;
    private Bitmap slipper_btn;
    private int nowStatus = 0;
    private boolean onSlip = false;

    public ThreeSwitchButton(Context context) {
        super(context);
        this.context = context;
        init();
    }

    public ThreeSwitchButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.context = context;
        init();
    }

    public ThreeSwitchButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.context = context;
        init();
    }

    private int getFontSize(Context context, int i) {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getMetrics(displayMetrics);
        return (int) ((((float) i) * ((float) displayMetrics.heightPixels)) / 1280.0f);
    }

    public void init() {
        this.bg_m = BitmapFactory.decodeResource(getResources(), R.mipmap.three_switch_bar);
        this.slipper_btn = BitmapFactory.decodeResource(getResources(), R.mipmap.three_switch_button);
        setOnTouchListener(this);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float f;
        super.onDraw(canvas);
        Paint paint = new Paint();
        float f2 = 0.0f;
        canvas.drawBitmap(this.bg_m, 0.0f, (float) ((this.slipper_btn.getHeight() / 2) + 10), paint);
        if (this.onSlip) {
            f = this.nowX > ((float) this.bg_m.getWidth()) ? (float) (this.bg_m.getWidth() - this.slipper_btn.getWidth()) : this.nowX - ((float) (this.slipper_btn.getWidth() / 2));
        } else {
            int i = this.nowStatus;
            if (i == 2) {
                f = (float) (this.bg_m.getWidth() - this.slipper_btn.getWidth());
                OnChangedListener onChangedListener = this.listener;
                if (onChangedListener != null) {
                    onChangedListener.OnChanged(this, 2);
                }
            } else {
                if (i == 0) {
                    OnChangedListener onChangedListener2 = this.listener;
                    if (onChangedListener2 != null) {
                        onChangedListener2.OnChanged(this, 0);
                    }
                } else if (i == 1) {
                    f = (float) ((this.bg_m.getWidth() / 2) - (this.slipper_btn.getWidth() / 2));
                    OnChangedListener onChangedListener3 = this.listener;
                    if (onChangedListener3 != null) {
                        onChangedListener3.OnChanged(this, 1);
                    }
                }
                f = 0.0f;
            }
        }
        if (f >= 0.0f) {
            f2 = f > ((float) (this.bg_m.getWidth() - this.slipper_btn.getWidth())) ? (float) (this.bg_m.getWidth() - this.slipper_btn.getWidth()) : f;
        }
        canvas.drawBitmap(this.slipper_btn, f2, 11.0f, paint);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int width = this.bg_m.getWidth();
        int height = this.slipper_btn.getHeight();
        if (width < this.slipper_btn.getWidth() * 3) {
            width = this.slipper_btn.getWidth() * 3;
        }
        setMeasuredDimension(width, height + 20);
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action != 0) {
            if (action == 1) {
                this.onSlip = false;
                if (motionEvent.getX() >= ((float) ((this.bg_m.getWidth() * 2) / 3))) {
                    this.nowStatus = 2;
                    this.nowX = (float) (this.bg_m.getWidth() - this.slipper_btn.getWidth());
                } else if (motionEvent.getX() <= ((float) (this.bg_m.getWidth() / 3))) {
                    this.nowStatus = 0;
                    this.nowX = 0.0f;
                } else {
                    this.nowStatus = 1;
                    this.nowX = (float) ((this.bg_m.getWidth() / 2) - (this.slipper_btn.getWidth() / 2));
                }
            } else if (action == 2) {
                this.nowX = motionEvent.getX();
            }
        } else if (motionEvent.getX() > ((float) this.bg_m.getWidth()) || motionEvent.getY() > ((float) getMeasuredHeight())) {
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

    public void setChecked(int i) {
        if (i == 2) {
            this.nowX = (float) (this.bg_m.getWidth() - this.slipper_btn.getWidth());
        } else if (i == 0) {
            this.nowX = 0.0f;
        } else if (i == 1) {
            this.nowX = (float) (this.bg_m.getWidth() / 2);
        }
        this.nowStatus = i;
        invalidate();
    }

    public void setOnChangedListener(OnChangedListener onChangedListener) {
        this.listener = onChangedListener;
    }
}
