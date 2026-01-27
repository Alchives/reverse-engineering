package cn.bingoogolapple.swipeitemlayout;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.AdapterView;
import android.widget.RelativeLayout;
import androidx.core.view.GestureDetectorCompat;
import androidx.core.view.ViewCompat;
import androidx.customview.widget.ViewDragHelper;

/* loaded from: classes.dex */
public class BGASwipeItemLayout extends RelativeLayout {
    private static final String INSTANCE_STATUS = "instance_status";
    private static final String STATUS_OPEN_CLOSE = "status_open_close";
    private static final String TAG = "BGASwipeItemLayout";
    private static final int VEL_THRESHOLD = 400;
    private ViewGroup.MarginLayoutParams mBottomLp;
    private BottomModel mBottomModel;
    private View mBottomView;
    private Runnable mCancelPressedTask;
    private Status mCurrentStatus;
    private BGASwipeItemLayoutDelegate mDelegate;
    private ViewDragHelper mDragHelper;
    private ViewDragHelper.Callback mDragHelperCallback;
    private int mDragRange;
    private float mDragRatio;
    private GestureDetectorCompat mGestureDetectorCompat;
    private View.OnClickListener mOnClickListener;
    private View.OnLongClickListener mOnLongClickListener;
    private Status mPreStatus;
    private GestureDetector.SimpleOnGestureListener mSimpleOnGestureListener;
    private int mSpringDistance;
    private SwipeDirection mSwipeDirection;
    private boolean mSwipeable;
    private int mTopLeft;
    private ViewGroup.MarginLayoutParams mTopLp;
    private View mTopView;

    /* loaded from: classes.dex */
    public interface BGASwipeItemLayoutDelegate {
        void onBGASwipeItemLayoutClosed(BGASwipeItemLayout bGASwipeItemLayout);

        void onBGASwipeItemLayoutOpened(BGASwipeItemLayout bGASwipeItemLayout);

        void onBGASwipeItemLayoutStartOpen(BGASwipeItemLayout bGASwipeItemLayout);
    }

    /* loaded from: classes.dex */
    public enum BottomModel {
        PullOut,
        LayDown
    }

    /* loaded from: classes.dex */
    public enum Status {
        Opened,
        Closed,
        Moving
    }

    /* loaded from: classes.dex */
    public enum SwipeDirection {
        Left,
        Right
    }

