package zrc.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AnimationUtils;
import android.widget.ListAdapter;
import androidx.appcompat.widget.ActivityChooserView;
import androidx.constraintlayout.solver.widgets.analyzer.BasicMeasure;
import com.leaone.btcontrol.zrclistview.R;
import java.util.ArrayList;
import zrc.util.APIUtil;
import zrc.widget.ZrcAbsListView;

/* loaded from: classes.dex */
public class ZrcListView extends ZrcAbsListView {
    private static final float MAX_SCROLL_FACTOR = 0.33f;
    static final int NO_POSITION = -1;
    private boolean mAreAllItemsSelectable;
    Drawable mDivider;
    int mDividerHeight;
    private boolean mDividerIsOpaque;
    private Paint mDividerPaint;
    private boolean mFooterDividersEnabled;
    private ArrayList<FixedViewInfo> mFooterViewInfos;
    private boolean mHeaderDividersEnabled;
    private ArrayList<FixedViewInfo> mHeaderViewInfos;
    private boolean mIsCacheColorOpaque;
    private int mItemAnimForBottomIn;
    private int mItemAnimForTopIn;
    private boolean mItemsCanFocus;
    private final Rect mTempRect;

    /* loaded from: classes.dex */
    public interface OnItemClickListener {
        void onItemClick(ZrcListView zrcListView, View view, int i, long j);
    }

    /* loaded from: classes.dex */
    public interface OnItemLongClickListener {
        boolean onItemLongClick(ZrcListView zrcListView, View view, int i, long j);
    }

    /* loaded from: classes.dex */
    public interface OnScrollListener {
        public static final int SCROLL_STATE_FLING = 2;
        public static final int SCROLL_STATE_IDLE = 0;
        public static final int SCROLL_STATE_TOUCH_SCROLL = 1;

        void onScroll(ZrcAbsListView zrcAbsListView, int i, int i2, int i3);

        void onScrollStateChanged(ZrcAbsListView zrcAbsListView, int i);
    }

    /* loaded from: classes.dex */
    public interface OnScrollStateListener {
        public static final int DOWN = 1;
        public static final int EDGE = 0;
        public static final int UP = 2;

        void onChange(int i);
    }

    /* loaded from: classes.dex */
    public interface OnStartListener {
        void onStart();
    }

    protected boolean recycleOnMeasure() {
        return true;
    }

    public ZrcListView(Context context) {
        this(context, null);
    }

