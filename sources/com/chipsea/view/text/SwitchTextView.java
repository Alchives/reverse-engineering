package com.chipsea.view.text;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import com.chipsea.code.listener.OnChangedListener;
import com.chipsea.code.util.ImageUtil;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public class SwitchTextView extends ImageView implements View.OnTouchListener {
    private Context context;
    private OnChangedListener listener;

    public SwitchTextView(Context context) {
        super(context);
        this.context = context;
        init();
    }

    public SwitchTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.context = context;
        init();
    }

    public SwitchTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.context = context;
        init();
    }

    public void init() {
        setOnTouchListener(this);
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onMeasure(int i, int i2) {
        Bitmap decodeResource = BitmapFactory.decodeResource(getResources(), R.mipmap.sex_frame_m);
        setMeasuredDimension(decodeResource.getWidth(), decodeResource.getHeight());
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action != 0) {
            if (action == 1) {
                if (motionEvent.getX() > ((float) (getWidth() / 2))) {
                    setBackground(ImageUtil.createBitmapDrawable(this.context, R.mipmap.sex_frame_m));
                    OnChangedListener onChangedListener = this.listener;
                    if (onChangedListener != null) {
                        onChangedListener.OnChanged(this, 1);
                    }
                } else {
                    setBackground(ImageUtil.createBitmapDrawable(this.context, R.mipmap.sex_frame_f));
                    OnChangedListener onChangedListener2 = this.listener;
                    if (onChangedListener2 != null) {
                        onChangedListener2.OnChanged(this, 0);
                    }
                }
            }
        } else if (motionEvent.getX() > ((float) getWidth()) || motionEvent.getY() > ((float) getHeight())) {
            return false;
        }
        return true;
    }

    public void setOnChangedListener(OnChangedListener onChangedListener) {
        this.listener = onChangedListener;
    }

    public void setChecked(boolean z) {
        if (z) {
            setBackground(ImageUtil.createBitmapDrawable(this.context, R.mipmap.sex_frame_m));
        } else {
            setBackground(ImageUtil.createBitmapDrawable(this.context, R.mipmap.sex_frame_f));
        }
    }
}