    public BGASwipeItemLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public BGASwipeItemLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mSpringDistance = 0;
        this.mSwipeDirection = SwipeDirection.Left;
        this.mBottomModel = BottomModel.PullOut;
        Status status = Status.Closed;
        this.mCurrentStatus = status;
        this.mPreStatus = status;
        this.mSwipeable = true;
        this.mSimpleOnGestureListener = new GestureDetector.SimpleOnGestureListener() { // from class: cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout.3
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
                if (Math.abs(f) <= Math.abs(f2)) {
                    return false;
                }
                BGASwipeItemLayout.this.requestParentDisallowInterceptTouchEvent();
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
                if (Math.abs(f) <= Math.abs(f2)) {
                    return false;
                }
                BGASwipeItemLayout.this.requestParentDisallowInterceptTouchEvent();
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onSingleTapConfirmed(MotionEvent motionEvent) {
                BGASwipeItemLayout.this.setPressed(false);
                if (BGASwipeItemLayout.this.isClosed()) {
                    return BGASwipeItemLayout.this.performClick();
                }
                return false;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onSingleTapUp(MotionEvent motionEvent) {
                if (!BGASwipeItemLayout.this.isClosed()) {
                    return false;
                }
                BGASwipeItemLayout.this.setPressed(true);
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public void onLongPress(MotionEvent motionEvent) {
                if (BGASwipeItemLayout.this.isClosed()) {
                    BGASwipeItemLayout.this.setPressed(true);
                    BGASwipeItemLayout bGASwipeItemLayout = BGASwipeItemLayout.this;
                    bGASwipeItemLayout.postDelayed(bGASwipeItemLayout.mCancelPressedTask, 300);
                    BGASwipeItemLayout.this.performLongClick();
                }
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTap(MotionEvent motionEvent) {
                if (!BGASwipeItemLayout.this.isClosed()) {
                    return false;
                }
                BGASwipeItemLayout.this.setPressed(true);
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTapEvent(MotionEvent motionEvent) {
                if (!BGASwipeItemLayout.this.isClosed()) {
                    return false;
                }
                BGASwipeItemLayout.this.setPressed(false);
                return true;
            }
        };
        this.mCancelPressedTask = new Runnable() { // from class: cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout.4
            @Override // java.lang.Runnable
            public void run() {
                BGASwipeItemLayout.this.setPressed(false);
            }
        };
        this.mDragHelperCallback = new ViewDragHelper.Callback() { // from class: cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout.5
            @Override // androidx.customview.widget.ViewDragHelper.Callback
            public int getViewVerticalDragRange(View view) {
                return 0;
            }

            @Override // androidx.customview.widget.ViewDragHelper.Callback
            public boolean tryCaptureView(View view, int i2) {
                return BGASwipeItemLayout.this.mSwipeable && view == BGASwipeItemLayout.this.mTopView;
            }

            @Override // androidx.customview.widget.ViewDragHelper.Callback
            public int clampViewPositionVertical(View view, int i2, int i3) {
                return BGASwipeItemLayout.this.getPaddingTop() + BGASwipeItemLayout.this.mTopLp.topMargin;
            }

            @Override // androidx.customview.widget.ViewDragHelper.Callback
            public int getViewHorizontalDragRange(View view) {
                return BGASwipeItemLayout.this.mDragRange + BGASwipeItemLayout.this.mSpringDistance;
            }

            @Override // androidx.customview.widget.ViewDragHelper.Callback
            public int clampViewPositionHorizontal(View view, int i2, int i3) {
                int i4;
                int i5;
                int i6;
                if (BGASwipeItemLayout.this.mSwipeDirection == SwipeDirection.Left) {
                    i5 = (BGASwipeItemLayout.this.getPaddingLeft() + BGASwipeItemLayout.this.mTopLp.leftMargin) - (BGASwipeItemLayout.this.mDragRange + BGASwipeItemLayout.this.mSpringDistance);
                    i4 = BGASwipeItemLayout.this.getPaddingLeft();
                    i6 = BGASwipeItemLayout.this.mTopLp.leftMargin;
                } else {
                    i5 = BGASwipeItemLayout.this.getPaddingLeft() + BGASwipeItemLayout.this.mTopLp.leftMargin;
                    i4 = BGASwipeItemLayout.this.getPaddingLeft() + BGASwipeItemLayout.this.mTopLp.leftMargin;
                    i6 = BGASwipeItemLayout.this.mDragRange + BGASwipeItemLayout.this.mSpringDistance;
                }
                return Math.min(Math.max(i5, i2), i4 + i6);
            }

            @Override // androidx.customview.widget.ViewDragHelper.Callback
            public void onViewPositionChanged(View view, int i2, int i3, int i4, int i5) {
                BGASwipeItemLayout.this.mTopLeft = i2;
                int abs = Math.abs(BGASwipeItemLayout.this.mTopLeft - (BGASwipeItemLayout.this.getPaddingLeft() + BGASwipeItemLayout.this.mTopLp.leftMargin));
                if (abs > BGASwipeItemLayout.this.mDragRange) {
                    BGASwipeItemLayout.this.mDragRatio = 1.0f;
                } else {
                    BGASwipeItemLayout bGASwipeItemLayout = BGASwipeItemLayout.this;
                    bGASwipeItemLayout.mDragRatio = (((float) abs) * 1.0f) / ((float) bGASwipeItemLayout.mDragRange);
                }
                ViewCompat.setAlpha(BGASwipeItemLayout.this.mBottomView, (BGASwipeItemLayout.this.mDragRatio * 0.9f) + 0.1f);
                BGASwipeItemLayout.this.dispatchSwipeEvent();
                BGASwipeItemLayout.this.invalidate();
                BGASwipeItemLayout.this.requestLayout();
            }

            @Override // androidx.customview.widget.ViewDragHelper.Callback
            public void onViewReleased(View view, float f, float f2) {
                int paddingLeft = BGASwipeItemLayout.this.getPaddingLeft() + BGASwipeItemLayout.this.mTopLp.leftMargin;
                if (BGASwipeItemLayout.this.mSwipeDirection == SwipeDirection.Left) {
                    if (f < -400.0f || ((BGASwipeItemLayout.this.mPreStatus == Status.Closed && f < 400.0f && BGASwipeItemLayout.this.mDragRatio >= 0.3f) || (BGASwipeItemLayout.this.mPreStatus == Status.Opened && f < 400.0f && BGASwipeItemLayout.this.mDragRatio >= 0.7f))) {
                        paddingLeft -= BGASwipeItemLayout.this.mDragRange;
                    }
                } else if (f > 400.0f || ((BGASwipeItemLayout.this.mPreStatus == Status.Closed && f > -400.0f && BGASwipeItemLayout.this.mDragRatio >= 0.3f) || (BGASwipeItemLayout.this.mPreStatus == Status.Opened && f > -400.0f && BGASwipeItemLayout.this.mDragRatio >= 0.7f))) {
                    paddingLeft += BGASwipeItemLayout.this.mDragRange;
                }
                BGASwipeItemLayout.this.mDragHelper.settleCapturedViewAt(paddingLeft, BGASwipeItemLayout.this.getPaddingTop() + BGASwipeItemLayout.this.mTopLp.topMargin);
                ViewCompat.postInvalidateOnAnimation(BGASwipeItemLayout.this);
            }
        };
        initAttrs(context, attributeSet);
        initProperty();
    }

    private void initAttrs(Context context, AttributeSet attributeSet) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.BGASwipeItemLayout);
        int indexCount = obtainStyledAttributes.getIndexCount();
        for (int i = 0; i < indexCount; i++) {
            initAttr(obtainStyledAttributes.getIndex(i), obtainStyledAttributes);
        }
        obtainStyledAttributes.recycle();
    }

    private void initAttr(int i, TypedArray typedArray) {
        if (i == R.styleable.BGASwipeItemLayout_bga_sil_swipeDirection) {
            if (typedArray.getInt(i, this.mSwipeDirection.ordinal()) == SwipeDirection.Right.ordinal()) {
                this.mSwipeDirection = SwipeDirection.Right;
            }
        } else if (i == R.styleable.BGASwipeItemLayout_bga_sil_bottomMode) {
            if (typedArray.getInt(i, this.mBottomModel.ordinal()) == BottomModel.LayDown.ordinal()) {
                this.mBottomModel = BottomModel.LayDown;
            }
        } else if (i == R.styleable.BGASwipeItemLayout_bga_sil_springDistance) {
            int dimensionPixelSize = typedArray.getDimensionPixelSize(i, this.mSpringDistance);
            this.mSpringDistance = dimensionPixelSize;
            if (dimensionPixelSize < 0) {
                throw new IllegalStateException("bga_sil_springDistance不能小于0");
            }
        } else if (i == R.styleable.BGASwipeItemLayout_bga_sil_swipeAble) {
            this.mSwipeable = typedArray.getBoolean(i, this.mSwipeable);
        }
    }

    private void initProperty() {
        ViewDragHelper create = ViewDragHelper.create(this, this.mDragHelperCallback);
        this.mDragHelper = create;
        create.setEdgeTrackingEnabled(1);
        this.mGestureDetectorCompat = new GestureDetectorCompat(getContext(), this.mSimpleOnGestureListener);
    }

    public void setDelegate(BGASwipeItemLayoutDelegate bGASwipeItemLayoutDelegate) {
        this.mDelegate = bGASwipeItemLayoutDelegate;
    }

    public void setSwipeAble(boolean z) {
        this.mSwipeable = z;
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        if (getChildCount() == 2) {
            this.mTopView = getChildAt(1);
            View childAt = getChildAt(0);
            this.mBottomView = childAt;
            childAt.setVisibility(4);
            this.mTopLp = (ViewGroup.MarginLayoutParams) this.mTopView.getLayoutParams();
            this.mBottomLp = (ViewGroup.MarginLayoutParams) this.mBottomView.getLayoutParams();
            this.mTopLeft = getPaddingLeft() + this.mTopLp.leftMargin;
            return;
        }
        throw new IllegalStateException(BGASwipeItemLayout.class.getSimpleName() + "必须有且只有两个子控件");
    }

    @Override // android.view.View
    public void computeScroll() {
        if (this.mDragHelper.continueSettling(true)) {
            ViewCompat.postInvalidateOnAnimation(this);
        }
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 3 || motionEvent.getAction() == 1) {
            this.mDragHelper.cancel();
        }
        if (!this.mDragHelper.shouldInterceptTouchEvent(motionEvent) || !this.mGestureDetectorCompat.onTouchEvent(motionEvent)) {
            return false;
        }
        return true;
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        super.setOnClickListener(onClickListener);
        this.mOnClickListener = onClickListener;
    }