    public ZrcListView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 16842868);
    }

    public ZrcListView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mTempRect = new Rect();
        this.mHeaderViewInfos = new ArrayList<>();
        this.mFooterViewInfos = new ArrayList<>();
        this.mAreAllItemsSelectable = true;
        this.mItemsCanFocus = false;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.ListView, i, 0);
        Drawable drawable = obtainStyledAttributes.getDrawable(R.styleable.ListView_android_divider);
        if (drawable != null) {
            setDivider(drawable);
        }
        int dimensionPixelSize = obtainStyledAttributes.getDimensionPixelSize(R.styleable.ListView_android_dividerHeight, 0);
        if (dimensionPixelSize != 0) {
            setDividerHeight(dimensionPixelSize);
        }
        this.mHeaderDividersEnabled = obtainStyledAttributes.getBoolean(R.styleable.ListView_android_headerDividersEnabled, true);
        this.mFooterDividersEnabled = obtainStyledAttributes.getBoolean(R.styleable.ListView_android_footerDividersEnabled, true);
        this.mItemAnimForTopIn = 0;
        this.mItemAnimForBottomIn = 0;
        obtainStyledAttributes.recycle();
    }

    public int getMaxScrollAmount() {
        return (int) (((float) (getBottom() - getTop())) * MAX_SCROLL_FACTOR);
    }

    private void adjustViewsUp() {
        if (getChildCount() > 0) {
            int i = 0;
            int top = (getChildAt(0).getTop() - this.mListPadding.top) - this.mFirstTopOffset;
            if (this.mFirstPosition != 0) {
                top -= this.mDividerHeight;
            }
            if (top >= 0) {
                i = top;
            }
            if (i != 0) {
                offsetChildrenTopAndBottom(-i);
            }
        }
    }

    public void addHeaderView(View view, Object obj, boolean z) {
        FixedViewInfo fixedViewInfo = new FixedViewInfo();
        fixedViewInfo.view = view;
        fixedViewInfo.data = obj;
        fixedViewInfo.isSelectable = z;
        this.mHeaderViewInfos.add(fixedViewInfo);
        if (this.mAdapter != null) {
            if (!(this.mAdapter instanceof HeaderViewListAdapter)) {
                this.mAdapter = new HeaderViewListAdapter(this.mHeaderViewInfos, this.mFooterViewInfos, this.mAdapter);
            }
            if (this.mDataSetObserver != null) {
                this.mDataSetObserver.onChanged();
            }
        }
    }

    public void addHeaderView(View view) {
        addHeaderView(view, null, true);
    }

    @Override // zrc.widget.ZrcAbsListView
    public int getHeaderViewsCount() {
        return this.mHeaderViewInfos.size();
    }

    public boolean removeHeaderView(View view) {
        boolean z = false;
        if (this.mHeaderViewInfos.size() > 0) {
            if (this.mAdapter != null && ((HeaderViewListAdapter) this.mAdapter).removeHeader(view)) {
                if (this.mDataSetObserver != null) {
                    this.mDataSetObserver.onChanged();
                }
                z = true;
            }
            removeFixedViewInfo(view, this.mHeaderViewInfos);
        }
        return z;
    }

    private void removeFixedViewInfo(View view, ArrayList<FixedViewInfo> arrayList) {
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            if (arrayList.get(i).view == view) {
                arrayList.remove(i);
                return;
            }
        }
    }

    public void addFooterView(View view, Object obj, boolean z) {
        FixedViewInfo fixedViewInfo = new FixedViewInfo();
        fixedViewInfo.view = view;
        fixedViewInfo.data = obj;
        fixedViewInfo.isSelectable = z;
        this.mFooterViewInfos.add(fixedViewInfo);
        if (this.mAdapter != null) {
            if (!(this.mAdapter instanceof HeaderViewListAdapter)) {
                this.mAdapter = new HeaderViewListAdapter(this.mHeaderViewInfos, this.mFooterViewInfos, this.mAdapter);
            }
            if (this.mDataSetObserver != null) {
                this.mDataSetObserver.onChanged();
            }
        }
    }

    public void addFooterView(View view) {
        addFooterView(view, null, true);
    }

    @Override // zrc.widget.ZrcAbsListView
    public int getFooterViewsCount() {
        return this.mFooterViewInfos.size();
    }

    public boolean removeFooterView(View view) {
        boolean z = false;
        if (this.mFooterViewInfos.size() > 0) {
            if (this.mAdapter != null && ((HeaderViewListAdapter) this.mAdapter).removeFooter(view)) {
                if (this.mDataSetObserver != null) {
                    this.mDataSetObserver.onChanged();
                }
                z = true;
            }
            removeFixedViewInfo(view, this.mFooterViewInfos);
        }
        return z;
    }

    @Override // zrc.widget.ZrcAdapterView
    public ListAdapter getAdapter() {
        return this.mAdapter;
    }

    @Override // zrc.widget.ZrcAbsListView
    public void setAdapter(ListAdapter listAdapter) {
        if (!(this.mAdapter == null || this.mDataSetObserver == null)) {
            this.mAdapter.unregisterDataSetObserver(this.mDataSetObserver);
        }
        resetList();
        this.mRecycler.clear();
        if (this.mHeaderViewInfos.size() > 0 || this.mFooterViewInfos.size() > 0) {
            this.mAdapter = new HeaderViewListAdapter(this.mHeaderViewInfos, this.mFooterViewInfos, listAdapter);
        } else {
            this.mAdapter = listAdapter;
        }
        super.setAdapter(listAdapter);
        if (this.mAdapter != null) {
            this.mAreAllItemsSelectable = this.mAdapter.areAllItemsEnabled();
            this.mOldItemCount = this.mItemCount;
            this.mItemCount = this.mAdapter.getCount();
            checkFocus();
            this.mDataSetObserver = new ZrcAbsListView.AdapterDataSetObserver();
            this.mAdapter.registerDataSetObserver(this.mDataSetObserver);
            this.mRecycler.setViewTypeCount(this.mAdapter.getViewTypeCount());
        } else {
            this.mAreAllItemsSelectable = true;
            checkFocus();
        }
        requestLayout();
    }

    @Override // zrc.widget.ZrcAbsListView
    void resetList() {
        clearRecycledState(this.mHeaderViewInfos);
        clearRecycledState(this.mFooterViewInfos);
        super.resetList();
        this.mLayoutMode = 0;
    }

    private void clearRecycledState(ArrayList<FixedViewInfo> arrayList) {
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i = 0; i < size; i++) {
                ZrcAbsListView.LayoutParams layoutParams = (ZrcAbsListView.LayoutParams) arrayList.get(i).view.getLayoutParams();
                if (layoutParams != null) {
                    layoutParams.recycledHeaderFooter = false;
                }
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean requestChildRectangleOnScreen(View view, Rect rect, boolean z) {
        int i;
        int i2;
        int i3;
        rect.offset(view.getLeft(), view.getTop());
        rect.offset(-view.getScrollX(), -view.getScrollY());
        int height = getHeight();
        int scrollY = getScrollY();
        int i4 = scrollY + height;
        boolean z2 = true;
        int bottom = getChildAt(getChildCount() - 1).getBottom();
        if (rect.bottom > i4 && rect.top > scrollY) {
            if (rect.height() > height) {
                i3 = rect.top - scrollY;
            } else {
                i3 = rect.bottom - i4;
            }
            i = Math.min(i3 + 0, bottom - i4);
        } else if (rect.top >= scrollY || rect.bottom >= i4) {
            i = 0;
        } else {
            if (rect.height() > height) {
                i2 = 0 - (i4 - rect.bottom);
            } else {
                i2 = 0 - (scrollY - rect.top);
            }
            i = Math.max(i2, getChildAt(0).getTop() - scrollY);
        }
        if (i == 0) {
            z2 = false;
        }
        if (z2) {
            scrollListItemsBy(-i);
            positionSelector(-1, view);
            invalidate();
        }
        return z2;
    }

    @Override // zrc.widget.ZrcAbsListView
    void fillGap(boolean z) {
        int i;
        int i2;
        int i3;
        int childCount = getChildCount();
        if (z) {
            if (childCount > 0) {
                i2 = getChildAt(childCount - 1).getBottom();
                i3 = this.mDividerHeight;
            } else {
                i2 = this.mFirstTop + this.mListPadding.top;
                i3 = this.mFirstTopOffset;
            }
            fillDown(this.mFirstPosition + childCount, i2 + i3, true);
            return;
        }
        if (childCount > 0) {
            i = getChildAt(0).getTop() - this.mDividerHeight;
        } else {
            i = (getHeight() - 0) - this.mLastBottomOffset;
        }
        fillUp(this.mFirstPosition - 1, i, true);
    }

    void correctTooHighOrTooLow() {
        int height;
        int count = getCount();
        if (count != 0) {
            if (this.mFirstPosition == 0) {
                int i = this.mFirstTopOffset - this.mFirstTop;
                if (i != 0) {
                    if (i < 0) {
                        trackMotionScroll(i, i);
                        return;
                    }
                } else {
                    return;
                }
            }
            if (this.mFirstPosition + count == this.mItemCount && (height = (getHeight() - this.mLastBottomOffset) - getChildAt(count - 1).getBottom()) > 0) {
                trackMotionScroll(height, height);
                correctTooHighOrTooLow();
            }
        }
    }

    private void fillDown(int i, int i2, boolean z) {
        int bottom = getBottom() - getTop();
        int i3 = i2;
        while (i3 < bottom && i < this.mItemCount) {
            View makeAndAddView = makeAndAddView(i, i3, true, this.mListPadding.left, false);
            i3 = makeAndAddView.getBottom() + this.mDividerHeight;
            if (z && this.mItemAnimForBottomIn != 0 && makeAndAddView.getVisibility() == 0) {
                makeAndAddView.startAnimation(AnimationUtils.loadAnimation(getContext(), this.mItemAnimForBottomIn));
            }
            i++;
        }
    }

    private void fillUp(int i, int i2, boolean z) {
        int i3 = i2;
        while (i3 > 0 && i >= 0) {
            View makeAndAddView = makeAndAddView(i, i3, false, this.mListPadding.left, false);
            i3 = makeAndAddView.getTop() - this.mDividerHeight;
            if (z && this.mItemAnimForTopIn != 0 && makeAndAddView.getVisibility() == 0) {
                makeAndAddView.startAnimation(AnimationUtils.loadAnimation(getContext(), this.mItemAnimForTopIn));
            }
            i--;
        }
        this.mFirstPosition = i + 1;
    }

    private void fillFromTop(int i) {
        this.mFirstPosition = Math.min(this.mFirstPosition, this.mItemCount - 1);
        if (this.mFirstPosition < 0) {
            this.mFirstPosition = 0;
        }
        fillDown(this.mFirstPosition, i, false);
    }

    @Override // zrc.widget.ZrcAbsListView, android.view.View
    protected void onMeasure(int i, int i2) {
        int i3;
        int i4;
        super.onMeasure(i, i2);
        int mode = View.MeasureSpec.getMode(i);
        int mode2 = View.MeasureSpec.getMode(i2);
        int size = View.MeasureSpec.getSize(i);
        int size2 = View.MeasureSpec.getSize(i2);
        int i5 = 0;
        this.mItemCount = this.mAdapter == null ? 0 : this.mAdapter.getCount();
        if (this.mItemCount <= 0 || !(mode == 0 || mode2 == 0)) {
            i4 = 0;
            i3 = 0;
        } else {
            View obtainView = obtainView(0, this.mIsScrap);
            measureScrapChild(obtainView, 0, i);
            i4 = obtainView.getMeasuredWidth();
            i3 = obtainView.getMeasuredHeight();
            i5 = combineMeasuredStates(0, obtainView.getMeasuredState());
            if (recycleOnMeasure() && this.mRecycler.shouldRecycleViewType(((ZrcAbsListView.LayoutParams) obtainView.getLayoutParams()).viewType)) {
                this.mRecycler.addScrapView(obtainView, -1);
            }
        }
        int verticalScrollbarWidth = mode == 0 ? this.mListPadding.left + this.mListPadding.right + i4 + getVerticalScrollbarWidth() : (-16777216 & i5) | size;
        if (mode2 == 0) {
            size2 = this.mListPadding.top + this.mListPadding.bottom + i3 + this.mFirstTopOffset + this.mLastBottomOffset;
        }
        int i6 = size2;
        if (mode2 == Integer.MIN_VALUE) {
            i6 = measureHeightOfChildren(i, 0, -1, i6, -1);
        }
        setMeasuredDimension(verticalScrollbarWidth, i6);
        this.mWidthMeasureSpec = i;
    }

    private void measureScrapChild(View view, int i, int i2) {
        int i3;
        ZrcAbsListView.LayoutParams layoutParams = (ZrcAbsListView.LayoutParams) view.getLayoutParams();
        if (layoutParams == null) {
            layoutParams = (ZrcAbsListView.LayoutParams) generateDefaultLayoutParams();
            view.setLayoutParams(layoutParams);
        }
        layoutParams.viewType = this.mAdapter.getItemViewType(i);
        layoutParams.forceAdd = true;
        int childMeasureSpec = ViewGroup.getChildMeasureSpec(i2, this.mListPadding.left + this.mListPadding.right, layoutParams.width);
        int i4 = layoutParams.height;
        if (i4 > 0) {
            i3 = View.MeasureSpec.makeMeasureSpec(i4, BasicMeasure.EXACTLY);
        } else {
            i3 = View.MeasureSpec.makeMeasureSpec(0, 0);
        }
        view.measure(childMeasureSpec, i3);
    }

    final int measureHeightOfChildren(int i, int i2, int i3, int i4, int i5) {
        ListAdapter listAdapter = this.mAdapter;
        if (listAdapter == null) {
            return this.mListPadding.top + this.mListPadding.bottom + this.mFirstTopOffset + this.mLastBottomOffset;
        }
        int i6 = this.mListPadding.top + this.mListPadding.bottom + this.mFirstTopOffset + this.mLastBottomOffset;
        int i7 = this.mDividerHeight;
        int i8 = 0;
        if (i7 <= 0 || this.mDivider == null) {
            i7 = 0;
        }
        if (i3 == -1) {
            i3 = listAdapter.getCount() - 1;
        }
        ZrcAbsListView.RecycleBin recycleBin = this.mRecycler;
        boolean recycleOnMeasure = recycleOnMeasure();
        boolean[] zArr = this.mIsScrap;
        while (i2 <= i3) {
            View obtainView = obtainView(i2, zArr);
            measureScrapChild(obtainView, i2, i);
            if (i2 > 0) {
                i6 += i7;
            }
            if (recycleOnMeasure && recycleBin.shouldRecycleViewType(((ZrcAbsListView.LayoutParams) obtainView.getLayoutParams()).viewType)) {
                recycleBin.addScrapView(obtainView, -1);
            }
            i6 += obtainView.getMeasuredHeight();
            if (i6 >= i4) {
                return (i5 < 0 || i2 <= i5 || i8 <= 0 || i6 == i4) ? i4 : i8;
            }
            if (i5 >= 0 && i2 >= i5) {
                i8 = i6;
            }
            i2++;
        }
        return i6;
    }

    @Override // zrc.widget.ZrcAbsListView
    int findMotionRow(int i) {
        int childCount = getChildCount();
        if (childCount <= 0) {
            return -1;
        }
        for (int i2 = 0; i2 < childCount; i2++) {
            if (i <= getChildAt(i2).getBottom()) {
                return this.mFirstPosition + i2;
            }
        }
        return -1;
    }

    /* JADX WARNING: Removed duplicated region for block: B:58:0x0135 A[Catch: all -> 0x0148, TryCatch #0 {all -> 0x0148, blocks: (B:6:0x0009, B:8:0x002f, B:9:0x0032, B:11:0x0036, B:14:0x0041, B:15:0x0081, B:16:0x0082, B:18:0x0088, B:19:0x008b, B:23:0x0096, B:24:0x00a2, B:25:0x00a5, B:29:0x00b2, B:31:0x00b6, B:33:0x00ba, B:34:0x00be, B:36:0x00c2, B:38:0x00d9, B:40:0x00df, B:41:0x00ec, B:42:0x00f0, B:44:0x00f7, B:45:0x00fb, B:46:0x0105, B:47:0x010a, B:49:0x0111, B:52:0x0117, B:53:0x011d, B:55:0x0128, B:56:0x012d, B:58:0x0135, B:59:0x013d), top: B:67:0x0009 }] */
    /* JADX WARNING: Removed duplicated region for block: B:61:0x0145 A[DONT_GENERATE] */
    /* JADX WARNING: Removed duplicated region for block: B:69:? A[RETURN, SYNTHETIC] */
    @Override // zrc.widget.ZrcAbsListView
    /* Code decompiled incorrectly, please refer to instructions dump. */
    protected void layoutChildren() {
        /*
        // Method dump skipped, instructions count: 334
        */
        throw new UnsupportedOperationException("Method not decompiled: zrc.widget.ZrcListView.layoutChildren():void");
    }

    private View makeAndAddView(int i, int i2, boolean z, int i3, boolean z2) {
        View activeView;
        if (this.mDataChanged || (activeView = this.mRecycler.getActiveView(i)) == null) {
            View obtainView = obtainView(i, this.mIsScrap);
            setupChild(obtainView, i, i2, z, i3, z2, this.mIsScrap[0]);
            return obtainView;
        }
        setupChild(activeView, i, i2, z, i3, z2, true);
        return activeView;
    }

    private void setupChild(View view, int i, int i2, boolean z, int i3, boolean z2, boolean z3) {
        int i4;
        boolean z4 = z2 && shouldShowSelector();
        boolean z5 = z4 != view.isSelected();
        int i5 = this.mTouchMode;
        boolean z6 = i5 > 0 && i5 < 3 && this.mMotionPosition == i;
        boolean z7 = z6 != view.isPressed();
        boolean z8 = !z3 || z5 || view.isLayoutRequested();
        ZrcAbsListView.LayoutParams layoutParams = (ZrcAbsListView.LayoutParams) view.getLayoutParams();
        if (layoutParams == null) {
            layoutParams = (ZrcAbsListView.LayoutParams) generateDefaultLayoutParams();
        }
        layoutParams.viewType = this.mAdapter.getItemViewType(i);
        int i6 = -1;
        if ((!z3 || layoutParams.forceAdd) && (!layoutParams.recycledHeaderFooter || layoutParams.viewType != -2)) {
            layoutParams.forceAdd = false;
            if (layoutParams.viewType == -2) {
                layoutParams.recycledHeaderFooter = true;
            }
            if (!z) {
                i6 = 0;
            }
            addViewInLayout(view, i6, layoutParams, true);
        } else {
            if (!z) {
                i6 = 0;
            }
            attachViewToParent(view, i6, layoutParams);
        }
        if (z5) {
            view.setSelected(z4);
        }
        if (z7) {
            view.setPressed(z6);
        }
        if (z8) {
            int childMeasureSpec = ViewGroup.getChildMeasureSpec(this.mWidthMeasureSpec, this.mListPadding.left + this.mListPadding.right, layoutParams.width);
            int i7 = layoutParams.height;
            if (i7 > 0) {
                i4 = View.MeasureSpec.makeMeasureSpec(i7, BasicMeasure.EXACTLY);
            } else {
                i4 = View.MeasureSpec.makeMeasureSpec(0, 0);
            }
            view.measure(childMeasureSpec, i4);
        } else {
            cleanupLayoutState(view);
        }
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        int i8 = z ? i2 : i2 - measuredHeight;
        if (z8) {
            view.layout(i3, i8, measuredWidth + i3, measuredHeight + i8);
        } else {
            view.offsetLeftAndRight(i3 - view.getLeft());
            view.offsetTopAndBottom(i8 - view.getTop());
        }
        if (this.mCachingStarted && !view.isDrawingCacheEnabled()) {
            view.setDrawingCacheEnabled(true);
        }
        if (z3 && ((ZrcAbsListView.LayoutParams) view.getLayoutParams()).scrappedFromPosition != i && APIUtil.isSupport(11)) {
            view.jumpDrawablesToCurrentState();
        }
    }

    @Override // zrc.widget.ZrcAdapterView, android.view.ViewGroup
    protected boolean canAnimate() {
        return super.canAnimate() && this.mItemCount > 0;
    }

    private void scrollListItemsBy(int i) {
        int i2;
        offsetChildrenTopAndBottom(i);
        int height = (getHeight() - this.mListPadding.bottom) - this.mLastBottomOffset;
        int i3 = this.mListPadding.top + this.mFirstTopOffset;
        ZrcAbsListView.RecycleBin recycleBin = this.mRecycler;
        if (i < 0) {
            int childCount = getChildCount();
            View childAt = getChildAt(childCount - 1);
            while (childAt.getBottom() < height && (this.mFirstPosition + childCount) - 1 < this.mItemCount - 1) {
                childAt = addViewBelow(childAt, i2);
                childCount++;
            }
            childAt.getBottom();
            View childAt2 = getChildAt(0);
            while (childAt2.getBottom() < i3) {
                if (recycleBin.shouldRecycleViewType(((ZrcAbsListView.LayoutParams) childAt2.getLayoutParams()).viewType)) {
                    recycleBin.addScrapView(childAt2, this.mFirstPosition);
                }
                detachViewFromParent(childAt2);
                childAt2 = getChildAt(0);
                this.mFirstPosition++;
            }
            return;
        }
        View childAt3 = getChildAt(0);
        while (childAt3.getTop() > i3 && this.mFirstPosition > 0) {
            childAt3 = addViewAbove(childAt3, this.mFirstPosition);
            this.mFirstPosition--;
        }
        childAt3.getTop();
        int childCount2 = getChildCount() - 1;
        View childAt4 = getChildAt(childCount2);
        while (childAt4.getTop() > height) {
            if (recycleBin.shouldRecycleViewType(((ZrcAbsListView.LayoutParams) childAt4.getLayoutParams()).viewType)) {
                recycleBin.addScrapView(childAt4, this.mFirstPosition + childCount2);
            }
            detachViewFromParent(childAt4);
            childCount2--;
            childAt4 = getChildAt(childCount2);
        }
    }

    private View addViewAbove(View view, int i) {
        int i2 = i - 1;
        View obtainView = obtainView(i2, this.mIsScrap);
        setupChild(obtainView, i2, view.getTop() - this.mDividerHeight, false, this.mListPadding.left, false, this.mIsScrap[0]);
        return obtainView;
    }

    private View addViewBelow(View view, int i) {
        int i2 = i + 1;
        View obtainView = obtainView(i2, this.mIsScrap);
        setupChild(obtainView, i2, view.getBottom() + this.mDividerHeight, true, this.mListPadding.left, false, this.mIsScrap[0]);
        return obtainView;
    }

    public boolean getItemsCanFocus() {
        return this.mItemsCanFocus;
    }

    public void setItemsCanFocus(boolean z) {
        this.mItemsCanFocus = z;
        if (!z) {
            setDescendantFocusability(393216);
        }
    }

    @Override // android.view.View
    public boolean isOpaque() {
        int i;
        int i2;
        boolean z = (this.mCachingActive && this.mIsCacheColorOpaque && this.mDividerIsOpaque) || super.isOpaque();
        if (z) {
            if (this.mListPadding != null) {
                i = this.mListPadding.top + this.mFirstTopOffset;
            } else {
                i = getPaddingTop();
            }
            View childAt = getChildAt(0);
            if (childAt != null && childAt.getTop() <= i) {
                int height = getHeight();
                if (this.mListPadding != null) {
                    i2 = this.mListPadding.bottom + this.mLastBottomOffset;
                } else {
                    i2 = getPaddingBottom();
                }
                int i3 = height - i2;
                View childAt2 = getChildAt(getChildCount() - 1);
                if (childAt2 == null || childAt2.getBottom() < i3) {
                }
            }
            return false;
        }
        return z;
    }

    @Override // zrc.widget.ZrcAbsListView
    public void setCacheColorHint(int i) {
        boolean z = (i >>> 24) == 255;
        this.mIsCacheColorOpaque = z;
        if (z) {
            if (this.mDividerPaint == null) {
                this.mDividerPaint = new Paint();
            }
            this.mDividerPaint.setColor(i);
        }
        super.setCacheColorHint(i);
    }

    @Override // zrc.widget.ZrcAbsListView, android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        boolean z;
        ListAdapter listAdapter;
        int i;
        boolean z2;
        int i2;
        ListAdapter listAdapter2;
        int top;
        if (this.mCachingStarted) {
            this.mCachingActive = true;
        }
        int i3 = this.mDividerHeight;
        boolean z3 = i3 > 0 && this.mDivider != null;
        if (z3) {
            Rect rect = this.mTempRect;
            rect.left = getPaddingLeft();
            rect.right = (getRight() - getLeft()) - getPaddingRight();
            int bottom = getBottom();
            int top2 = getTop();
            int scrollY = getScrollY();
            int childCount = getChildCount();
            int size = this.mHeaderViewInfos.size();
            int size2 = this.mItemCount - this.mFooterViewInfos.size();
            boolean z4 = this.mHeaderDividersEnabled;
            boolean z5 = this.mFooterDividersEnabled;
            int i4 = this.mFirstPosition;
            boolean z6 = this.mAreAllItemsSelectable;
            ListAdapter listAdapter3 = this.mAdapter;
            boolean z7 = isOpaque() && !super.isOpaque();
            if (z7) {
                listAdapter = listAdapter3;
                if (this.mDividerPaint != null || !this.mIsCacheColorOpaque) {
                    z = z6;
                } else {
                    Paint paint = new Paint();
                    this.mDividerPaint = paint;
                    z = z6;
                    paint.setColor(getCacheColorHint());
                }
            } else {
                z = z6;
                listAdapter = listAdapter3;
            }
            Paint paint2 = this.mDividerPaint;
            int i5 = ((bottom - top2) - 0) + scrollY;
            if (getChildCount() > 0 && (top = getChildAt(0).getTop()) > 0) {
                rect.top = top - i3;
                rect.bottom = top;
                drawDivider(canvas, rect, 0);
            }
            int i6 = 0;
            while (i6 < childCount) {
                int i7 = i4 + i6;
                boolean z8 = i7 < size;
                boolean z9 = i7 >= size2;
                if ((z4 || !z8) && (z5 || !z9)) {
                    int bottom2 = getChildAt(i6).getBottom();
                    i2 = i4;
                    boolean z10 = i6 == childCount + -1;
                    if (!z3 || bottom2 >= i5) {
                        z2 = z3;
                        i = i5;
                    } else {
                        z2 = z3;
                        int i8 = i7 + 1;
                        i = i5;
                        listAdapter2 = listAdapter;
                        if (z || ((listAdapter2.isEnabled(i7) || ((z4 && z8) || (z5 && z9))) && (z10 || listAdapter2.isEnabled(i8) || ((z4 && i8 < size) || (z5 && i8 >= size2))))) {
                            rect.top = bottom2;
                            rect.bottom = bottom2 + i3;
                            drawDivider(canvas, rect, i6);
                        } else if (z7) {
                            rect.top = bottom2;
                            rect.bottom = bottom2 + i3;
                            canvas.drawRect(rect, paint2);
                        }
                        i6++;
                        listAdapter = listAdapter2;
                        i4 = i2;
                        z3 = z2;
                        i5 = i;
                    }
                } else {
                    z2 = z3;
                    i = i5;
                    i2 = i4;
                }
                listAdapter2 = listAdapter;
                i6++;
                listAdapter = listAdapter2;
                i4 = i2;
                z3 = z2;
                i5 = i;
            }
        }
        super.dispatchDraw(canvas);
    }

    @Override // android.view.ViewGroup
    protected boolean drawChild(Canvas canvas, View view, long j) {
        boolean drawChild = super.drawChild(canvas, view, j);
        if (this.mCachingActive) {
            this.mCachingActive = false;
        }
        return drawChild;
    }

    void drawDivider(Canvas canvas, Rect rect, int i) {
        Drawable drawable = this.mDivider;
        drawable.setBounds(rect);
        drawable.draw(canvas);
    }

    public Drawable getDivider() {
        return this.mDivider;
    }

    public void setDivider(Drawable drawable) {
        boolean z = false;
        if (drawable != null) {
            this.mDividerHeight = drawable.getIntrinsicHeight();
        } else {
            this.mDividerHeight = 0;
        }
        this.mDivider = drawable;
        if (drawable == null || drawable.getOpacity() == -1) {
            z = true;
        }
        this.mDividerIsOpaque = z;
        requestLayout();
        invalidate();
    }

    public int getDividerHeight() {
        return this.mDividerHeight;
    }

    public void setDividerHeight(int i) {
        this.mDividerHeight = i;
        requestLayout();
        invalidate();
    }

    public void setHeaderDividersEnabled(boolean z) {
        this.mHeaderDividersEnabled = z;
        invalidate();
    }

    public boolean areHeaderDividersEnabled() {
        return this.mHeaderDividersEnabled;
    }

    public void setFooterDividersEnabled(boolean z) {
        this.mFooterDividersEnabled = z;
        invalidate();
    }

    public boolean areFooterDividersEnabled() {
        return this.mFooterDividersEnabled;
    }

    @Override // zrc.widget.ZrcAbsListView, android.view.View
    protected void onFocusChanged(boolean z, int i, Rect rect) {
        super.onFocusChanged(z, i, rect);
        ListAdapter listAdapter = this.mAdapter;
        if (!(listAdapter == null || !z || rect == null)) {
            rect.offset(getScrollX(), getScrollY());
            if (listAdapter.getCount() < getChildCount() + this.mFirstPosition) {
                this.mLayoutMode = 0;
                layoutChildren();
            }
            Rect rect2 = this.mTempRect;
            int i2 = ActivityChooserView.ActivityChooserViewAdapter.MAX_ACTIVITY_COUNT_UNLIMITED;
            int childCount = getChildCount();
            int i3 = this.mFirstPosition;
            for (int i4 = 0; i4 < childCount; i4++) {
                if (listAdapter.isEnabled(i3 + i4)) {
                    View childAt = getChildAt(i4);
                    childAt.getDrawingRect(rect2);
                    offsetDescendantRectToMyCoords(childAt, rect2);
                    int distance = getDistance(rect, rect2, i);
                    if (distance < i2) {
                        i2 = distance;
                    }
                }
            }
        }
        requestLayout();
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        int childCount = getChildCount();
        if (childCount > 0) {
            for (int i = 0; i < childCount; i++) {
                addHeaderView(getChildAt(i));
            }
            removeAllViews();
        }
    }

    public void setItemAnimForTopIn(int i) {
        this.mItemAnimForTopIn = i;
    }

    public void setItemAnimForBottomIn(int i) {
        this.mItemAnimForBottomIn = i;
    }

    public void setSelection(int i) {
        this.mFirstPosition = i;
        this.mFirstTop = 0;
        layoutChildren();
        correctTooHighOrTooLow();
    }

    /* loaded from: classes.dex */
    public class FixedViewInfo {
        public Object data;
        public boolean isSelectable;
        public View view;

        public FixedViewInfo() {
        }
    }
}
