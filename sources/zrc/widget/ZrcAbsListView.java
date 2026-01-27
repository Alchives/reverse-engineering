package zrc.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.TransitionDrawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewDebug;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.animation.Interpolator;
import android.widget.ListAdapter;
import android.widget.Scroller;
import androidx.appcompat.widget.ActivityChooserView;
import androidx.collection.LongSparseArray;
import androidx.collection.SparseArrayCompat;
import androidx.core.view.MotionEventCompat;
import androidx.core.view.ViewCompat;
import com.leaone.btcontrol.zrclistview.R;
import java.util.ArrayList;
import java.util.List;
import zrc.util.APIUtil;
import zrc.widget.ZrcListView;

/* loaded from: classes.dex */
public abstract class ZrcAbsListView extends ZrcAdapterView<ListAdapter> implements ViewTreeObserver.OnTouchModeChangeListener {
    private static final int INVALID_POINTER = -1;
    static final int LAYOUT_FORCE_BOTTOM = 3;
    static final int LAYOUT_FORCE_TOP = 1;
    static final int LAYOUT_NORMAL = 0;
    public static final int[] NOTHING = {0};
    static final int TOUCH_MODE_DONE_WAITING = 2;
    static final int TOUCH_MODE_DOWN = 0;
    static final int TOUCH_MODE_FLING = 4;
    static final int TOUCH_MODE_INVALID = -2;
    private static final int TOUCH_MODE_OFF = 1;
    private static final int TOUCH_MODE_ON = 0;
    static final int TOUCH_MODE_RESCROLL = 5;
    static final int TOUCH_MODE_REST = -1;
    static final int TOUCH_MODE_SCROLL = 3;
    static final int TOUCH_MODE_TAP = 1;
    private static final int TOUCH_MODE_UNKNOWN = -1;
    public static final int TRANSCRIPT_MODE_ALWAYS_SCROLL = 2;
    public static final int TRANSCRIPT_MODE_DISABLED = 0;
    public static final int TRANSCRIPT_MODE_NORMAL = 1;
    private boolean isLoadMoreOn;
    private boolean isLoadingMore;
    private boolean isRefreshing;
    private int mActivePointerId;
    ListAdapter mAdapter;
    boolean mAdapterHasStableIds;
    private int mCacheColorHint;
    boolean mCachingActive;
    boolean mCachingStarted;
    private Runnable mClearScrollingCache;
    AdapterDataSetObserver mDataSetObserver;
    protected float mDensity;
    boolean mDrawSelectorOnTop;
    protected int mFirstTopOffset;
    private FlingRunnable mFlingRunnable;
    protected boolean mIsAttached;
    private boolean mIsChildViewEnabled;
    final boolean[] mIsScrap;
    protected int mLastBottomOffset;
    private int mLastScrollState;
    private int mLastTouchMode;
    int mLastY;
    int mLayoutMode;
    Rect mListPadding;
    private Runnable mLongPressRunnable;
    private int mMaximumVelocity;
    private int mMinimumVelocity;
    int mMotionCorrection;
    int mMotionPosition;
    int mMotionX;
    int mMotionY;
    private ZrcListView.OnScrollListener mOnScrollListener;
    private CheckForLongPress mPendingCheckForLongPress;
    private Runnable mPendingCheckForTap;
    private PerformClick mPerformClick;
    Runnable mPositionScrollAfterLayout;
    final RecycleBin mRecycler;
    private Runnable mResetRunnable;
    View mScrollDown;
    private int mScrollState;
    View mScrollUp;
    boolean mScrollingCacheEnabled;
    Drawable mSelector;
    int mSelectorPosition;
    Rect mSelectorRect;
    private boolean mSmoothScrollbarEnabled;
    private Rect mTouchFrame;
    int mTouchMode;
    private Runnable mTouchModeReset;
    private int mTouchSlop;
    private int mTranscriptMode;
    private float mVelocityScale;
    private VelocityTracker mVelocityTracker;
    private float mVerticalScrollFactor;
    int mWidthMeasureSpec;
    private Footable mZrcFooter;
    private Headable mZrcHeader;
    private ZrcListView.OnStartListener onLoadMoreStart;
    private ZrcListView.OnStartListener onRefreshStart;
    private ZrcListView.OnScrollStateListener onScrollStateListener;
    protected boolean showHeader;

    /* loaded from: classes.dex */
    public interface RecyclerListener {
        void onMovedToScrapHeap(View view);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchSetPressed(boolean z) {
    }

    abstract void fillGap(boolean z);

    abstract int findMotionRow(int i);

    int getFooterViewsCount() {
        return 0;
    }

    int getHeaderViewsCount() {
        return 0;
    }

