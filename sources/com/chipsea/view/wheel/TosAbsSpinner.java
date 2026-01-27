package com.chipsea.view.wheel;

import android.content.Context;
import android.content.res.TypedArray;
import android.database.DataSetObserver;
import android.graphics.Rect;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import android.widget.ArrayAdapter;
import android.widget.SpinnerAdapter;
import com.chipsea.view.wheel.TosAdapterView;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public abstract class TosAbsSpinner extends TosAdapterView<SpinnerAdapter> {
    SpinnerAdapter mAdapter;
    boolean mBlockLayoutRequests;
    private DataSetObserver mDataSetObserver;
    int mHeightMeasureSpec;
    Interpolator mInterpolator;
    RecycleBin mRecycler;
    View mSelectedView;
    int mSelectionBottomPadding;
    int mSelectionLeftPadding;
    int mSelectionRightPadding;
    int mSelectionTopPadding;
    Rect mSpinnerPadding;
    private Rect mTouchFrame;
    int mWidthMeasureSpec;

    abstract void layout(int i, boolean z);

    protected DataSetObserver getDataSetObserver() {
        return this.mDataSetObserver;
    }

    public TosAbsSpinner(Context context) {
        super(context);
        this.mSelectionLeftPadding = 0;
        this.mSelectionTopPadding = 0;
        this.mSelectionRightPadding = 0;
        this.mSelectionBottomPadding = 0;
        this.mSpinnerPadding = new Rect();
        this.mSelectedView = null;
        this.mRecycler = new RecycleBin();
        initAbsSpinner();
    }

    public TosAbsSpinner(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public TosAbsSpinner(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mSelectionLeftPadding = 0;
        this.mSelectionTopPadding = 0;
        this.mSelectionRightPadding = 0;
        this.mSelectionBottomPadding = 0;
        this.mSpinnerPadding = new Rect();
        this.mSelectedView = null;
        this.mRecycler = new RecycleBin();
        initAbsSpinner();
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.AbsSpinner, i, 0);
        CharSequence[] textArray = obtainStyledAttributes.getTextArray(R.styleable.AbsSpinner_entries);
        if (textArray != null) {
            ArrayAdapter arrayAdapter = new ArrayAdapter(context, 17367048, textArray);
            arrayAdapter.setDropDownViewResource(17367049);
            setAdapter((SpinnerAdapter) arrayAdapter);
        }
        obtainStyledAttributes.recycle();
    }

    private void initAbsSpinner() {
        setFocusable(true);
        setWillNotDraw(false);
    }

    public void setAdapter(SpinnerAdapter spinnerAdapter) {
        SpinnerAdapter spinnerAdapter2 = this.mAdapter;
        if (spinnerAdapter2 != null) {
            spinnerAdapter2.unregisterDataSetObserver(this.mDataSetObserver);
            resetList();
        }
        this.mAdapter = spinnerAdapter;
        int i = -1;
        this.mOldSelectedPosition = -1;
        this.mOldSelectedRowId = Long.MIN_VALUE;
        if (this.mAdapter != null) {
            this.mOldItemCount = this.mItemCount;
            this.mItemCount = this.mAdapter.getCount();
            checkFocus();
            TosAdapterView.AdapterDataSetObserver adapterDataSetObserver = new TosAdapterView.AdapterDataSetObserver();
            this.mDataSetObserver = adapterDataSetObserver;
            this.mAdapter.registerDataSetObserver(adapterDataSetObserver);
            if (this.mItemCount > 0) {
                i = 0;
            }
            setSelectedPositionInt(i);
            setNextSelectedPositionInt(i);
            if (this.mItemCount == 0) {
                checkSelectionChanged();
            }
        } else {
            checkFocus();
            resetList();
            checkSelectionChanged();
        }
        requestLayout();
    }

    void resetList() {
        this.mDataChanged = false;
        this.mNeedSync = false;
        removeAllViewsInLayout();
        this.mOldSelectedPosition = -1;
        this.mOldSelectedRowId = Long.MIN_VALUE;
        setSelectedPositionInt(-1);
        setNextSelectedPositionInt(-1);
        invalidate();
    }

    /* JADX WARNING: Removed duplicated region for block: B:33:0x00a6  */
    @Override // android.view.View
    /* Code decompiled incorrectly, please refer to instructions dump. */
    protected void onMeasure(int r7, int r8) {
        /*
            r6 = this;
            int r0 = android.view.View.MeasureSpec.getMode(r7)
            android.graphics.Rect r1 = r6.mSpinnerPadding
            int r2 = r6.getPaddingLeft()
            int r3 = r6.mSelectionLeftPadding
            if (r2 <= r3) goto L_0x0012
            int r3 = r6.getPaddingLeft()
        L_0x0012:
            r1.left = r3
            android.graphics.Rect r1 = r6.mSpinnerPadding
            int r2 = r6.getPaddingTop()
            int r3 = r6.mSelectionTopPadding
            if (r2 <= r3) goto L_0x0022
            int r3 = r6.getPaddingTop()
        L_0x0022:
            r1.top = r3
            android.graphics.Rect r1 = r6.mSpinnerPadding
            int r2 = r6.getPaddingRight()
            int r3 = r6.mSelectionRightPadding
            if (r2 <= r3) goto L_0x0032
            int r3 = r6.getPaddingRight()
        L_0x0032:
            r1.right = r3
            android.graphics.Rect r1 = r6.mSpinnerPadding
            int r2 = r6.getPaddingBottom()
            int r3 = r6.mSelectionBottomPadding
            if (r2 <= r3) goto L_0x0042
            int r3 = r6.getPaddingBottom()
        L_0x0042:
            r1.bottom = r3
            boolean r1 = r6.mDataChanged
            if (r1 == 0) goto L_0x004b
            r6.handleDataChanged()
        L_0x004b:
            int r1 = r6.getSelectedItemPosition()
            r2 = 1
            r3 = 0
            if (r1 < 0) goto L_0x00a3
            android.widget.SpinnerAdapter r4 = r6.mAdapter
            if (r4 == 0) goto L_0x00a3
            com.chipsea.view.wheel.TosAbsSpinner$RecycleBin r4 = r6.mRecycler
            android.view.View r4 = r4.get(r1)
            if (r4 != 0) goto L_0x0066
            android.widget.SpinnerAdapter r4 = r6.mAdapter
            r5 = 0
            android.view.View r4 = r4.getView(r1, r5, r6)
        L_0x0066:
            if (r4 == 0) goto L_0x006d
            com.chipsea.view.wheel.TosAbsSpinner$RecycleBin r5 = r6.mRecycler
            r5.put(r1, r4)
        L_0x006d:
            if (r4 == 0) goto L_0x00a3
            android.view.ViewGroup$LayoutParams r1 = r4.getLayoutParams()
            if (r1 != 0) goto L_0x0080
            r6.mBlockLayoutRequests = r2
            android.view.ViewGroup$LayoutParams r1 = r6.generateDefaultLayoutParams()
            r4.setLayoutParams(r1)
            r6.mBlockLayoutRequests = r3
        L_0x0080:
            r6.measureChild(r4, r7, r8)
            int r1 = r6.getChildHeight(r4)
            android.graphics.Rect r2 = r6.mSpinnerPadding
            int r2 = r2.top
            int r1 = r1 + r2
            android.graphics.Rect r2 = r6.mSpinnerPadding
            int r2 = r2.bottom
            int r1 = r1 + r2
            int r2 = r6.getChildWidth(r4)
            android.graphics.Rect r4 = r6.mSpinnerPadding
            int r4 = r4.left
            int r2 = r2 + r4
            android.graphics.Rect r4 = r6.mSpinnerPadding
            int r4 = r4.right
            int r2 = r2 + r4
            r3 = r1
            r1 = r2
            r2 = 0
            goto L_0x00a4
        L_0x00a3:
            r1 = 0
        L_0x00a4:
            if (r2 == 0) goto L_0x00ba
            android.graphics.Rect r2 = r6.mSpinnerPadding
            int r2 = r2.top
            android.graphics.Rect r3 = r6.mSpinnerPadding
            int r3 = r3.bottom
            int r3 = r3 + r2
            if (r0 != 0) goto L_0x00ba
            android.graphics.Rect r0 = r6.mSpinnerPadding
            int r0 = r0.left
            android.graphics.Rect r1 = r6.mSpinnerPadding
            int r1 = r1.right
            int r1 = r1 + r0
        L_0x00ba:
            int r0 = r6.getSuggestedMinimumHeight()
            int r0 = java.lang.Math.max(r3, r0)
            int r2 = r6.getSuggestedMinimumWidth()
            int r1 = java.lang.Math.max(r1, r2)
            int r0 = resolveSize(r0, r8)
            int r1 = resolveSize(r1, r7)
            r6.setMeasuredDimension(r1, r0)
            r6.mHeightMeasureSpec = r8
            r6.mWidthMeasureSpec = r7
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.view.wheel.TosAbsSpinner.onMeasure(int, int):void");
    }

    int getChildHeight(View view) {
        return view.getMeasuredHeight();
    }

    int getChildWidth(View view) {
        return view.getMeasuredWidth();
    }

    @Override // android.view.ViewGroup
    protected ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new ViewGroup.LayoutParams(-1, -2);
    }

    void recycleAllViews() {
        int childCount = getChildCount();
        RecycleBin recycleBin = this.mRecycler;
        for (int i = 0; i < childCount; i++) {
            recycleBin.put(this.mFirstPosition + i, getChildAt(i));
        }
    }

    /* access modifiers changed from: package-private */
    @Override // com.chipsea.view.wheel.TosAdapterView
    public void handleDataChanged() {
        super.handleDataChanged();
    }

    public void setSelection(int i, boolean z) {
        boolean z2 = true;
        if (!z || this.mFirstPosition > i || i > (this.mFirstPosition + getChildCount()) - 1) {
            z2 = false;
        }
        setSelectionInt(i, z2);
        checkSelectionChanged();
    }

    @Override // com.chipsea.view.wheel.TosAdapterView
    public void setSelection(int i) {
        setNextSelectedPositionInt(i);
        requestLayout();
        invalidate();
        checkSelectionChanged();
    }

    void setSelectionInt(int i, boolean z) {
        if (i != this.mOldSelectedPosition) {
            this.mBlockLayoutRequests = true;
            setNextSelectedPositionInt(i);
            layout(i - this.mSelectedPosition, z);
            this.mBlockLayoutRequests = false;
        }
    }

    @Override // com.chipsea.view.wheel.TosAdapterView
    public View getSelectedView() {
        if (this.mItemCount <= 0 || this.mSelectedPosition < 0) {
            return null;
        }
        return getChildAt(this.mSelectedPosition - this.mFirstPosition);
    }

    @Override // android.view.ViewParent, android.view.View
    public void requestLayout() {
        if (!this.mBlockLayoutRequests) {
            super.requestLayout();
        }
    }

    @Override // com.chipsea.view.wheel.TosAdapterView
    public SpinnerAdapter getAdapter() {
        return this.mAdapter;
    }

    @Override // com.chipsea.view.wheel.TosAdapterView
    public int getCount() {
        return this.mItemCount;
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

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class SavedState extends View.BaseSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() { // from class: com.chipsea.view.wheel.TosAbsSpinner.SavedState.1
            @Override // android.os.Parcelable.Creator
            public SavedState createFromParcel(Parcel parcel) {
                return new SavedState(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public SavedState[] newArray(int i) {
                return new SavedState[i];
            }
        };
        int position;
        long selectedId;

        SavedState(Parcelable parcelable) {
            super(parcelable);
        }

        private SavedState(Parcel parcel) {
            super(parcel);
            this.selectedId = parcel.readLong();
            this.position = parcel.readInt();
        }

        @Override // android.view.View.BaseSavedState, android.os.Parcelable, android.view.AbsSavedState
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeLong(this.selectedId);
            parcel.writeInt(this.position);
        }

        @Override // java.lang.Object
        public String toString() {
            return "AbsSpinner.SavedState{" + Integer.toHexString(System.identityHashCode(this)) + " selectedId=" + this.selectedId + " position=" + this.position + "}";
        }
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.selectedId = getSelectedItemId();
        if (savedState.selectedId >= 0) {
            savedState.position = getSelectedItemPosition();
        } else {
            savedState.position = -1;
        }
        return savedState;
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.getSuperState());
        if (savedState.selectedId >= 0) {
            this.mDataChanged = true;
            this.mNeedSync = true;
            this.mSyncRowId = savedState.selectedId;
            this.mSyncPosition = savedState.position;
            this.mSyncMode = 0;
            requestLayout();
        }
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public class RecycleBin {
        private SparseArray<View> mScrapHeap = new SparseArray<>();

        RecycleBin() {
        }

        public void put(int i, View view) {
            this.mScrapHeap.put(i, view);
        }

        /* access modifiers changed from: package-private */
        public View get(int i) {
            View view = this.mScrapHeap.get(i);
            if (view != null) {
                this.mScrapHeap.delete(i);
            }
            return view;
        }

        View peek(int i) {
            return this.mScrapHeap.get(i);
        }

        /* access modifiers changed from: package-private */
        public void clear() {
            SparseArray<View> sparseArray = this.mScrapHeap;
            int size = sparseArray.size();
            for (int i = 0; i < size; i++) {
                View valueAt = sparseArray.valueAt(i);
                if (valueAt != null) {
                    TosAbsSpinner.this.removeDetachedView(valueAt, true);
                }
            }
            sparseArray.clear();
        }
    }
}
