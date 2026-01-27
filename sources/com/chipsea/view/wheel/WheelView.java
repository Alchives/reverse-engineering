package com.chipsea.view.wheel;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.View;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public class WheelView extends TosGallery {
    private Drawable mSelectorDrawable = null;
    private Rect mSelectorBound = new Rect();
    private GradientDrawable mTopShadow = null;
    private GradientDrawable mBottomShadow = null;
    private final int[] SHADOWS_COLORS = {-402653185, -503316481, -1006632961, -1325400065, -2130706433, 1627389951, 822083583, 285212671};

    public WheelView(Context context) {
        super(context);
        initialize(context);
    }

    public WheelView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.Wheel);
        int i = obtainStyledAttributes.getInt(R.styleable.Wheel_ShadowsColor, -1);
        int i2 = 0;
        while (true) {
            int[] iArr = this.SHADOWS_COLORS;
            if (i2 < iArr.length) {
                iArr[i2] = iArr[i2] & i;
                i2++;
            } else {
                obtainStyledAttributes.recycle();
                initialize(context);
                return;
            }
        }
    }

    public WheelView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        initialize(context);
    }

    private void initialize(Context context) {
        setVerticalScrollBarEnabled(false);
        setSlotInCenter(true);
        setOrientation(2);
        setGravity(1);
        setUnselectedAlpha(1.0f);
        setWillNotDraw(false);
        this.mSelectorDrawable = getContext().getResources().getDrawable(R.drawable.wheel_val);
        this.mTopShadow = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, this.SHADOWS_COLORS);
        this.mBottomShadow = new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, this.SHADOWS_COLORS);
        setBackgroundResource(R.drawable.wheel_bg);
        setSoundEffectsEnabled(false);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        drawCenterRect(canvas);
        drawShadows(canvas);
    }

    @Override // com.chipsea.view.wheel.TosGallery
    public void setOrientation(int i) {
        if (1 != i) {
            super.setOrientation(i);
            return;
        }
        throw new IllegalArgumentException("The orientation must be VERTICAL");
    }

    @Override // com.chipsea.view.wheel.TosGallery, com.chipsea.view.wheel.TosAdapterView, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        int centerOfGallery = getCenterOfGallery();
        View childAt = getChildAt(0);
        int measuredHeight = childAt != null ? childAt.getMeasuredHeight() : 50;
        int i5 = centerOfGallery - (measuredHeight / 2);
        this.mSelectorBound.set(getPaddingLeft(), i5, getWidth() - getPaddingRight(), measuredHeight + i5);
    }

    @Override // com.chipsea.view.wheel.TosGallery, com.chipsea.view.wheel.TosAdapterView
    protected void selectionChanged() {
        super.selectionChanged();
        playSoundEffect(0);
    }

    private void drawCenterRect(Canvas canvas) {
        Drawable drawable = this.mSelectorDrawable;
        if (drawable != null) {
            drawable.setBounds(this.mSelectorBound);
            this.mSelectorDrawable.draw(canvas);
        }
    }

    private void drawShadows(Canvas canvas) {
        int height = (int) (((double) this.mSelectorBound.height()) * 2.0d);
        this.mTopShadow.setBounds(0, 0, getWidth(), height);
        this.mTopShadow.draw(canvas);
        this.mBottomShadow.setBounds(0, getHeight() - height, getWidth(), getHeight());
        this.mBottomShadow.draw(canvas);
    }
}