    @Override // android.view.View
    public void setOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        super.setOnLongClickListener(onLongClickListener);
        this.mOnLongClickListener = onLongClickListener;
    }

    @Override // android.view.View, android.view.ViewGroup
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (insideAdapterView()) {
            if (this.mOnClickListener == null) {
                setOnClickListener(new View.OnClickListener() { // from class: cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        BGASwipeItemLayout.this.performAdapterViewItemClick();
                    }
                });
            }
            if (this.mOnLongClickListener == null) {
                setOnLongClickListener(new View.OnLongClickListener() { // from class: cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout.2
                    @Override // android.view.View.OnLongClickListener
                    public boolean onLongClick(View view) {
                        BGASwipeItemLayout.this.performAdapterViewItemLongClick();
                        return true;
                    }
                });
            }
        }
    }

    /* access modifiers changed from: private */
    public void performAdapterViewItemClick() {
        AdapterView adapterView;
        int positionForView;
        ViewParent parent = getParent();
        if ((parent instanceof AdapterView) && (positionForView = (adapterView = (AdapterView) parent).getPositionForView(this)) != -1) {
            adapterView.performItemClick(adapterView.getChildAt(positionForView - adapterView.getFirstVisiblePosition()), positionForView, adapterView.getAdapter().getItemId(positionForView));
        }
    }

    /* access modifiers changed from: private */
    /* JADX WARNING: Code restructure failed: missing block: B:4:0x0009, code lost:
        r0 = (android.widget.AdapterView) r0;
     */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public boolean performAdapterViewItemLongClick() {
        /*
            r12 = this;
            android.view.ViewParent r0 = r12.getParent()
            boolean r1 = r0 instanceof android.widget.AdapterView
            r2 = 0
            if (r1 == 0) goto L_0x006b
            android.widget.AdapterView r0 = (android.widget.AdapterView) r0
            int r6 = r0.getPositionForView(r12)
            r1 = -1
            if (r6 != r1) goto L_0x0013
            return r2
        L_0x0013:
            long r7 = r0.getItemIdAtPosition(r6)
            java.lang.Class<android.widget.AbsListView> r1 = android.widget.AbsListView.class
            java.lang.String r3 = "performLongPress"
            r4 = 3
            java.lang.Class[] r5 = new java.lang.Class[r4]     // Catch: Exception -> 0x004e
            java.lang.Class<android.view.View> r9 = android.view.View.class
            r5[r2] = r9     // Catch: Exception -> 0x004e
            java.lang.Class r9 = java.lang.Integer.TYPE     // Catch: Exception -> 0x004e
            r10 = 1
            r5[r10] = r9     // Catch: Exception -> 0x004e
            java.lang.Class r9 = java.lang.Long.TYPE     // Catch: Exception -> 0x004e
            r11 = 2
            r5[r11] = r9     // Catch: Exception -> 0x004e
            java.lang.reflect.Method r1 = r1.getDeclaredMethod(r3, r5)     // Catch: Exception -> 0x004e
            r1.setAccessible(r10)     // Catch: Exception -> 0x004e
            java.lang.Object[] r3 = new java.lang.Object[r4]     // Catch: Exception -> 0x004e
            r3[r2] = r12     // Catch: Exception -> 0x004e
            java.lang.Integer r4 = java.lang.Integer.valueOf(r6)     // Catch: Exception -> 0x004e
            r3[r10] = r4     // Catch: Exception -> 0x004e
            java.lang.Long r4 = java.lang.Long.valueOf(r7)     // Catch: Exception -> 0x004e
            r3[r11] = r4     // Catch: Exception -> 0x004e
            java.lang.Object r1 = r1.invoke(r0, r3)     // Catch: Exception -> 0x004e
            java.lang.Boolean r1 = (java.lang.Boolean) r1     // Catch: Exception -> 0x004e
            boolean r0 = r1.booleanValue()     // Catch: Exception -> 0x004e
            goto L_0x006a
        L_0x004e:
            r1 = move-exception
            r1.printStackTrace()
            android.widget.AdapterView$OnItemLongClickListener r1 = r0.getOnItemLongClickListener()
            if (r1 == 0) goto L_0x0063
            android.widget.AdapterView$OnItemLongClickListener r3 = r0.getOnItemLongClickListener()
            r4 = r0
            r5 = r12
            boolean r1 = r3.onItemLongClick(r4, r5, r6, r7)
            goto L_0x0064
        L_0x0063:
            r1 = 0
        L_0x0064:
            if (r1 == 0) goto L_0x0069
            r0.performHapticFeedback(r2)
        L_0x0069:
            r0 = r1
        L_0x006a:
            return r0
        L_0x006b:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout.performAdapterViewItemLongClick():boolean");
    }

    private boolean insideAdapterView() {
        return getAdapterView() != null;
    }

    private AdapterView getAdapterView() {
        ViewParent parent = getParent();
        if (parent instanceof AdapterView) {
            return (AdapterView) parent;
        }
        return null;
    }

    /* access modifiers changed from: private */
    public void requestParentDisallowInterceptTouchEvent() {
        ViewParent parent = getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(true);
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        this.mDragHelper.processTouchEvent(motionEvent);
        this.mGestureDetectorCompat.onTouchEvent(motionEvent);
        return true;
    }

    @Override // android.widget.RelativeLayout, android.view.View, android.view.ViewGroup
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int i5;
        int i6;
        int i7;
        this.mDragRange = this.mBottomView.getMeasuredWidth() + this.mBottomLp.leftMargin + this.mBottomLp.rightMargin;
        int paddingTop = getPaddingTop() + this.mTopLp.topMargin;
        int measuredHeight = this.mTopView.getMeasuredHeight() + paddingTop;
        int measuredWidth = this.mTopLeft + this.mTopView.getMeasuredWidth();
        int paddingTop2 = getPaddingTop() + this.mBottomLp.topMargin;
        int measuredHeight2 = this.mBottomView.getMeasuredHeight() + paddingTop2;
        if (this.mSwipeDirection == SwipeDirection.Left) {
            if (this.mBottomModel == BottomModel.LayDown) {
                i5 = (i3 - getPaddingRight()) - this.mBottomLp.rightMargin;
                i6 = i5 - this.mBottomView.getMeasuredWidth();
                this.mBottomView.layout(i6, paddingTop2, i5, measuredHeight2);
                this.mTopView.layout(this.mTopLeft, paddingTop, measuredWidth, measuredHeight);
            }
            i6 = Math.max(this.mTopLeft + this.mTopView.getMeasuredWidth() + this.mTopLp.rightMargin + this.mBottomLp.leftMargin, ((i3 - getPaddingRight()) - this.mBottomView.getMeasuredWidth()) - this.mBottomLp.rightMargin);
            i7 = this.mBottomView.getMeasuredWidth();
        } else if (this.mBottomModel == BottomModel.LayDown) {
            i6 = this.mBottomLp.leftMargin + getPaddingLeft();
            i7 = this.mBottomView.getMeasuredWidth();
        } else {
            i6 = Math.min(getPaddingLeft() + this.mBottomLp.leftMargin, this.mTopLeft - this.mDragRange);
            i7 = this.mBottomView.getMeasuredWidth();
        }
        i5 = i7 + i6;
        this.mBottomView.layout(i6, paddingTop2, i5, measuredHeight2);
        this.mTopView.layout(this.mTopLeft, paddingTop, measuredWidth, measuredHeight);
    }

    public void openWithAnim() {
        this.mPreStatus = Status.Moving;
        smoothSlideTo(1);
    }

    public void closeWithAnim() {
        this.mPreStatus = Status.Moving;
        smoothSlideTo(0);
    }

    public void open() {
        this.mPreStatus = Status.Moving;
        slideTo(1);
    }

    public void close() {
        this.mPreStatus = Status.Moving;
        slideTo(0);
    }

    public boolean isOpened() {
        return this.mCurrentStatus == Status.Opened || (this.mCurrentStatus == Status.Moving && this.mPreStatus == Status.Opened);
    }

    public boolean isClosed() {
        return this.mCurrentStatus == Status.Closed || (this.mCurrentStatus == Status.Moving && this.mPreStatus == Status.Closed);
    }

    public View getTopView() {
        return this.mTopView;
    }

    public View getBottomView() {
        return this.mBottomView;
    }

    private void smoothSlideTo(int i) {
        if (this.mDragHelper.smoothSlideViewTo(this.mTopView, getCloseOrOpenTopViewFinalLeft(i), getPaddingTop() + this.mTopLp.topMargin)) {
            ViewCompat.postInvalidateOnAnimation(this);
        }
    }

    private void slideTo(int i) {
        if (i == 1) {
            this.mBottomView.setVisibility(0);
            ViewCompat.setAlpha(this.mBottomView, 1.0f);
            this.mCurrentStatus = Status.Opened;
            BGASwipeItemLayoutDelegate bGASwipeItemLayoutDelegate = this.mDelegate;
            if (bGASwipeItemLayoutDelegate != null) {
                bGASwipeItemLayoutDelegate.onBGASwipeItemLayoutOpened(this);
            }
        } else {
            this.mBottomView.setVisibility(4);
            this.mCurrentStatus = Status.Closed;
            BGASwipeItemLayoutDelegate bGASwipeItemLayoutDelegate2 = this.mDelegate;
            if (bGASwipeItemLayoutDelegate2 != null) {
                bGASwipeItemLayoutDelegate2.onBGASwipeItemLayoutClosed(this);
            }
        }
        this.mPreStatus = this.mCurrentStatus;
        this.mTopLeft = getCloseOrOpenTopViewFinalLeft(i);
        requestLayout();
    }

    private int getCloseOrOpenTopViewFinalLeft(int i) {
        int paddingLeft = getPaddingLeft() + this.mTopLp.leftMargin;
        if (this.mSwipeDirection == SwipeDirection.Left) {
            return paddingLeft - (i * this.mDragRange);
        }
        return paddingLeft + (i * this.mDragRange);
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        Bundle bundle = new Bundle();
        bundle.putParcelable(INSTANCE_STATUS, super.onSaveInstanceState());
        bundle.putInt(STATUS_OPEN_CLOSE, this.mCurrentStatus.ordinal());
        return bundle;
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        if (parcelable instanceof Bundle) {
            Bundle bundle = (Bundle) parcelable;
            if (bundle.getInt(STATUS_OPEN_CLOSE) == Status.Opened.ordinal()) {
                open();
            } else {
                close();
            }
            super.onRestoreInstanceState(bundle.getParcelable(INSTANCE_STATUS));
            return;
        }
        super.onRestoreInstanceState(parcelable);
    }

    /* access modifiers changed from: private */
    public void dispatchSwipeEvent() {
        Status status = this.mCurrentStatus;
        updateCurrentStatus();
        Status status2 = this.mCurrentStatus;
        if (status2 == status) {
            return;
        }
        if (status2 == Status.Closed) {
            this.mBottomView.setVisibility(4);
            BGASwipeItemLayoutDelegate bGASwipeItemLayoutDelegate = this.mDelegate;
            if (!(bGASwipeItemLayoutDelegate == null || this.mPreStatus == this.mCurrentStatus)) {
                bGASwipeItemLayoutDelegate.onBGASwipeItemLayoutClosed(this);
            }
            this.mPreStatus = Status.Closed;
        } else if (this.mCurrentStatus == Status.Opened) {
            BGASwipeItemLayoutDelegate bGASwipeItemLayoutDelegate2 = this.mDelegate;
            if (!(bGASwipeItemLayoutDelegate2 == null || this.mPreStatus == this.mCurrentStatus)) {
                bGASwipeItemLayoutDelegate2.onBGASwipeItemLayoutOpened(this);
            }
            this.mPreStatus = Status.Opened;
        } else if (this.mPreStatus == Status.Closed) {
            this.mBottomView.setVisibility(0);
            BGASwipeItemLayoutDelegate bGASwipeItemLayoutDelegate3 = this.mDelegate;
            if (bGASwipeItemLayoutDelegate3 != null) {
                bGASwipeItemLayoutDelegate3.onBGASwipeItemLayoutStartOpen(this);
            }
        }
    }

    private void updateCurrentStatus() {
        if (this.mSwipeDirection == SwipeDirection.Left) {
            if (this.mTopLeft == (getPaddingLeft() + this.mTopLp.leftMargin) - this.mDragRange) {
                this.mCurrentStatus = Status.Opened;
            } else if (this.mTopLeft == getPaddingLeft() + this.mTopLp.leftMargin) {
                this.mCurrentStatus = Status.Closed;
            } else {
                this.mCurrentStatus = Status.Moving;
            }
        } else if (this.mTopLeft == getPaddingLeft() + this.mTopLp.leftMargin + this.mDragRange) {
            this.mCurrentStatus = Status.Opened;
        } else if (this.mTopLeft == getPaddingLeft() + this.mTopLp.leftMargin) {
            this.mCurrentStatus = Status.Closed;
        } else {
            this.mCurrentStatus = Status.Moving;
        }
    }
}