    /* access modifiers changed from: protected */
    public void layoutChildren() {
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.ViewGroup
    public /* bridge */ /* synthetic */ void addView(View view) {
        super.addView(view);
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.ViewGroup
    public /* bridge */ /* synthetic */ void addView(View view, int i) {
        super.addView(view, i);
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.ViewGroup
    public /* bridge */ /* synthetic */ void addView(View view, int i, ViewGroup.LayoutParams layoutParams) {
        super.addView(view, i, layoutParams);
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.ViewGroup, android.view.ViewManager
    public /* bridge */ /* synthetic */ void addView(View view, ViewGroup.LayoutParams layoutParams) {
        super.addView(view, layoutParams);
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ int getCount() {
        return super.getCount();
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ View getEmptyView() {
        return super.getEmptyView();
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ int getFirstVisiblePosition() {
        return super.getFirstVisiblePosition();
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ Object getItemAtPosition(int i) {
        return super.getItemAtPosition(i);
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ long getItemIdAtPosition(int i) {
        return super.getItemIdAtPosition(i);
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ int getLastVisiblePosition() {
        return super.getLastVisiblePosition();
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ int getPositionForView(View view) {
        return super.getPositionForView(view);
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.ViewGroup
    public /* bridge */ /* synthetic */ void removeAllViews() {
        super.removeAllViews();
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.ViewGroup, android.view.ViewManager
    public /* bridge */ /* synthetic */ void removeView(View view) {
        super.removeView(view);
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.ViewGroup
    public /* bridge */ /* synthetic */ void removeViewAt(int i) {
        super.removeViewAt(i);
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ void setEmptyView(View view) {
        super.setEmptyView(view);
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.View
    public /* bridge */ /* synthetic */ void setFocusable(boolean z) {
        super.setFocusable(z);
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.View
    public /* bridge */ /* synthetic */ void setFocusableInTouchMode(boolean z) {
        super.setFocusableInTouchMode(z);
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.View
    public /* bridge */ /* synthetic */ void setOnClickListener(View.OnClickListener onClickListener) {
        super.setOnClickListener(onClickListener);
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ void setOnItemClickListener(ZrcListView.OnItemClickListener onItemClickListener) {
        super.setOnItemClickListener(onItemClickListener);
    }

    @Override // zrc.widget.ZrcAdapterView
    public /* bridge */ /* synthetic */ void setOnItemLongClickListener(ZrcListView.OnItemLongClickListener onItemLongClickListener) {
        super.setOnItemLongClickListener(onItemLongClickListener);
    }

    public ZrcAbsListView(Context context) {
        super(context);
        this.mTouchMode = -1;
        this.mLayoutMode = 0;
        this.mLastTouchMode = -1;
        this.mActivePointerId = -1;
        this.mRecycler = new RecycleBin();
        this.mIsScrap = new boolean[1];
        this.showHeader = false;
        this.mFirstTopOffset = 0;
        this.mLastBottomOffset = 0;
        this.mDensity = 0.0f;
        this.mDrawSelectorOnTop = false;
        this.mSelectorPosition = -1;
        this.mSelectorRect = new Rect();
        this.mListPadding = new Rect();
        this.mWidthMeasureSpec = 0;
        this.mSmoothScrollbarEnabled = true;
        this.mLastScrollState = 0;
        this.mVelocityScale = 1.0f;
        this.mScrollState = 0;
        this.isLoadingMore = false;
        this.isLoadMoreOn = false;
        this.isRefreshing = false;
        this.mResetRunnable = new Runnable() { // from class: zrc.widget.ZrcAbsListView.1
            @Override // java.lang.Runnable
            public void run() {
                ZrcAbsListView.this.mZrcHeader.stateChange(0, null);
            }
        };
        initAbsListView();
    }

    public ZrcAbsListView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 16842858);
    }

    public ZrcAbsListView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mTouchMode = -1;
        this.mLayoutMode = 0;
        this.mLastTouchMode = -1;
        this.mActivePointerId = -1;
        this.mRecycler = new RecycleBin();
        this.mIsScrap = new boolean[1];
        this.showHeader = false;
        this.mFirstTopOffset = 0;
        this.mLastBottomOffset = 0;
        this.mDensity = 0.0f;
        this.mDrawSelectorOnTop = false;
        this.mSelectorPosition = -1;
        this.mSelectorRect = new Rect();
        this.mListPadding = new Rect();
        this.mWidthMeasureSpec = 0;
        this.mSmoothScrollbarEnabled = true;
        this.mLastScrollState = 0;
        this.mVelocityScale = 1.0f;
        this.mScrollState = 0;
        this.isLoadingMore = false;
        this.isLoadMoreOn = false;
        this.isRefreshing = false;
        this.mResetRunnable = new Runnable() { // from class: zrc.widget.ZrcAbsListView.1
            @Override // java.lang.Runnable
            public void run() {
                ZrcAbsListView.this.mZrcHeader.stateChange(0, null);
            }
        };
        initAbsListView();
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.ZrcAbsListView, i, 0);
        Drawable drawable = obtainStyledAttributes.getDrawable(R.styleable.ZrcAbsListView_android_listSelector);
        if (drawable != null) {
            setSelector(drawable);
        }
        this.mDrawSelectorOnTop = obtainStyledAttributes.getBoolean(R.styleable.ZrcAbsListView_android_drawSelectorOnTop, false);
        setScrollingCacheEnabled(obtainStyledAttributes.getBoolean(R.styleable.ZrcAbsListView_android_scrollingCache, true));
        setTranscriptMode(obtainStyledAttributes.getInt(R.styleable.ZrcAbsListView_android_transcriptMode, 0));
        setCacheColorHint(obtainStyledAttributes.getColor(R.styleable.ZrcAbsListView_android_cacheColorHint, 0));
        setSmoothScrollbarEnabled(obtainStyledAttributes.getBoolean(R.styleable.ZrcAbsListView_android_smoothScrollbar, true));
        obtainStyledAttributes.recycle();
    }

    static int getDistance(Rect rect, Rect rect2, int i) {
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        if (i == 1 || i == 2) {
            i2 = rect.right + (rect.width() / 2);
            i4 = (rect.height() / 2) + rect.top;
            i5 = rect2.left + (rect2.width() / 2);
            i7 = rect2.top;
            i6 = rect2.height() / 2;
        } else if (i != 17) {
            if (i == 33) {
                i2 = rect.left + (rect.width() / 2);
                i4 = rect.top;
                i5 = rect2.left + (rect2.width() / 2);
                i3 = rect2.bottom;
            } else if (i == 66) {
                i2 = rect.right;
                i4 = (rect.height() / 2) + rect.top;
                i5 = rect2.left;
                i7 = rect2.top;
                i6 = rect2.height() / 2;
            } else if (i == 130) {
                i2 = rect.left + (rect.width() / 2);
                i4 = rect.bottom;
                i5 = rect2.left + (rect2.width() / 2);
                i3 = rect2.top;
            } else {
                throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT, FOCUS_FORWARD, FOCUS_BACKWARD}.");
            }
            int i8 = i5 - i2;
            int i9 = i3 - i4;
            return (i9 * i9) + (i8 * i8);
        } else {
            i2 = rect.left;
            i4 = (rect.height() / 2) + rect.top;
            i5 = rect2.right;
            i7 = rect2.top;
            i6 = rect2.height() / 2;
        }
        i3 = i6 + i7;
        int i8 = i5 - i2;
        int i9 = i3 - i4;
        return (i9 * i9) + (i8 * i8);
    }

    static View retrieveFromScrap(ArrayList<View> arrayList, int i) {
        int size = arrayList.size();
        if (size <= 0) {
            return null;
        }
        for (int i2 = 0; i2 < size; i2++) {
            View view = arrayList.get(i2);
            if (((LayoutParams) view.getLayoutParams()).scrappedFromPosition == i) {
                arrayList.remove(i2);
                return view;
            }
        }
        return arrayList.remove(size - 1);
    }

    private void initAbsListView() {
        setClickable(true);
        setFocusableInTouchMode(true);
        setWillNotDraw(false);
        setAlwaysDrawnWithCacheEnabled(false);
        setScrollingCacheEnabled(true);
        ViewConfiguration viewConfiguration = ViewConfiguration.get(getContext());
        this.mTouchSlop = viewConfiguration.getScaledTouchSlop();
        this.mMinimumVelocity = viewConfiguration.getScaledMinimumFlingVelocity();
        this.mMaximumVelocity = viewConfiguration.getScaledMaximumFlingVelocity();
        this.mDensity = getResources().getDisplayMetrics().density;
    }

    public void setAdapter(ListAdapter listAdapter) {
        if (listAdapter != null) {
            this.mAdapterHasStableIds = this.mAdapter.hasStableIds();
        }
    }

    @Override // zrc.widget.ZrcAdapterView
    public boolean performItemClick(View view, int i, long j) {
        return super.performItemClick(view, i, j) | false;
    }

    @ViewDebug.ExportedProperty
    public boolean isSmoothScrollbarEnabled() {
        return this.mSmoothScrollbarEnabled;
    }

    public void setSmoothScrollbarEnabled(boolean z) {
        this.mSmoothScrollbarEnabled = z;
    }

    public void setOnScrollListener(ZrcListView.OnScrollListener onScrollListener) {
        this.mOnScrollListener = onScrollListener;
        invokeOnItemScrollListener();
    }

    void invokeOnItemScrollListener() {
        ZrcListView.OnScrollListener onScrollListener = this.mOnScrollListener;
        if (onScrollListener != null) {
            onScrollListener.onScroll(this, this.mFirstPosition, getChildCount(), this.mItemCount);
        }
        onScrollChanged(0, 0, 0, 0);
    }

    @ViewDebug.ExportedProperty
    public boolean isScrollingCacheEnabled() {
        return this.mScrollingCacheEnabled;
    }

    public void setScrollingCacheEnabled(boolean z) {
        if (this.mScrollingCacheEnabled && !z) {
            clearScrollingCache();
        }
        this.mScrollingCacheEnabled = z;
    }

    @Override // android.view.View
    public void getFocusedRect(Rect rect) {
        super.getFocusedRect(rect);
    }

    private void useDefaultSelector() {
        setSelector(getResources().getDrawable(17301602));
    }

    void requestLayoutIfNecessary() {
        if (getChildCount() > 0) {
            resetList();
            requestLayout();
            invalidate();
        }
    }

    /* access modifiers changed from: protected */
    @Override // android.view.View
    public void onFocusChanged(boolean z, int i, Rect rect) {
        super.onFocusChanged(z, i, rect);
        if (z && !isInTouchMode() && !this.mIsAttached && this.mAdapter != null) {
            this.mDataChanged = true;
            this.mOldItemCount = this.mItemCount;
            this.mItemCount = this.mAdapter.getCount();
        }
    }

    @Override // android.view.ViewParent, android.view.View
    public void requestLayout() {
        if (!this.mBlockLayoutRequests && !this.mInLayout) {
            super.requestLayout();
        }
    }

    /* access modifiers changed from: package-private */
    public void resetList() {
        removeAllViewsInLayout();
        this.mFirstPosition = 0;
        this.mFirstTop = this.mFirstTopOffset + this.mListPadding.top;
        this.mDataChanged = false;
        this.mPositionScrollAfterLayout = null;
        this.mSelectorPosition = -1;
        this.mSelectorRect.setEmpty();
        invalidate();
    }

    @Override // android.view.View
    protected int computeVerticalScrollExtent() {
        int childCount = getChildCount();
        if (childCount <= 0) {
            return 0;
        }
        if (!this.mSmoothScrollbarEnabled) {
            return 1;
        }
        int height = ((getHeight() - this.mFirstTopOffset) - this.mLastBottomOffset) * 10;
        int i = this.mItemCount;
        int i2 = (childCount * height) / i;
        View childAt = getChildAt(0);
        int top = childAt.getTop();
        int height2 = childAt.getHeight();
        if (height2 > 0 && top < 0) {
            i2 += ((top * height) / height2) / i;
        }
        View childAt2 = getChildAt(childCount - 1);
        int bottom = childAt2.getBottom();
        int height3 = childAt2.getHeight();
        return (height3 <= 0 || bottom <= getHeight()) ? i2 : i2 - ((((bottom - getHeight()) * height) / height3) / i);
    }

    @Override // android.view.View
    protected int computeVerticalScrollOffset() {
        int i = this.mFirstPosition;
        int childCount = getChildCount();
        int scrollY = getScrollY();
        int i2 = 0;
        if (i >= 0 && childCount > 0) {
            if (this.mSmoothScrollbarEnabled) {
                View childAt = getChildAt(0);
                int top = childAt.getTop() - this.mFirstTopOffset;
                int height = childAt.getHeight();
                int height2 = ((getHeight() - this.mFirstTopOffset) - this.mLastBottomOffset) * 10;
                int i3 = this.mItemCount;
                if (height > 0) {
                    int i4 = this.mFirstTopOffset;
                    return Math.max((((i * height2) - ((top * height2) / height)) / i3) + (i4 * 10) + (scrollY * 10), i4 * 10);
                }
            } else {
                int i5 = this.mItemCount;
                if (i != 0) {
                    if (i + childCount == i5) {
                        i2 = i5;
                    } else {
                        i2 = (childCount / 2) + i;
                    }
                }
                return (int) (((float) i) + (((float) childCount) * (((float) i2) / ((float) i5))));
            }
        }
        return 0;
    }

    @Override // android.view.View
    protected int computeVerticalScrollRange() {
        if (this.mSmoothScrollbarEnabled) {
            return Math.max(getHeight() * 10, 0);
        }
        return this.mItemCount;
    }

    /* access modifiers changed from: protected */
    @Override // android.view.View
    public void onMeasure(int i, int i2) {
        if (this.mSelector == null) {
            useDefaultSelector();
        }
        Rect rect = this.mListPadding;
        rect.left = getPaddingLeft();
        rect.top = getPaddingTop();
        rect.right = getPaddingRight();
        rect.bottom = getPaddingBottom();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        this.mInLayout = true;
        if (z) {
            int childCount = getChildCount();
            for (int i5 = 0; i5 < childCount; i5++) {
                getChildAt(i5).forceLayout();
            }
            this.mRecycler.markChildrenDirty();
        }
        layoutChildren();
        this.mInLayout = false;
    }

    void updateScrollIndicators() {
        int i = 4;
        boolean z = true;
        if (this.mScrollUp != null) {
            boolean z2 = this.mFirstPosition > 0;
            if (!z2 && getChildCount() > 0) {
                z2 = getChildAt(0).getTop() < this.mListPadding.top;
            }
            this.mScrollUp.setVisibility(z2 ? 0 : 4);
        }
        if (this.mScrollDown != null) {
            int childCount = getChildCount();
            boolean z3 = this.mFirstPosition + childCount < this.mItemCount;
            if (!z3 && childCount > 0) {
                if (getChildAt(childCount - 1).getBottom() <= getBottom() - this.mListPadding.bottom) {
                    z = false;
                }
                z3 = z;
            }
            View view = this.mScrollDown;
            if (z3) {
                i = 0;
            }
            view.setVisibility(i);
        }
    }

    public int getListPaddingTop() {
        return this.mListPadding.top;
    }

    public int getListPaddingBottom() {
        return this.mListPadding.bottom;
    }

    public int getListPaddingLeft() {
        return this.mListPadding.left;
    }

    public int getListPaddingRight() {
        return this.mListPadding.right;
    }

    View obtainView(int i, boolean[] zArr) {
        View view;
        LayoutParams layoutParams;
        zArr[0] = false;
        View transientStateView = this.mRecycler.getTransientStateView(i);
        if (transientStateView == null) {
            transientStateView = this.mRecycler.getScrapView(i);
        }
        if (transientStateView != null) {
            view = this.mAdapter.getView(i, transientStateView, this);
            if (view != transientStateView) {
                this.mRecycler.addScrapView(transientStateView, i);
                int i2 = this.mCacheColorHint;
                if (i2 != 0) {
                    view.setDrawingCacheBackgroundColor(i2);
                }
            } else {
                zArr[0] = true;
            }
        } else {
            view = this.mAdapter.getView(i, null, this);
            int i3 = this.mCacheColorHint;
            if (i3 != 0) {
                view.setDrawingCacheBackgroundColor(i3);
            }
        }
        if (this.mAdapterHasStableIds) {
            ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
            if (layoutParams2 == null) {
                layoutParams = (LayoutParams) generateDefaultLayoutParams();
            } else if (!checkLayoutParams(layoutParams2)) {
                layoutParams = (LayoutParams) generateLayoutParams(layoutParams2);
            } else {
                layoutParams = (LayoutParams) layoutParams2;
            }
            layoutParams.itemId = this.mAdapter.getItemId(i);
            view.setLayoutParams(layoutParams);
        }
        return view;
    }

    void positionSelector(int i, View view) {
        if (i != -1) {
            this.mSelectorPosition = i;
        }
        Rect rect = this.mSelectorRect;
        invalidate(rect);
        rect.set(view.getLeft(), view.getTop(), view.getRight(), view.getBottom());
        invalidate(rect);
        boolean z = this.mIsChildViewEnabled;
        if (view.isEnabled() != z) {
            this.mIsChildViewEnabled = !z;
        }
    }

    /* access modifiers changed from: protected */
    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(Canvas canvas) {
        int i;
        Headable headable = this.mZrcHeader;
        int childCount = getChildCount();
        boolean z = true;
        if (headable != null) {
            int i2 = this.mFirstPosition;
            if (childCount == 0) {
                i = this.mFirstTop;
            } else {
                i = getChildAt(0).getTop();
            }
            Rect rect = this.mListPadding;
            int i3 = rect.top;
            if ((i2 == 0 && i >= i3) && headable.draw(canvas, rect.left, i3 + this.mFirstTopOffset, getWidth() - rect.right, i)) {
                postInvalidate(rect.left, rect.top, getWidth() - rect.right, i);
            }
        }
        Footable footable = this.mZrcFooter;
        if (childCount > 0 && ((this.isRefreshing || this.isLoadingMore) && footable != null && this.mFirstPosition + childCount == this.mItemCount)) {
            int bottom = getChildAt(childCount - 1).getBottom();
            Rect rect2 = this.mListPadding;
            if (childCount != this.mItemCount || (bottom - this.mFirstTop) - this.mFirstTopOffset >= getHeight()) {
                z = false;
            }
            int height = getHeight() - rect2.bottom;
            if (bottom < height) {
                if (footable.draw(canvas, rect2.left, bottom, getWidth() - rect2.right, z ? footable.getHeight() + bottom : height - this.mLastBottomOffset)) {
                    postInvalidate(rect2.left, rect2.top, getWidth() - rect2.right, height - this.mLastBottomOffset);
                }
            }
        }
        boolean z2 = this.mDrawSelectorOnTop;
        if (!z2) {
            drawSelector(canvas);
        }
        super.dispatchDraw(canvas);
        if (z2) {
            drawSelector(canvas);
        }
    }

    @Override // android.view.View
    protected int getLeftPaddingOffset() {
        return getPaddingLeft();
    }

    @Override // android.view.View
    protected int getTopPaddingOffset() {
        return getPaddingTop();
    }

    @Override // android.view.View
    protected int getRightPaddingOffset() {
        return getPaddingRight();
    }

    @Override // android.view.View
    protected int getBottomPaddingOffset() {
        return getPaddingBottom();
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        if (getChildCount() > 0) {
            this.mDataChanged = true;
        }
    }

    boolean touchModeDrawsInPressedState() {
        int i = this.mTouchMode;
        return i == 1 || i == 2;
    }

    boolean shouldShowSelector() {
        return !isInTouchMode() || (touchModeDrawsInPressedState() && isPressed());
    }

    private void drawSelector(Canvas canvas) {
        if (!this.mSelectorRect.isEmpty()) {
            Drawable drawable = this.mSelector;
            drawable.setBounds(this.mSelectorRect);
            drawable.draw(canvas);
        }
    }

    public void setDrawSelectorOnTop(boolean z) {
        this.mDrawSelectorOnTop = z;
    }

    public void setSelector(int i) {
        setSelector(getResources().getDrawable(i));
    }

    public Drawable getSelector() {
        return this.mSelector;
    }

    public void setSelector(Drawable drawable) {
        Drawable drawable2 = this.mSelector;
        if (drawable2 != null) {
            drawable2.setCallback(null);
            unscheduleDrawable(this.mSelector);
        }
        this.mSelector = drawable;
        drawable.setCallback(this);
        updateSelectorState();
    }

    public void setScrollIndicators(View view, View view2) {
        this.mScrollUp = view;
        this.mScrollDown = view2;
    }

    void updateSelectorState() {
        if (this.mSelector == null) {
            return;
        }
        if (shouldShowSelector()) {
            this.mSelector.setState(getDrawableState());
        } else {
            this.mSelector.setState(NOTHING);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        updateSelectorState();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected int[] onCreateDrawableState(int i) {
        if (this.mIsChildViewEnabled) {
            return super.onCreateDrawableState(i);
        }
        int i2 = ENABLED_STATE_SET[0];
        int[] onCreateDrawableState = super.onCreateDrawableState(i + 1);
        int length = onCreateDrawableState.length - 1;
        while (true) {
            if (length < 0) {
                length = -1;
                break;
            } else if (onCreateDrawableState[length] == i2) {
                break;
            } else {
                length--;
            }
        }
        if (length >= 0) {
            System.arraycopy(onCreateDrawableState, length + 1, onCreateDrawableState, length, (onCreateDrawableState.length - length) - 1);
        }
        return onCreateDrawableState;
    }

    @Override // android.view.View
    public boolean verifyDrawable(Drawable drawable) {
        return this.mSelector == drawable || super.verifyDrawable(drawable);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void jumpDrawablesToCurrentState() {
        Drawable drawable;
        super.jumpDrawablesToCurrentState();
        if (APIUtil.isSupport(11) && (drawable = this.mSelector) != null) {
            drawable.jumpToCurrentState();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.mAdapter != null && this.mDataSetObserver == null) {
            AdapterDataSetObserver adapterDataSetObserver = new AdapterDataSetObserver();
            this.mDataSetObserver = adapterDataSetObserver;
            this.mAdapter.registerDataSetObserver(adapterDataSetObserver);
            this.mDataChanged = true;
            this.mOldItemCount = this.mItemCount;
            this.mItemCount = this.mAdapter.getCount();
        }
        setPressed(false);
        this.mIsAttached = true;
    }

    /* access modifiers changed from: protected */
    @Override // zrc.widget.ZrcAdapterView, android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        AdapterDataSetObserver adapterDataSetObserver;
        super.onDetachedFromWindow();
        this.mRecycler.clear();
        ListAdapter listAdapter = this.mAdapter;
        if (!(listAdapter == null || (adapterDataSetObserver = this.mDataSetObserver) == null)) {
            listAdapter.unregisterDataSetObserver(adapterDataSetObserver);
            this.mDataSetObserver = null;
        }
        Runnable runnable = this.mClearScrollingCache;
        if (runnable != null) {
            removeCallbacks(runnable);
        }
        PerformClick performClick = this.mPerformClick;
        if (performClick != null) {
            removeCallbacks(performClick);
        }
        Runnable runnable2 = this.mTouchModeReset;
        if (runnable2 != null) {
            removeCallbacks(runnable2);
            this.mTouchModeReset.run();
        }
        this.mIsAttached = false;
    }

    @Override // android.view.View
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        int i = !isInTouchMode();
        if (!z) {
            setChildrenDrawingCacheEnabled(false);
        } else {
            int i2 = this.mLastTouchMode;
            if (!(i == i2 || i2 == -1 || i == 1)) {
                this.mLayoutMode = 0;
                layoutChildren();
            }
        }
        this.mLastTouchMode = i;
    }

    boolean performLongPress(View view, int i, long j) {
        boolean onItemLongClick = this.mOnItemLongClickListener != null ? this.mOnItemLongClickListener.onItemLongClick((ZrcListView) this, view, i, j) : false;
        if (onItemLongClick) {
            performHapticFeedback(0);
        }
        return onItemLongClick;
    }

    public int pointToPosition(int i, int i2) {
        Rect rect = this.mTouchFrame;
        if (rect == null) {
            rect = new Rect();
            this.mTouchFrame = rect;
        }
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            View childAt = getChildAt(childCount);
            if (childAt.getVisibility() == 0) {
                childAt.getHitRect(rect);
                if (rect.contains(i, i2)) {
                    return this.mFirstPosition + childCount;
                }
            }
        }
        return -1;
    }

    public long pointToRowId(int i, int i2) {
        int pointToPosition = pointToPosition(i, i2);
        if (pointToPosition >= 0) {
            return this.mAdapter.getItemId(pointToPosition);
        }
        return Long.MIN_VALUE;
    }

    private boolean startScrollIfNeeded(int i, int i2) {
        View childAt;
        int abs = Math.abs(i - this.mMotionX);
        int i3 = i2 - this.mMotionY;
        int abs2 = Math.abs(i3);
        int i4 = this.mTouchSlop;
        if (abs > i4 || abs2 > i4) {
            if (abs2 > abs * 2) {
                createScrollingCache();
                this.mTouchMode = 3;
                int i5 = this.mTouchSlop;
                if (i3 <= 0) {
                    i5 = -i5;
                }
                this.mMotionCorrection = i5;
                setPressed(false);
                if (getChildCount() > 0 && (childAt = getChildAt(this.mMotionPosition - this.mFirstPosition)) != null) {
                    childAt.setPressed(false);
                }
                this.mSelectorPosition = -1;
                reportScrollStateChange(1);
                ViewParent parent = getParent();
                if (parent != null) {
                    parent.requestDisallowInterceptTouchEvent(true);
                }
                scrollIfNeeded(i, i2);
                return true;
            }
            this.mTouchMode = -2;
        }
        return false;
    }

    private void scrollIfNeeded(int i, int i2) {
        VelocityTracker velocityTracker;
        ViewParent parent;
        int i3 = i2 - this.mMotionY;
        int i4 = i3 - this.mMotionCorrection;
        int i5 = this.mLastY;
        int i6 = i5 != Integer.MIN_VALUE ? i2 - i5 : i4;
        if (this.mTouchMode == 3 && i2 != i5) {
            if (Math.abs(i3) > this.mTouchSlop && (parent = getParent()) != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
            boolean z = false;
            if (i6 != 0) {
                z = trackMotionScroll(i4, i6);
            }
            if (z && (velocityTracker = this.mVelocityTracker) != null) {
                velocityTracker.clear();
            }
            this.mMotionX = i;
            this.mMotionY = i2;
            this.mLastY = i2;
        }
    }

    @Override // android.view.ViewTreeObserver.OnTouchModeChangeListener
    public void onTouchModeChanged(boolean z) {
        if (z) {
            if (getHeight() > 0 && getChildCount() > 0) {
                layoutChildren();
            }
            updateSelectorState();
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        try {
            if (!isEnabled()) {
                if (isClickable() || isLongClickable()) {
                    return true;
                }
                return false;
            } else if (!this.mIsAttached) {
                return false;
            } else {
                initVelocityTrackerIfNotExists();
                this.mVelocityTracker.addMovement(motionEvent);
                int actionMasked = motionEvent.getActionMasked();
                if (actionMasked == 0) {
                    onTouchDown(motionEvent);
                } else if (actionMasked == 1) {
                    onTouchUp(motionEvent);
                } else if (actionMasked == 2) {
                    onTouchMove(motionEvent);
                } else if (actionMasked == 3) {
                    onTouchCancel();
                } else if (actionMasked == 5) {
                    int actionIndex = motionEvent.getActionIndex();
                    int pointerId = motionEvent.getPointerId(actionIndex);
                    int x = (int) motionEvent.getX(actionIndex);
                    int y = (int) motionEvent.getY(actionIndex);
                    this.mMotionCorrection = 0;
                    this.mActivePointerId = pointerId;
                    this.mMotionX = x;
                    this.mMotionY = y;
                    int pointToPosition = pointToPosition(x, y);
                    if (pointToPosition >= 0) {
                        this.mMotionPosition = pointToPosition;
                    }
                    this.mLastY = y;
                } else if (actionMasked == 6) {
                    onSecondaryPointerUp(motionEvent);
                    int i = this.mMotionX;
                    int i2 = this.mMotionY;
                    int pointToPosition2 = pointToPosition(i, i2);
                    if (pointToPosition2 >= 0) {
                        this.mMotionPosition = pointToPosition2;
                    }
                    this.mLastY = i2;
                }
                return true;
            }
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    private void onTouchDown(MotionEvent motionEvent) {
        this.mActivePointerId = motionEvent.getPointerId(0);
        int x = (int) motionEvent.getX();
        int y = (int) motionEvent.getY();
        int pointToPosition = pointToPosition(x, y);
        if (!this.mDataChanged) {
            int i = this.mTouchMode;
            if (i == 4 || i == 5) {
                createScrollingCache();
                this.mFlingRunnable.mScroller.abortAnimation();
                this.mTouchMode = 3;
                this.mMotionCorrection = 0;
                pointToPosition = findMotionRow(y);
            } else if (pointToPosition < 0 || !getAdapter().isEnabled(pointToPosition)) {
                createScrollingCache();
                this.mTouchMode = 3;
                this.mMotionCorrection = 0;
                pointToPosition = findMotionRow(y);
            } else {
                this.mTouchMode = 0;
                if (this.mPendingCheckForTap == null) {
                    this.mPendingCheckForTap = new CheckForTap();
                }
                postDelayed(this.mPendingCheckForTap, (long) ViewConfiguration.getTapTimeout());
            }
        }
        this.mMotionX = x;
        this.mMotionY = y;
        this.mMotionPosition = pointToPosition;
        this.mLastY = Integer.MIN_VALUE;
    }

    private void onTouchMove(MotionEvent motionEvent) {
        if (this.mTouchMode == -2) {
            this.mTouchMode = 3;
        }
        int findPointerIndex = motionEvent.findPointerIndex(this.mActivePointerId);
        if (findPointerIndex == -1) {
            findPointerIndex = 0;
            this.mActivePointerId = motionEvent.getPointerId(0);
        }
        if (this.mDataChanged) {
            layoutChildren();
        }
        int x = (int) motionEvent.getX(findPointerIndex);
        int y = (int) motionEvent.getY(findPointerIndex);
        int i = this.mTouchMode;
        if (i == 0 || i == 1 || i == 2) {
            startScrollIfNeeded(x, y);
        } else if (i == 3) {
            scrollIfNeeded(x, y);
        }
    }

    private void onTouchUp(MotionEvent motionEvent) {
        final View view;
        Drawable current;
        int i = this.mTouchMode;
        if (i == 0 || i == 1 || i == 2) {
            int i2 = this.mMotionPosition;
            if (getChildCount() == 0) {
                view = null;
            } else {
                view = getChildAt(i2 - this.mFirstPosition);
            }
            if (view != null) {
                if (this.mTouchMode != 0) {
                    view.setPressed(false);
                }
                float x = motionEvent.getX();
                if ((x > ((float) this.mListPadding.left) && x < ((float) (getWidth() - this.mListPadding.right))) && !view.hasFocusable()) {
                    if (this.mPerformClick == null) {
                        this.mPerformClick = new PerformClick();
                    }
                    final PerformClick performClick = this.mPerformClick;
                    performClick.mClickMotionPosition = i2;
                    performClick.rememberWindowAttachCount();
                    int i3 = this.mTouchMode;
                    if (i3 == 0 || i3 == 1) {
                        this.mLayoutMode = 0;
                        if (this.mDataChanged || !this.mAdapter.isEnabled(i2)) {
                            this.mTouchMode = -1;
                            updateSelectorState();
                            return;
                        }
                        this.mTouchMode = 1;
                        view.setPressed(true);
                        positionSelector(this.mMotionPosition, view);
                        setPressed(true);
                        Drawable drawable = this.mSelector;
                        if (!(drawable == null || (current = drawable.getCurrent()) == null || !(current instanceof TransitionDrawable))) {
                            ((TransitionDrawable) current).resetTransition();
                        }
                        Runnable runnable = this.mTouchModeReset;
                        if (runnable != null) {
                            removeCallbacks(runnable);
                        }
                        AnonymousClass2 r0 = new Runnable() { // from class: zrc.widget.ZrcAbsListView.2
                            @Override // java.lang.Runnable
                            public void run() {
                                ZrcAbsListView.this.mTouchModeReset = null;
                                ZrcAbsListView.this.mTouchMode = -1;
                                view.setPressed(false);
                                ZrcAbsListView.this.setPressed(false);
                                ZrcAbsListView.this.invalidate();
                                if (!ZrcAbsListView.this.mDataChanged && ZrcAbsListView.this.mIsAttached) {
                                    performClick.run();
                                }
                            }
                        };
                        this.mTouchModeReset = r0;
                        postDelayed(r0, (long) ViewConfiguration.getPressedStateDuration());
                        return;
                    } else if (!this.mDataChanged && this.mAdapter.isEnabled(i2)) {
                        performClick.run();
                    }
                }
            }
            this.mTouchMode = -1;
            updateSelectorState();
        } else if (i == 3) {
            if (this.mFlingRunnable == null) {
                this.mFlingRunnable = new FlingRunnable();
            }
            if (!this.mFlingRunnable.scrollToAdjustViewsUpOrDown()) {
                VelocityTracker velocityTracker = this.mVelocityTracker;
                velocityTracker.computeCurrentVelocity(1000, (float) this.mMaximumVelocity);
                int yVelocity = (int) (velocityTracker.getYVelocity(this.mActivePointerId) * this.mVelocityScale);
                if (Math.abs(yVelocity) > this.mMinimumVelocity) {
                    if (this.mFlingRunnable == null) {
                        this.mFlingRunnable = new FlingRunnable();
                    }
                    reportScrollStateChange(2);
                    this.mFlingRunnable.start(-yVelocity);
                } else {
                    this.mTouchMode = -1;
                    reportScrollStateChange(0);
                    FlingRunnable flingRunnable = this.mFlingRunnable;
                    if (flingRunnable != null) {
                        flingRunnable.endFling();
                    }
                }
            }
        }
        setPressed(false);
        invalidate();
        recycleVelocityTracker();
        this.mActivePointerId = -1;
    }

    private void onTouchCancel() {
        View view;
        this.mTouchMode = -1;
        setPressed(false);
        if (getChildCount() == 0) {
            view = null;
        } else {
            view = getChildAt(this.mMotionPosition - this.mFirstPosition);
        }
        if (view != null) {
            view.setPressed(false);
        }
        clearScrollingCache();
        recycleVelocityTracker();
        this.mSelectorPosition = -1;
        invalidate();
        this.mActivePointerId = -1;
        scrollToAdjustViewsUpOrDown();
    }

    protected void invalidateParentIfNeeded() {
        if (getParent() instanceof View) {
            ((View) getParent()).invalidate();
        }
    }

    @Override // android.view.View
    public boolean onGenericMotionEvent(MotionEvent motionEvent) {
        if (APIUtil.isSupport(12) && (motionEvent.getSource() & 2) != 0 && motionEvent.getAction() == 8 && this.mTouchMode == -1) {
            float axisValue = motionEvent.getAxisValue(9);
            if (axisValue != 0.0f) {
                int verticalScrollFactor = (int) (axisValue * getVerticalScrollFactor());
                if (!trackMotionScroll(verticalScrollFactor, verticalScrollFactor)) {
                    return true;
                }
            }
        }
        return super.onGenericMotionEvent(motionEvent);
    }

    protected float getVerticalScrollFactor() {
        if (this.mVerticalScrollFactor == 0.0f) {
            this.mVerticalScrollFactor = getResources().getDisplayMetrics().density * 64.0f;
        }
        return this.mVerticalScrollFactor;
    }

    @Override // android.view.View
    public void setScrollY(int i) {
        if (APIUtil.isSupport(14)) {
            super.setScrollY(i);
        } else {
            scrollTo(getScrollX(), i);
        }
    }

    private void initOrResetVelocityTracker() {
        VelocityTracker velocityTracker = this.mVelocityTracker;
        if (velocityTracker == null) {
            this.mVelocityTracker = VelocityTracker.obtain();
        } else {
            velocityTracker.clear();
        }
    }

    private void initVelocityTrackerIfNotExists() {
        if (this.mVelocityTracker == null) {
            this.mVelocityTracker = VelocityTracker.obtain();
        }
    }

    private void recycleVelocityTracker() {
        VelocityTracker velocityTracker = this.mVelocityTracker;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.mVelocityTracker = null;
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestDisallowInterceptTouchEvent(boolean z) {
        if (z) {
            recycleVelocityTracker();
        }
        super.requestDisallowInterceptTouchEvent(z);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (!this.mIsAttached) {
            return false;
        }
        int i = action & 255;
        if (i != 0) {
            if (i != 1) {
                if (i == 2) {
                    int i2 = this.mTouchMode;
                    if (i2 != -2 && i2 == 0) {
                        int findPointerIndex = motionEvent.findPointerIndex(this.mActivePointerId);
                        if (findPointerIndex == -1) {
                            this.mActivePointerId = motionEvent.getPointerId(0);
                            findPointerIndex = 0;
                        }
                        initVelocityTrackerIfNotExists();
                        this.mVelocityTracker.addMovement(motionEvent);
                        if (startScrollIfNeeded((int) motionEvent.getX(findPointerIndex), (int) motionEvent.getY(findPointerIndex))) {
                            return true;
                        }
                    }
                } else if (i != 3) {
                    if (i == 6) {
                        onSecondaryPointerUp(motionEvent);
                    }
                }
            }
            this.mTouchMode = -1;
            this.mActivePointerId = -1;
            recycleVelocityTracker();
            reportScrollStateChange(0);
        } else {
            int i3 = this.mTouchMode;
            int x = (int) motionEvent.getX();
            int y = (int) motionEvent.getY();
            this.mActivePointerId = motionEvent.getPointerId(0);
            int findMotionRow = findMotionRow(y);
            if (!(i3 == 4 || i3 == 5 || findMotionRow < 0)) {
                this.mMotionPosition = findMotionRow;
                this.mTouchMode = 0;
                clearScrollingCache();
            }
            this.mMotionX = x;
            this.mMotionY = y;
            this.mLastY = y;
            initOrResetVelocityTracker();
            this.mVelocityTracker.addMovement(motionEvent);
            if (i3 == 4 || i3 == 5) {
                return true;
            }
        }
        return false;
    }

    private void onSecondaryPointerUp(MotionEvent motionEvent) {
        int action = (motionEvent.getAction() & MotionEventCompat.ACTION_POINTER_INDEX_MASK) >> 8;
        if (motionEvent.getPointerId(action) == this.mActivePointerId) {
            int i = action == 0 ? 1 : 0;
            this.mMotionX = (int) motionEvent.getX(i);
            this.mMotionY = (int) motionEvent.getY(i);
            this.mMotionCorrection = 0;
            this.mActivePointerId = motionEvent.getPointerId(i);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void addTouchables(ArrayList<View> arrayList) {
        int childCount = getChildCount();
        int i = this.mFirstPosition;
        ListAdapter listAdapter = this.mAdapter;
        if (listAdapter != null) {
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = getChildAt(i2);
                if (listAdapter.isEnabled(i + i2)) {
                    arrayList.add(childAt);
                }
                childAt.addTouchables(arrayList);
            }
        }
    }

    void reportScrollStateChange(int i) {
        ZrcListView.OnScrollListener onScrollListener;
        if (i != this.mLastScrollState && (onScrollListener = this.mOnScrollListener) != null) {
            this.mLastScrollState = i;
            onScrollListener.onScrollStateChanged(this, i);
        }
    }

    protected void scrollToAdjustViewsUpOrDown() {
        FlingRunnable flingRunnable = this.mFlingRunnable;
        if (flingRunnable != null) {
            flingRunnable.scrollToAdjustViewsUpOrDown();
        }
    }

    public void setFriction(float f) {
        if (this.mFlingRunnable == null) {
            this.mFlingRunnable = new FlingRunnable();
        }
        this.mFlingRunnable.mScroller.setFriction(f);
    }

    public void setVelocityScale(float f) {
        this.mVelocityScale = f;
    }

    public void smoothScrollBy(int i, int i2) {
        smoothScrollBy(i, i2, false);
    }

    void smoothScrollBy(int i, int i2, boolean z) {
        if (this.mFlingRunnable == null) {
            this.mFlingRunnable = new FlingRunnable();
        }
        int i3 = this.mFirstPosition;
        int childCount = getChildCount();
        int i4 = i3 + childCount;
        int paddingTop = getPaddingTop();
        int height = getHeight() - getPaddingBottom();
        if (i == 0 || this.mItemCount == 0 || childCount == 0 || ((i3 == 0 && getChildAt(0).getTop() == paddingTop && i < 0) || (i4 == this.mItemCount && getChildAt(childCount - 1).getBottom() == height && i > 0))) {
            this.mFlingRunnable.endFling();
            return;
        }
        reportScrollStateChange(2);
        this.mFlingRunnable.startScroll(i, i2, z);
    }

    private void createScrollingCache() {
        if (this.mScrollingCacheEnabled && !this.mCachingStarted && !isSupportHardwareAccelerated()) {
            setChildrenDrawnWithCacheEnabled(true);
            setChildrenDrawingCacheEnabled(true);
            this.mCachingActive = true;
            this.mCachingStarted = true;
        }
    }

    /* access modifiers changed from: private */
    public void clearScrollingCache() {
        if (!isSupportHardwareAccelerated()) {
            if (this.mClearScrollingCache == null) {
                this.mClearScrollingCache = new Runnable() { // from class: zrc.widget.ZrcAbsListView.3
                    @Override // java.lang.Runnable
                    public void run() {
                        if (ZrcAbsListView.this.mCachingStarted) {
                            ZrcAbsListView zrcAbsListView = ZrcAbsListView.this;
                            zrcAbsListView.mCachingActive = false;
                            zrcAbsListView.mCachingStarted = false;
                            ZrcAbsListView.this.setChildrenDrawnWithCacheEnabled(false);
                            if ((ZrcAbsListView.this.getPersistentDrawingCache() & 2) == 0) {
                                ZrcAbsListView.this.setChildrenDrawingCacheEnabled(false);
                            }
                            if (!ZrcAbsListView.this.isAlwaysDrawnWithCacheEnabled()) {
                                ZrcAbsListView.this.invalidate();
                            }
                        }
                    }
                };
            }
            post(this.mClearScrollingCache);
        }
    }

    public void scrollListBy(int i) {
        int i2 = -i;
        trackMotionScroll(i2, i2);
    }

    public boolean canScrollList(int i) {
        int childCount = getChildCount();
        if (childCount == 0) {
            return false;
        }
        int i2 = this.mFirstPosition;
        Rect rect = this.mListPadding;
        if (i > 0) {
            int bottom = getChildAt(childCount - 1).getBottom();
            if (i2 + childCount < this.mItemCount || bottom > (getHeight() - rect.bottom) - this.mLastBottomOffset) {
                return true;
            }
            return false;
        }
        int top = getChildAt(0).getTop();
        if (i2 > 0 || top < rect.top + this.mFirstTopOffset) {
            return true;
        }
        return false;
    }

    boolean trackMotionScroll(int i, int i2) {
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        int i9;
        boolean z;
        int i10;
        ZrcListView.OnScrollStateListener onScrollStateListener;
        Footable footable;
        ZrcListView.OnStartListener onStartListener;
        int childCount = getChildCount();
        int i11 = this.mFirstPosition;
        if (childCount == 0) {
            i3 = this.mFirstTop;
        } else {
            i3 = getChildAt(0).getTop();
        }
        if (childCount == 0) {
            i4 = i3;
        } else {
            i4 = getChildAt(childCount - 1).getBottom();
        }
        int i12 = i11 + childCount;
        if (i12 >= this.mItemCount - 1 && !this.isRefreshing && !this.isLoadingMore && this.isLoadMoreOn && (onStartListener = this.onLoadMoreStart) != null) {
            this.isLoadingMore = true;
            onStartListener.onStart();
        }
        if ((this.isRefreshing || this.isLoadingMore) && (footable = this.mZrcFooter) != null) {
            i4 += footable.getHeight();
        }
        int paddingBottom = getPaddingBottom();
        int paddingTop = getPaddingTop();
        Rect rect = this.mListPadding;
        int i13 = 0 - i3;
        int height = i4 - (getHeight() - 0);
        int height2 = (getHeight() - paddingBottom) - paddingTop;
        if (i2 < 0) {
            i5 = Math.max(-(height2 - 1), i2);
        } else {
            i5 = Math.min(height2 - 1, i2);
        }
        Headable headable = this.mZrcHeader;
        boolean z2 = childCount == this.mItemCount && i4 - i3 < getHeight();
        int height3 = i3 - ((rect.top + this.mFirstTopOffset) + (this.showHeader ? headable.getHeight() : 0));
        if (z2) {
            i6 = i3 - rect.top;
        } else {
            i6 = (i4 - getHeight()) + rect.bottom + this.mLastBottomOffset;
        }
        boolean z3 = i11 == 0 && height3 > 0;
        boolean z4 = i12 == this.mItemCount && i6 < 0;
        boolean z5 = z3 && i5 > 0;
        boolean z6 = z4 && i5 <= 0;
        if (!z2 || !z5) {
            i7 = height;
        } else {
            i7 = height;
            if (this.mTouchMode == 5) {
                this.mTouchMode = 4;
                return true;
            }
        }
        if (z3 || z4) {
            if (this.mTouchMode == 3) {
                i5 = (int) (((float) i5) / 1.7f);
                if (headable != null && z3) {
                    int state = headable.getState();
                    if (height3 >= headable.getHeight()) {
                        if (state == 4 || state == 0) {
                            headable.stateChange(5, null);
                        }
                    } else if (state == 5 || state == 0) {
                        headable.stateChange(4, null);
                    }
                }
            }
            if (this.mTouchMode == 4) {
                if (z5) {
                    i5 = (int) (((float) i5) / 1.7f);
                    if (i3 - rect.top > getHeight() / 6) {
                        return true;
                    }
                } else if (z6 && !z3) {
                    i5 = (int) (((float) i5) / 1.7f);
                    if (i6 < (-getHeight()) / 6) {
                        return true;
                    }
                }
            } else if (i5 > 0) {
                if (i3 - rect.top > getHeight() / 2) {
                    return true;
                }
            } else if (i5 < 0 && !z3 && i6 < (-getHeight()) / 2) {
                return true;
            }
            ZrcListView.OnScrollStateListener onScrollStateListener2 = this.onScrollStateListener;
            if (!(onScrollStateListener2 == null || this.mScrollState == 0)) {
                this.mScrollState = 0;
                onScrollStateListener2.onChange(0);
            }
        } else {
            if (headable != null && headable.getState() == 4) {
                headable.stateChange(0, null);
            }
            if (i5 > 5) {
                ZrcListView.OnScrollStateListener onScrollStateListener3 = this.onScrollStateListener;
                if (!(onScrollStateListener3 == null || this.mScrollState == 2)) {
                    this.mScrollState = 2;
                    onScrollStateListener3.onChange(2);
                }
            } else if (!(i5 >= -5 || (onScrollStateListener = this.onScrollStateListener) == null || this.mScrollState == 1)) {
                this.mScrollState = 1;
                onScrollStateListener.onChange(1);
            }
        }
        boolean z7 = i5 < 0;
        int headerViewsCount = getHeaderViewsCount();
        int footerViewsCount = this.mItemCount - getFooterViewsCount();
        if (z7) {
            int i14 = -i5;
            i8 = 0;
            for (int i15 = 0; i15 < childCount; i15++) {
                View childAt = getChildAt(i15);
                if (childAt.getBottom() >= Math.min(0, i6) + i14) {
                    break;
                }
                i8++;
                int i16 = i11 + i15;
                if (i16 >= headerViewsCount && i16 < footerViewsCount) {
                    this.mRecycler.addScrapView(childAt, i16);
                }
            }
            z = true;
            i9 = 0;
        } else {
            int height4 = getHeight() - i5;
            int i17 = childCount - 1;
            int i18 = 0;
            i9 = 0;
            while (i17 >= 0) {
                View childAt2 = getChildAt(i17);
                if (childAt2.getTop() <= Math.max(0, height3) + height4) {
                    break;
                }
                i18++;
                int i19 = i11 + i17;
                if (i19 >= headerViewsCount && i19 < footerViewsCount) {
                    this.mRecycler.addScrapView(childAt2, i19);
                }
                i17--;
                i9 = i17;
            }
            i8 = i18;
            z = true;
        }
        this.mBlockLayoutRequests = z;
        if (i8 > 0) {
            detachViewsFromParent(i9, i8);
            this.mRecycler.removeSkippedScrap();
        }
        if (!awakenScrollBars()) {
            invalidate();
        }
        offsetChildrenTopAndBottom(i5);
        if (z7) {
            this.mFirstPosition += i8;
        }
        int abs = Math.abs(i5);
        if (i13 < abs || i7 < abs) {
            fillGap(z7);
        }
        if (getChildCount() == 0) {
            i10 = this.mFirstTop + i5;
        } else {
            i10 = getChildAt(0).getTop();
        }
        this.mFirstTop = i10;
        int i20 = this.mSelectorPosition;
        if (i20 != -1) {
            int i21 = i20 - this.mFirstPosition;
            if (i21 >= 0 && i21 < getChildCount()) {
                positionSelector(-1, getChildAt(i21));
            }
        } else {
            this.mSelectorRect.setEmpty();
        }
        this.mBlockLayoutRequests = false;
        invokeOnItemScrollListener();
        return false;
    }

    public void offsetChildrenTopAndBottom(int i) {
        int childCount = getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            getChildAt(i2).offsetTopAndBottom(i);
        }
    }

    int findClosestMotionRow(int i) {
        int childCount = getChildCount();
        if (childCount == 0) {
            return -1;
        }
        int findMotionRow = findMotionRow(i);
        return findMotionRow != -1 ? findMotionRow : (this.mFirstPosition + childCount) - 1;
    }

    public void invalidateViews() {
        this.mDataChanged = true;
        requestLayout();
        invalidate();
    }

    protected void handleDataChanged() {
        this.mRecycler.clearTransientStateViews();
        this.mSelectorPosition = -1;
    }

    @Override // android.view.ViewGroup
    protected ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new LayoutParams(-1, -2, 0);
    }

    @Override // android.view.ViewGroup
    protected ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new LayoutParams(layoutParams);
    }

    @Override // android.view.ViewGroup
    public LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new LayoutParams(getContext(), attributeSet);
    }

    @Override // android.view.ViewGroup
    protected boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof LayoutParams;
    }

    public int getTranscriptMode() {
        return this.mTranscriptMode;
    }

    public void setTranscriptMode(int i) {
        this.mTranscriptMode = i;
    }

    @Override // android.view.View
    public int getSolidColor() {
        return this.mCacheColorHint;
    }

    @ViewDebug.ExportedProperty(category = "drawing")
    public int getCacheColorHint() {
        return this.mCacheColorHint;
    }

    public void setCacheColorHint(int i) {
        if (i != this.mCacheColorHint) {
            this.mCacheColorHint = i;
            int childCount = getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                getChildAt(i2).setDrawingCacheBackgroundColor(i);
            }
            this.mRecycler.setCacheColorHint(i);
        }
    }

    public void reclaimViews(List<View> list) {
        int childCount = getChildCount();
        RecyclerListener recyclerListener = this.mRecycler.mRecyclerListener;
        for (int i = 0; i < childCount; i++) {
            View childAt = getChildAt(i);
            LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
            if (layoutParams != null && this.mRecycler.shouldRecycleViewType(layoutParams.viewType)) {
                list.add(childAt);
                if (recyclerListener != null) {
                    recyclerListener.onMovedToScrapHeap(childAt);
                }
            }
        }
        this.mRecycler.reclaimScrapViews(list);
        removeAllViewsInLayout();
    }

    public void startLoadMore() {
        this.isLoadingMore = false;
        this.isLoadMoreOn = true;
    }

    public void setLoadMoreSuccess() {
        this.isLoadingMore = false;
    }

    public void stopLoadMore() {
        this.isLoadingMore = false;
        this.isLoadMoreOn = false;
        FlingRunnable flingRunnable = this.mFlingRunnable;
        if (flingRunnable != null) {
            flingRunnable.scrollToAdjustViewsUpOrDown();
        }
    }

    public void refresh() {
        post(new Runnable() { // from class: zrc.widget.ZrcAbsListView.4
            @Override // java.lang.Runnable
            public void run() {
                if (ZrcAbsListView.this.mZrcHeader != null && ZrcAbsListView.this.mZrcHeader.getState() != 1 && ZrcAbsListView.this.onRefreshStart != null && ZrcAbsListView.this.mTouchMode == -1 && ZrcAbsListView.this.mFirstPosition == 0) {
                    int height = ZrcAbsListView.this.mZrcHeader.getHeight() + ZrcAbsListView.this.mFirstTopOffset;
                    if (ZrcAbsListView.this.mFlingRunnable == null) {
                        ZrcAbsListView.this.mFlingRunnable = new FlingRunnable();
                    }
                    ZrcAbsListView.this.isRefreshing = true;
                    ZrcAbsListView.this.onRefreshStart.onStart();
                    ZrcAbsListView.this.showHeader = true;
                    ZrcAbsListView.this.mZrcHeader.stateChange(1, null);
                    ZrcAbsListView.this.mFlingRunnable.startScroll(ZrcAbsListView.this.mFirstTop - height, ((int) (((float) Math.abs(height - ZrcAbsListView.this.mFirstTop)) / ZrcAbsListView.this.mDensity)) + 50, true);
                    ZrcAbsListView.this.mTouchMode = 5;
                }
            }
        });
    }

    protected void setRecyclerListener(RecyclerListener recyclerListener) {
        this.mRecycler.mRecyclerListener = recyclerListener;
    }

    public void setOnRefreshStartListener(ZrcListView.OnStartListener onStartListener) {
        this.onRefreshStart = onStartListener;
    }

    public void setOnLoadMoreStartListener(ZrcListView.OnStartListener onStartListener) {
        this.onLoadMoreStart = onStartListener;
    }

    public void setOnScrollStateListener(ZrcListView.OnScrollStateListener onScrollStateListener) {
        this.onScrollStateListener = onScrollStateListener;
    }

    public void setRefreshSuccess() {
        setRefreshSuccess("刷新成功");
    }

    public void setRefreshSuccess(String str) {
        setRefreshDone(str, 2);
    }

    public void setRefreshFail() {
        setRefreshFail("刷新失败");
    }

    public void setRefreshFail(String str) {
        setRefreshDone(str, 3);
    }

    public void reset() {
        Headable headable = this.mZrcHeader;
        if (headable != null) {
            headable.stateChange(0, "");
        }
    }

    private void setRefreshDone(String str, int i) {
        int i2;
        final Headable headable = this.mZrcHeader;
        if (headable != null) {
            boolean z = true;
            if (headable.getState() == 1) {
                this.isRefreshing = false;
                headable.stateChange(i, str);
                if (getChildCount() == 0) {
                    i2 = this.mFirstTop;
                } else {
                    i2 = getChildAt(0).getTop();
                }
                if (this.mFirstPosition <= 0 && i2 >= this.mListPadding.top + this.mFirstTopOffset + headable.getHeight()) {
                    z = false;
                }
                postDelayed(new Runnable() { // from class: zrc.widget.ZrcAbsListView.5
                    @Override // java.lang.Runnable
                    public void run() {
                        if (ZrcAbsListView.this.mFlingRunnable != null) {
                            ZrcAbsListView.this.showHeader = false;
                            if (!ZrcAbsListView.this.mFlingRunnable.scrollToAdjustViewsUpOrDown()) {
                                headable.stateChange(0, null);
                                return;
                            }
                            ZrcAbsListView zrcAbsListView = ZrcAbsListView.this;
                            zrcAbsListView.postDelayed(zrcAbsListView.mResetRunnable, 500);
                            return;
                        }
                        ZrcAbsListView zrcAbsListView2 = ZrcAbsListView.this;
                        zrcAbsListView2.postDelayed(zrcAbsListView2.mResetRunnable, 500);
                    }
                }, 1000);
                if (z) {
                    headable.toastResultInOtherWay(getContext(), i);
                }
            }
        }
    }

    public Headable getHeadable() {
        return this.mZrcHeader;
    }

    public void setHeadable(Headable headable) {
        this.mZrcHeader = headable;
    }

    public Footable getFootable() {
        return this.mZrcFooter;
    }

    public void setFootable(Footable footable) {
        this.mZrcFooter = footable;
    }

    public void setFirstTopOffset(int i) {
        this.mFirstTopOffset = i;
    }

    public void setLastBottomOffset(int i) {
        this.mLastBottomOffset = i;
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.mFirstPosition = this.mFirstPosition;
        return savedState;
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.getSuperState());
        this.mFirstPosition = savedState.mFirstPosition;
        requestLayout();
        FlingRunnable flingRunnable = this.mFlingRunnable;
        if (flingRunnable != null) {
            flingRunnable.scrollToAdjustViewsUpOrDown();
        }
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class SavedState extends View.BaseSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() { // from class: zrc.widget.ZrcAbsListView.SavedState.1
            @Override // android.os.Parcelable.Creator
            public SavedState createFromParcel(Parcel parcel) {
                return new SavedState(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public SavedState[] newArray(int i) {
                return new SavedState[i];
            }
        };
        private int mFirstPosition;

        public SavedState(Parcelable parcelable) {
            super(parcelable);
        }

        private SavedState(Parcel parcel) {
            super(parcel);
            this.mFirstPosition = parcel.readInt();
        }

        @Override // android.view.View.BaseSavedState, android.os.Parcelable, android.view.AbsSavedState
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.mFirstPosition);
        }

        @Override // java.lang.Object
        public String toString() {
            return "AbsListView.SavedState{" + Integer.toHexString(System.identityHashCode(this)) + " firstPosition=" + this.mFirstPosition + "}";
        }
    }

    /* loaded from: classes.dex */
    public static class LayoutParams extends ViewGroup.LayoutParams {
        boolean forceAdd;
        long itemId = -1;
        boolean recycledHeaderFooter;
        int scrappedFromPosition;
        int viewType;

        public LayoutParams(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public LayoutParams(int i, int i2) {
            super(i, i2);
        }

        public LayoutParams(int i, int i2, int i3) {
            super(i, i2);
            this.viewType = i3;
        }

        public LayoutParams(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }
    }

    /* loaded from: classes.dex */
    private class WindowRunnnable {
        private int mOriginalAttachCount;

        private WindowRunnnable() {
        }

        public void rememberWindowAttachCount() {
            this.mOriginalAttachCount = ZrcAbsListView.this.getWindowAttachCount();
        }

        public boolean sameWindow() {
            return ZrcAbsListView.this.getWindowAttachCount() == this.mOriginalAttachCount;
        }
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class PerformClick extends WindowRunnnable implements Runnable {
        int mClickMotionPosition;

        private PerformClick() {
            super();
        }

        @Override // java.lang.Runnable
        public void run() {
            if (!ZrcAbsListView.this.mDataChanged) {
                ListAdapter listAdapter = ZrcAbsListView.this.mAdapter;
                int i = this.mClickMotionPosition;
                if (listAdapter != null && ZrcAbsListView.this.mItemCount > 0 && i != -1 && i < listAdapter.getCount() && sameWindow()) {
                    ZrcAbsListView zrcAbsListView = ZrcAbsListView.this;
                    View childAt = zrcAbsListView.getChildAt(i - zrcAbsListView.mFirstPosition);
                    if (childAt != null) {
                        ZrcAbsListView.this.performItemClick(childAt, i, listAdapter.getItemId(i));
                    }
                }
            }
        }
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public final class CheckForTap implements Runnable {
        CheckForTap() {
        }

        @Override // java.lang.Runnable
        public void run() {
            Drawable current;
            if (ZrcAbsListView.this.mTouchMode == 0) {
                ZrcAbsListView.this.mTouchMode = 1;
                ZrcAbsListView zrcAbsListView = ZrcAbsListView.this;
                View childAt = zrcAbsListView.getChildAt(zrcAbsListView.mMotionPosition - ZrcAbsListView.this.mFirstPosition);
                if (childAt != null && !childAt.hasFocusable()) {
                    ZrcAbsListView.this.mLayoutMode = 0;
                    if (!ZrcAbsListView.this.mDataChanged) {
                        childAt.setPressed(true);
                        ZrcAbsListView zrcAbsListView2 = ZrcAbsListView.this;
                        zrcAbsListView2.positionSelector(zrcAbsListView2.mMotionPosition, childAt);
                        ZrcAbsListView.this.setPressed(true);
                        ZrcAbsListView.this.refreshDrawableState();
                        int longPressTimeout = ViewConfiguration.getLongPressTimeout();
                        boolean isLongClickable = ZrcAbsListView.this.isLongClickable();
                        if (!(ZrcAbsListView.this.mSelector == null || (current = ZrcAbsListView.this.mSelector.getCurrent()) == null || !(current instanceof TransitionDrawable))) {
                            if (isLongClickable) {
                                ((TransitionDrawable) current).startTransition(longPressTimeout);
                            } else {
                                ((TransitionDrawable) current).resetTransition();
                            }
                        }
                        if (isLongClickable) {
                            if (ZrcAbsListView.this.mPendingCheckForLongPress == null) {
                                ZrcAbsListView.this.mPendingCheckForLongPress = new CheckForLongPress();
                            }
                            ZrcAbsListView.this.mPendingCheckForLongPress.rememberWindowAttachCount();
                            ZrcAbsListView zrcAbsListView3 = ZrcAbsListView.this;
                            zrcAbsListView3.postDelayed(zrcAbsListView3.mPendingCheckForLongPress, (long) longPressTimeout);
                            return;
                        }
                        ZrcAbsListView.this.mTouchMode = 2;
                        return;
                    }
                    ZrcAbsListView.this.mTouchMode = 2;
                }
            }
        }
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class CheckForLongPress extends WindowRunnnable implements Runnable {
        private CheckForLongPress() {
            super();
        }

        @Override // java.lang.Runnable
        public void run() {
            int i = ZrcAbsListView.this.mMotionPosition;
            ZrcAbsListView zrcAbsListView = ZrcAbsListView.this;
            View childAt = zrcAbsListView.getChildAt(i - zrcAbsListView.mFirstPosition);
            if (childAt != null) {
                if ((!sameWindow() || ZrcAbsListView.this.mDataChanged) ? false : ZrcAbsListView.this.performLongPress(childAt, ZrcAbsListView.this.mMotionPosition, ZrcAbsListView.this.mAdapter.getItemId(ZrcAbsListView.this.mMotionPosition))) {
                    ZrcAbsListView.this.mTouchMode = -1;
                    ZrcAbsListView.this.setPressed(false);
                    childAt.setPressed(false);
                    return;
                }
                ZrcAbsListView.this.mTouchMode = 2;
            }
        }
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class FlingRunnable implements Runnable {
        private int mLastFlingY;
        private final Scroller mScroller;

        FlingRunnable() {
            this.mScroller = new Scroller(ZrcAbsListView.this.getContext(), new Interpolator(ZrcAbsListView.this) { // from class: zrc.widget.ZrcAbsListView.FlingRunnable.1
                @Override // android.animation.TimeInterpolator
                public float getInterpolation(float f) {
                    float f2 = f - 1.0f;
                    return (f2 * f2 * f2 * f2 * f2) + 1.0f;
                }
            });
        }

        void start(int i) {
            if (!this.mScroller.isFinished()) {
                this.mScroller.abortAnimation();
            }
            int i2 = i < 0 ? ActivityChooserView.ActivityChooserViewAdapter.MAX_ACTIVITY_COUNT_UNLIMITED : 0;
            this.mLastFlingY = i2;
            this.mScroller.fling(0, i2, 0, i, 0, ActivityChooserView.ActivityChooserViewAdapter.MAX_ACTIVITY_COUNT_UNLIMITED, 0, ActivityChooserView.ActivityChooserViewAdapter.MAX_ACTIVITY_COUNT_UNLIMITED);
            ZrcAbsListView.this.mTouchMode = 4;
            ViewCompat.postOnAnimation(ZrcAbsListView.this, this);
        }

        void startScroll(int i, int i2, boolean z) {
            if (!this.mScroller.isFinished()) {
                this.mScroller.abortAnimation();
            }
            int i3 = i < 0 ? ActivityChooserView.ActivityChooserViewAdapter.MAX_ACTIVITY_COUNT_UNLIMITED : 0;
            this.mLastFlingY = i3;
            this.mScroller.startScroll(0, i3, 0, i, i2);
            ZrcAbsListView.this.mTouchMode = 4;
            ViewCompat.postOnAnimation(ZrcAbsListView.this, this);
        }

        void endFling() {
            int i = ZrcAbsListView.this.mTouchMode;
            ZrcAbsListView.this.mTouchMode = -1;
            ZrcAbsListView.this.removeCallbacks(this);
            ZrcAbsListView.this.reportScrollStateChange(0);
            ZrcAbsListView.this.clearScrollingCache();
            this.mScroller.abortAnimation();
            if (ZrcAbsListView.this.mZrcHeader != null && i == 5 && ZrcAbsListView.this.mZrcHeader.getState() == 5) {
                scrollToAdjustViewsUpOrDown();
            }
        }

        boolean scrollToAdjustViewsUpOrDown() {
            int i;
            int i2;
            int i3;
            int i4;
            int i5 = ZrcAbsListView.this.mFirstPosition;
            int childCount = ZrcAbsListView.this.getChildCount();
            ZrcAbsListView zrcAbsListView = ZrcAbsListView.this;
            if (childCount == 0) {
                i = zrcAbsListView.mFirstTop;
            } else {
                i = zrcAbsListView.getChildAt(0).getTop();
            }
            if (childCount == 0) {
                i2 = i;
            } else {
                i2 = ZrcAbsListView.this.getChildAt(childCount - 1).getBottom();
            }
            int i6 = i5 + childCount;
            if (i6 >= ZrcAbsListView.this.mItemCount - 1 && !ZrcAbsListView.this.isRefreshing && !ZrcAbsListView.this.isLoadingMore && ZrcAbsListView.this.isLoadMoreOn && ZrcAbsListView.this.onLoadMoreStart != null) {
                ZrcAbsListView.this.isLoadingMore = true;
                ZrcAbsListView.this.onLoadMoreStart.onStart();
            }
            if (ZrcAbsListView.this.isRefreshing || ZrcAbsListView.this.isLoadingMore) {
                i2 += ZrcAbsListView.this.mZrcFooter.getHeight();
            }
            Rect rect = ZrcAbsListView.this.mListPadding;
            Headable headable = ZrcAbsListView.this.mZrcHeader;
            boolean z = headable != null && headable.getState() == 1;
            boolean z2 = i5 == 0 && i - ((rect.top + ZrcAbsListView.this.mFirstTopOffset) + (ZrcAbsListView.this.showHeader ? headable.getHeight() : 0)) > 0;
            if (childCount == ZrcAbsListView.this.mItemCount && i2 - i < ZrcAbsListView.this.getHeight()) {
                i3 = (i - rect.top) - ZrcAbsListView.this.mFirstTopOffset;
            } else {
                i3 = ZrcAbsListView.this.mLastBottomOffset + (i2 - ZrcAbsListView.this.getHeight()) + rect.bottom;
            }
            boolean z3 = i6 == ZrcAbsListView.this.mItemCount && i3 < 0;
            if (z2) {
                int i7 = (ZrcAbsListView.this.mFirstTopOffset + rect.top) - i;
                if (headable == null || ZrcAbsListView.this.onRefreshStart == null || headable.getState() != 5) {
                    if (ZrcAbsListView.this.showHeader) {
                        i4 = headable.getHeight();
                    }
                    startScroll(-i7, ((int) Math.abs(((float) i7) / ZrcAbsListView.this.mDensity)) + 50, true);
                    ZrcAbsListView.this.mTouchMode = 5;
                } else {
                    if (!z) {
                        ZrcAbsListView.this.isRefreshing = true;
                        ZrcAbsListView.this.showHeader = true;
                        headable.stateChange(1, null);
                        ZrcAbsListView.this.onRefreshStart.onStart();
                    }
                    i4 = headable.getHeight();
                }
                i7 += i4;
                startScroll(-i7, ((int) Math.abs(((float) i7) / ZrcAbsListView.this.mDensity)) + 50, true);
                ZrcAbsListView.this.mTouchMode = 5;
            } else if (!z3) {
                return false;
            } else {
                startScroll(i3, ((int) Math.abs(((float) i3) / ZrcAbsListView.this.mDensity)) + 50, true);
                ZrcAbsListView.this.mTouchMode = 5;
            }
            return true;
        }

        @Override // java.lang.Runnable
        public void run() {
            int i;
            int i2 = ZrcAbsListView.this.mTouchMode;
            if (i2 != 3) {
                if (!(i2 == 4 || i2 == 5)) {
                    endFling();
                    return;
                }
            } else if (this.mScroller.isFinished()) {
                return;
            }
            if (ZrcAbsListView.this.mDataChanged) {
                ZrcAbsListView.this.layoutChildren();
            }
            Scroller scroller = this.mScroller;
            boolean computeScrollOffset = scroller.computeScrollOffset();
            int currY = scroller.getCurrY();
            int paddingBottom = ZrcAbsListView.this.getPaddingBottom();
            int paddingTop = ZrcAbsListView.this.getPaddingTop();
            int i3 = this.mLastFlingY - currY;
            boolean z = true;
            if (i3 > 0) {
                ZrcAbsListView zrcAbsListView = ZrcAbsListView.this;
                zrcAbsListView.mMotionPosition = zrcAbsListView.mFirstPosition;
                i = Math.min(((ZrcAbsListView.this.getHeight() - paddingBottom) - paddingTop) - 1, i3);
            } else {
                ZrcAbsListView zrcAbsListView2 = ZrcAbsListView.this;
                zrcAbsListView2.mMotionPosition = zrcAbsListView2.mFirstPosition + (ZrcAbsListView.this.getChildCount() - 1);
                i = Math.max(-(((ZrcAbsListView.this.getHeight() - paddingBottom) - paddingTop) - 1), i3);
            }
            if (!ZrcAbsListView.this.trackMotionScroll(i, i) || i == 0) {
                z = false;
            }
            int i4 = ZrcAbsListView.this.mTouchMode;
            if (z) {
                endFling();
                if (i4 == 4) {
                    scrollToAdjustViewsUpOrDown();
                }
            } else if (!computeScrollOffset || z) {
                endFling();
                if (i4 == 4) {
                    scrollToAdjustViewsUpOrDown();
                }
            } else {
                this.mLastFlingY = currY;
                ViewCompat.postOnAnimation(ZrcAbsListView.this, this);
            }
        }
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public class AdapterDataSetObserver extends ZrcAdapterView<ListAdapter>.AdapterDataSetObserver {
        /* access modifiers changed from: package-private */
        public AdapterDataSetObserver() {
            super();
        }

        @Override // zrc.widget.ZrcAdapterView.AdapterDataSetObserver, android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
        }

        @Override // zrc.widget.ZrcAdapterView.AdapterDataSetObserver, android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public class RecycleBin {
        private View[] mActiveViews = new View[0];
        private ArrayList<View> mCurrentScrap;
        private int mFirstActivePosition;
        private RecyclerListener mRecyclerListener;
        private ArrayList<View>[] mScrapViews;
        private ArrayList<View> mSkippedScrap;
        private SparseArrayCompat<View> mTransientStateViews;
        private LongSparseArray<View> mTransientStateViewsById;
        private int mViewTypeCount;

        public boolean shouldRecycleViewType(int i) {
            return i >= 0;
        }

        RecycleBin() {
        }

        public void setViewTypeCount(int i) {
            if (i >= 1) {
                ArrayList<View>[] arrayListArr = new ArrayList[i];
                for (int i2 = 0; i2 < i; i2++) {
                    arrayListArr[i2] = new ArrayList<>();
                }
                this.mViewTypeCount = i;
                this.mCurrentScrap = arrayListArr[0];
                this.mScrapViews = arrayListArr;
                return;
            }
            throw new IllegalArgumentException("Can't have a viewTypeCount < 1");
        }

        public void markChildrenDirty() {
            int i = this.mViewTypeCount;
            if (i == 1) {
                ArrayList<View> arrayList = this.mCurrentScrap;
                int size = arrayList.size();
                for (int i2 = 0; i2 < size; i2++) {
                    arrayList.get(i2).forceLayout();
                }
            } else {
                for (int i3 = 0; i3 < i; i3++) {
                    ArrayList<View> arrayList2 = this.mScrapViews[i3];
                    int size2 = arrayList2.size();
                    for (int i4 = 0; i4 < size2; i4++) {
                        arrayList2.get(i4).forceLayout();
                    }
                }
            }
            SparseArrayCompat<View> sparseArrayCompat = this.mTransientStateViews;
            if (sparseArrayCompat != null) {
                int size3 = sparseArrayCompat.size();
                for (int i5 = 0; i5 < size3; i5++) {
                    this.mTransientStateViews.valueAt(i5).forceLayout();
                }
            }
            LongSparseArray<View> longSparseArray = this.mTransientStateViewsById;
            if (longSparseArray != null) {
                int size4 = longSparseArray.size();
                for (int i6 = 0; i6 < size4; i6++) {
                    this.mTransientStateViewsById.valueAt(i6).forceLayout();
                }
            }
        }

        /* access modifiers changed from: package-private */
        public void clear() {
            int i = this.mViewTypeCount;
            if (i == 1) {
                ArrayList<View> arrayList = this.mCurrentScrap;
                int size = arrayList.size();
                for (int i2 = 0; i2 < size; i2++) {
                    ZrcAbsListView.this.removeDetachedView(arrayList.remove((size - 1) - i2), false);
                }
            } else {
                for (int i3 = 0; i3 < i; i3++) {
                    ArrayList<View> arrayList2 = this.mScrapViews[i3];
                    int size2 = arrayList2.size();
                    for (int i4 = 0; i4 < size2; i4++) {
                        ZrcAbsListView.this.removeDetachedView(arrayList2.remove((size2 - 1) - i4), false);
                    }
                }
            }
            SparseArrayCompat<View> sparseArrayCompat = this.mTransientStateViews;
            if (sparseArrayCompat != null) {
                sparseArrayCompat.clear();
            }
            LongSparseArray<View> longSparseArray = this.mTransientStateViewsById;
            if (longSparseArray != null) {
                longSparseArray.clear();
            }
        }

        /* access modifiers changed from: package-private */
        public void fillActiveViews(int i, int i2) {
            if (this.mActiveViews.length < i) {
                this.mActiveViews = new View[i];
            }
            this.mFirstActivePosition = i2;
            View[] viewArr = this.mActiveViews;
            for (int i3 = 0; i3 < i; i3++) {
                View childAt = ZrcAbsListView.this.getChildAt(i3);
                LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
                if (!(layoutParams == null || layoutParams.viewType == -2)) {
                    viewArr[i3] = childAt;
                }
            }
        }

        /* access modifiers changed from: package-private */
        public View getActiveView(int i) {
            int i2 = i - this.mFirstActivePosition;
            View[] viewArr = this.mActiveViews;
            if (i2 < 0 || i2 >= viewArr.length) {
                return null;
            }
            View view = viewArr[i2];
            viewArr[i2] = null;
            return view;
        }

        View getTransientStateView(int i) {
            int indexOfKey;
            if (ZrcAbsListView.this.mAdapter == null || !ZrcAbsListView.this.mAdapterHasStableIds || this.mTransientStateViewsById == null) {
                SparseArrayCompat<View> sparseArrayCompat = this.mTransientStateViews;
                if (sparseArrayCompat == null || (indexOfKey = sparseArrayCompat.indexOfKey(i)) < 0) {
                    return null;
                }
                View valueAt = this.mTransientStateViews.valueAt(indexOfKey);
                this.mTransientStateViews.removeAt(indexOfKey);
                return valueAt;
            }
            long itemId = ZrcAbsListView.this.mAdapter.getItemId(i);
            View view = this.mTransientStateViewsById.get(itemId);
            this.mTransientStateViewsById.remove(itemId);
            return view;
        }

        void clearTransientStateViews() {
            SparseArrayCompat<View> sparseArrayCompat = this.mTransientStateViews;
            if (sparseArrayCompat != null) {
                sparseArrayCompat.clear();
            }
            LongSparseArray<View> longSparseArray = this.mTransientStateViewsById;
            if (longSparseArray != null) {
                longSparseArray.clear();
            }
        }

        View getScrapView(int i) {
            if (this.mViewTypeCount == 1) {
                return ZrcAbsListView.retrieveFromScrap(this.mCurrentScrap, i);
            }
            int itemViewType = ZrcAbsListView.this.mAdapter.getItemViewType(i);
            if (itemViewType < 0) {
                return null;
            }
            ArrayList<View>[] arrayListArr = this.mScrapViews;
            if (itemViewType < arrayListArr.length) {
                return ZrcAbsListView.retrieveFromScrap(arrayListArr[itemViewType], i);
            }
            return null;
        }

        /* access modifiers changed from: package-private */
        public void addScrapView(View view, int i) {
            LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
            if (layoutParams != null) {
                layoutParams.scrappedFromPosition = i;
                int i2 = layoutParams.viewType;
                if (shouldRecycleViewType(i2)) {
                    if (!(Build.VERSION.SDK_INT >= 16 ? view.hasTransientState() : false)) {
                        if (this.mViewTypeCount == 1) {
                            this.mCurrentScrap.add(view);
                        } else {
                            this.mScrapViews[i2].add(view);
                        }
                        RecyclerListener recyclerListener = this.mRecyclerListener;
                        if (recyclerListener != null) {
                            recyclerListener.onMovedToScrapHeap(view);
                        }
                    } else if (ZrcAbsListView.this.mAdapter != null && ZrcAbsListView.this.mAdapterHasStableIds) {
                        if (this.mTransientStateViewsById == null) {
                            this.mTransientStateViewsById = new LongSparseArray<>();
                        }
                        this.mTransientStateViewsById.put(layoutParams.itemId, view);
                    } else if (!ZrcAbsListView.this.mDataChanged) {
                        if (this.mTransientStateViews == null) {
                            this.mTransientStateViews = new SparseArrayCompat<>();
                        }
                        this.mTransientStateViews.put(i, view);
                    } else {
                        if (this.mSkippedScrap == null) {
                            this.mSkippedScrap = new ArrayList<>();
                        }
                        this.mSkippedScrap.add(view);
                    }
                }
            }
        }

        /* access modifiers changed from: package-private */
        public void removeSkippedScrap() {
            ArrayList<View> arrayList = this.mSkippedScrap;
            if (arrayList != null) {
                int size = arrayList.size();
                for (int i = 0; i < size; i++) {
                    ZrcAbsListView.this.removeDetachedView(this.mSkippedScrap.get(i), false);
                }
                this.mSkippedScrap.clear();
            }
        }

        /* access modifiers changed from: package-private */
        public void scrapActiveViews() {
            View[] viewArr = this.mActiveViews;
            boolean z = this.mRecyclerListener != null;
            boolean z2 = this.mViewTypeCount > 1;
            ArrayList<View> arrayList = this.mCurrentScrap;
            for (int length = viewArr.length - 1; length >= 0; length--) {
                View view = viewArr[length];
                if (view != null) {
                    LayoutParams layoutParams = (LayoutParams) view.getLayoutParams();
                    int i = layoutParams.viewType;
                    viewArr[length] = null;
                    boolean hasTransientState = Build.VERSION.SDK_INT >= 16 ? view.hasTransientState() : false;
                    if (!shouldRecycleViewType(i) || hasTransientState) {
                        if (i != -2 && hasTransientState) {
                            ZrcAbsListView.this.removeDetachedView(view, false);
                        }
                        if (hasTransientState) {
                            if (ZrcAbsListView.this.mAdapter == null || !ZrcAbsListView.this.mAdapterHasStableIds) {
                                if (this.mTransientStateViews == null) {
                                    this.mTransientStateViews = new SparseArrayCompat<>();
                                }
                                this.mTransientStateViews.put(this.mFirstActivePosition + length, view);
                            } else {
                                if (this.mTransientStateViewsById == null) {
                                    this.mTransientStateViewsById = new LongSparseArray<>();
                                }
                                this.mTransientStateViewsById.put(ZrcAbsListView.this.mAdapter.getItemId(this.mFirstActivePosition + length), view);
                            }
                        }
                    } else {
                        if (z2) {
                            arrayList = this.mScrapViews[i];
                        }
                        view.onStartTemporaryDetach();
                        layoutParams.scrappedFromPosition = this.mFirstActivePosition + length;
                        arrayList.add(view);
                        if (z) {
                            this.mRecyclerListener.onMovedToScrapHeap(view);
                        }
                    }
                }
            }
            pruneScrapViews();
        }

        private void pruneScrapViews() {
            int length = this.mActiveViews.length;
            int i = this.mViewTypeCount;
            ArrayList<View>[] arrayListArr = this.mScrapViews;
            int i2 = 0;
            for (int i3 = 0; i3 < i; i3++) {
                ArrayList<View> arrayList = arrayListArr[i3];
                int size = arrayList.size();
                int i4 = size - length;
                int i5 = size - 1;
                for (int i6 = 0; i6 < i4; i6++) {
                    i5--;
                    ZrcAbsListView.this.removeDetachedView(arrayList.remove(i5), false);
                }
            }
            if (this.mTransientStateViews != null) {
                while (i2 < this.mTransientStateViews.size()) {
                    if (!this.mTransientStateViews.valueAt(i2).hasTransientState()) {
                        this.mTransientStateViews.removeAt(i2);
                        i2--;
                    }
                    i2++;
                }
            }
        }

        void reclaimScrapViews(List<View> list) {
            int i = this.mViewTypeCount;
            if (i == 1) {
                list.addAll(this.mCurrentScrap);
                return;
            }
            ArrayList<View>[] arrayListArr = this.mScrapViews;
            for (int i2 = 0; i2 < i; i2++) {
                list.addAll(arrayListArr[i2]);
            }
        }

        void setCacheColorHint(int i) {
            int i2 = this.mViewTypeCount;
            if (i2 == 1) {
                ArrayList<View> arrayList = this.mCurrentScrap;
                int size = arrayList.size();
                for (int i3 = 0; i3 < size; i3++) {
                    arrayList.get(i3).setDrawingCacheBackgroundColor(i);
                }
            } else {
                for (int i4 = 0; i4 < i2; i4++) {
                    ArrayList<View> arrayList2 = this.mScrapViews[i4];
                    int size2 = arrayList2.size();
                    for (int i5 = 0; i5 < size2; i5++) {
                        arrayList2.get(i5).setDrawingCacheBackgroundColor(i);
                    }
                }
            }
            View[] viewArr = this.mActiveViews;
            for (View view : viewArr) {
                if (view != null) {
                    view.setDrawingCacheBackgroundColor(i);
                }
            }
        }
    }
}
