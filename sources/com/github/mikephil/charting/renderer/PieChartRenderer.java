package com.github.mikephil.charting.renderer;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.RectF;
import android.text.Layout;
import android.text.SpannableString;
import android.text.StaticLayout;
import android.text.TextPaint;
import androidx.core.view.ViewCompat;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.charts.PieChart;
import com.github.mikephil.charting.data.Entry;
import com.github.mikephil.charting.data.PieData;
import com.github.mikephil.charting.data.PieDataSet;
import com.github.mikephil.charting.formatter.ValueFormatter;
import com.github.mikephil.charting.highlight.Highlight;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;

/* loaded from: classes.dex */
public class PieChartRenderer extends DataRenderer {
    protected Canvas mBitmapCanvas;
    private SpannableString mCenterTextLastValue;
    private StaticLayout mCenterTextLayout;
    private TextPaint mCenterTextPaint;
    protected PieChart mChart;
    protected Bitmap mDrawBitmap;
    protected Paint mHolePaint;
    protected Paint mTransparentCirclePaint;
    private RectF mCenterTextLastBounds = new RectF();
    private RectF[] mRectBuffer = {new RectF(), new RectF(), new RectF()};

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
    }

    public PieChartRenderer(PieChart pieChart, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(chartAnimator, viewPortHandler);
        this.mChart = pieChart;
        Paint paint = new Paint(1);
        this.mHolePaint = paint;
        paint.setColor(-1);
        this.mHolePaint.setStyle(Paint.Style.FILL);
        Paint paint2 = new Paint(1);
        this.mTransparentCirclePaint = paint2;
        paint2.setColor(-1);
        this.mTransparentCirclePaint.setStyle(Paint.Style.FILL);
        this.mTransparentCirclePaint.setAlpha(105);
        TextPaint textPaint = new TextPaint(1);
        this.mCenterTextPaint = textPaint;
        textPaint.setColor(ViewCompat.MEASURED_STATE_MASK);
        this.mCenterTextPaint.setTextSize(Utils.convertDpToPixel(12.0f));
        this.mValuePaint.setTextSize(Utils.convertDpToPixel(13.0f));
        this.mValuePaint.setColor(-1);
        this.mValuePaint.setTextAlign(Paint.Align.CENTER);
    }

    public Paint getPaintHole() {
        return this.mHolePaint;
    }

    public Paint getPaintTransparentCircle() {
        return this.mTransparentCirclePaint;
    }

    public TextPaint getPaintCenterText() {
        return this.mCenterTextPaint;
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawData(Canvas canvas) {
        int chartWidth = (int) this.mViewPortHandler.getChartWidth();
        int chartHeight = (int) this.mViewPortHandler.getChartHeight();
        Bitmap bitmap = this.mDrawBitmap;
        if (!(bitmap != null && bitmap.getWidth() == chartWidth && this.mDrawBitmap.getHeight() == chartHeight)) {
            if (chartWidth > 0 && chartHeight > 0) {
                this.mDrawBitmap = Bitmap.createBitmap(chartWidth, chartHeight, Bitmap.Config.ARGB_4444);
                this.mBitmapCanvas = new Canvas(this.mDrawBitmap);
            } else {
                return;
            }
        }
        this.mDrawBitmap.eraseColor(0);
        for (PieDataSet pieDataSet : ((PieData) this.mChart.getData()).getDataSets()) {
            if (pieDataSet.isVisible() && pieDataSet.getEntryCount() > 0) {
                drawDataSet(canvas, pieDataSet);
            }
        }
    }

    protected void drawDataSet(Canvas canvas, PieDataSet pieDataSet) {
        float rotationAngle = this.mChart.getRotationAngle();
        List<Entry> yVals = pieDataSet.getYVals();
        float[] drawAngles = this.mChart.getDrawAngles();
        for (int i = 0; i < yVals.size(); i++) {
            float f = drawAngles[i];
            float sliceSpace = pieDataSet.getSliceSpace();
            Entry entry = yVals.get(i);
            if (((double) Math.abs(entry.getVal())) > 1.0E-6d && !this.mChart.needsHighlight(entry.getXIndex(), ((PieData) this.mChart.getData()).getIndexOfDataSet(pieDataSet))) {
                this.mRenderPaint.setColor(pieDataSet.getColor(i));
                float f2 = sliceSpace / 2.0f;
                this.mBitmapCanvas.drawArc(this.mChart.getCircleBox(), (rotationAngle + f2) * this.mAnimator.getPhaseY(), (f - f2) * this.mAnimator.getPhaseY(), true, this.mRenderPaint);
            }
            rotationAngle += f * this.mAnimator.getPhaseX();
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawValues(Canvas canvas) {
        float f;
        int i;
        List<PieDataSet> list;
        float f2;
        PieDataSet pieDataSet;
        List<Entry> list2;
        int i2;
        PointF centerCircleBox = this.mChart.getCenterCircleBox();
        float radius = this.mChart.getRadius();
        float rotationAngle = this.mChart.getRotationAngle();
        float[] drawAngles = this.mChart.getDrawAngles();
        float[] absoluteAngles = this.mChart.getAbsoluteAngles();
        float f3 = (radius / 10.0f) * 3.6f;
        float f4 = 2.0f;
        if (this.mChart.isDrawHoleEnabled()) {
            f3 = (radius - ((radius / 100.0f) * this.mChart.getHoleRadius())) / 2.0f;
        }
        float f5 = radius - f3;
        PieData pieData = (PieData) this.mChart.getData();
        List<PieDataSet> dataSets = pieData.getDataSets();
        boolean isDrawSliceTextEnabled = this.mChart.isDrawSliceTextEnabled();
        int i3 = 0;
        int i4 = 0;
        while (i4 < dataSets.size()) {
            PieDataSet pieDataSet2 = dataSets.get(i4);
            if (pieDataSet2.isDrawValuesEnabled() || isDrawSliceTextEnabled) {
                applyValueTextStyle(pieDataSet2);
                float calcTextHeight = ((float) Utils.calcTextHeight(this.mValuePaint, "Q")) + Utils.convertDpToPixel(4.0f);
                List<Entry> yVals = pieDataSet2.getYVals();
                int min = Math.min((int) Math.ceil((double) (((float) yVals.size()) * this.mAnimator.getPhaseX())), yVals.size());
                int i5 = i3;
                int i6 = 0;
                while (i6 < min) {
                    Entry entry = yVals.get(i6);
                    float f6 = drawAngles[i5] / f4;
                    double d = (double) f5;
                    float cos = (float) ((Math.cos(Math.toRadians((double) (this.mAnimator.getPhaseY() * ((rotationAngle + absoluteAngles[i5]) - f6)))) * d) + ((double) centerCircleBox.x));
                    float sin = (float) ((d * Math.sin(Math.toRadians((double) (((absoluteAngles[i5] + rotationAngle) - f6) * this.mAnimator.getPhaseY())))) + ((double) centerCircleBox.y));
                    float val = this.mChart.isUsePercentValuesEnabled() ? (entry.getVal() / pieData.getYValueSum()) * 100.0f : entry.getVal();
                    ValueFormatter valueFormatter = pieDataSet2.getValueFormatter();
                    boolean isDrawValuesEnabled = pieDataSet2.isDrawValuesEnabled();
                    if (!isDrawSliceTextEnabled || !isDrawValuesEnabled) {
                        f2 = f5;
                        i2 = i6;
                        list2 = yVals;
                        pieDataSet = pieDataSet2;
                        if (!isDrawSliceTextEnabled || isDrawValuesEnabled) {
                            if (!isDrawSliceTextEnabled && isDrawValuesEnabled) {
                                drawValue(canvas, valueFormatter, val, entry, 0, cos, sin + (calcTextHeight / 2.0f));
                            }
                        } else if (i2 < pieData.getXValCount()) {
                            canvas.drawText(pieData.getXVals().get(i2), cos, sin + (calcTextHeight / 2.0f), this.mValuePaint);
                        }
                        i5++;
                        i6 = i2 + 1;
                        min = min;
                        yVals = list2;
                        pieDataSet2 = pieDataSet;
                        dataSets = dataSets;
                        i4 = i4;
                        f5 = f2;
                        f4 = 2.0f;
                    } else {
                        i2 = i6;
                        list2 = yVals;
                        pieDataSet = pieDataSet2;
                        f2 = f5;
                        drawValue(canvas, valueFormatter, val, entry, 0, cos, sin);
                        if (i2 < pieData.getXValCount()) {
                            canvas.drawText(pieData.getXVals().get(i2), cos, sin + calcTextHeight, this.mValuePaint);
                        }
                    }
                    i5++;
                    i6 = i2 + 1;
                    min = min;
                    yVals = list2;
                    pieDataSet2 = pieDataSet;
                    dataSets = dataSets;
                    i4 = i4;
                    f5 = f2;
                    f4 = 2.0f;
                }
                i = i4;
                list = dataSets;
                f = f5;
                i3 = i5;
            } else {
                i = i4;
                list = dataSets;
                f = f5;
            }
            i4 = i + 1;
            dataSets = list;
            f5 = f;
            f4 = 2.0f;
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawExtras(Canvas canvas) {
        drawHole(canvas);
        canvas.drawBitmap(this.mDrawBitmap, 0.0f, 0.0f, this.mRenderPaint);
        drawCenterText(canvas);
    }

    protected void drawHole(Canvas canvas) {
        if (this.mChart.isDrawHoleEnabled()) {
            float transparentCircleRadius = this.mChart.getTransparentCircleRadius();
            float holeRadius = this.mChart.getHoleRadius();
            float radius = this.mChart.getRadius();
            PointF centerCircleBox = this.mChart.getCenterCircleBox();
            if (transparentCircleRadius > holeRadius) {
                int alpha = this.mTransparentCirclePaint.getAlpha();
                this.mTransparentCirclePaint.setAlpha((int) (((float) alpha) * this.mAnimator.getPhaseX() * this.mAnimator.getPhaseY()));
                this.mBitmapCanvas.drawCircle(centerCircleBox.x, centerCircleBox.y, (radius / 100.0f) * transparentCircleRadius, this.mTransparentCirclePaint);
                this.mTransparentCirclePaint.setAlpha(alpha);
            }
            this.mBitmapCanvas.drawCircle(centerCircleBox.x, centerCircleBox.y, (radius / 100.0f) * holeRadius, this.mHolePaint);
        }
    }

    protected void drawCenterText(Canvas canvas) {
        SpannableString centerText = this.mChart.getCenterText();
        if (this.mChart.isDrawCenterTextEnabled() && centerText != null) {
            PointF centerCircleBox = this.mChart.getCenterCircleBox();
            float radius = (!this.mChart.isDrawHoleEnabled() || !this.mChart.isHoleTransparent()) ? this.mChart.getRadius() : this.mChart.getRadius() * (this.mChart.getHoleRadius() / 100.0f);
            RectF rectF = this.mRectBuffer[0];
            rectF.left = centerCircleBox.x - radius;
            rectF.top = centerCircleBox.y - radius;
            rectF.right = centerCircleBox.x + radius;
            rectF.bottom = centerCircleBox.y + radius;
            RectF rectF2 = this.mRectBuffer[1];
            rectF2.set(rectF);
            float centerTextRadiusPercent = this.mChart.getCenterTextRadiusPercent();
            if (((double) centerTextRadiusPercent) > 0.0d) {
                rectF2.inset((rectF2.width() - (rectF2.width() * centerTextRadiusPercent)) / 2.0f, (rectF2.height() - (rectF2.height() * centerTextRadiusPercent)) / 2.0f);
            }
            if (!centerText.equals(this.mCenterTextLastValue) || !rectF2.equals(this.mCenterTextLastBounds)) {
                this.mCenterTextLastBounds.set(rectF2);
                this.mCenterTextLastValue = centerText;
                this.mCenterTextLayout = new StaticLayout(centerText, 0, centerText.length(), this.mCenterTextPaint, (int) Math.max(Math.ceil((double) this.mCenterTextLastBounds.width()), 1.0d), Layout.Alignment.ALIGN_CENTER, 1.0f, 0.0f, false);
            }
            canvas.save();
            canvas.translate(rectF2.left, rectF2.top + ((rectF2.height() - ((float) this.mCenterTextLayout.getHeight())) / 2.0f));
            this.mCenterTextLayout.draw(canvas);
            canvas.restore();
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawHighlighted(Canvas canvas, Highlight[] highlightArr) {
        PieDataSet dataSetByIndex;
        float f;
        float rotationAngle = this.mChart.getRotationAngle();
        float[] drawAngles = this.mChart.getDrawAngles();
        float[] absoluteAngles = this.mChart.getAbsoluteAngles();
        for (int i = 0; i < highlightArr.length; i++) {
            int xIndex = highlightArr[i].getXIndex();
            if (xIndex < drawAngles.length && (dataSetByIndex = ((PieData) this.mChart.getData()).getDataSetByIndex(highlightArr[i].getDataSetIndex())) != null && dataSetByIndex.isHighlightEnabled()) {
                if (xIndex == 0) {
                    f = rotationAngle;
                } else {
                    f = absoluteAngles[xIndex - 1] + rotationAngle;
                }
                float phaseY = f * this.mAnimator.getPhaseY();
                float f2 = drawAngles[xIndex];
                float selectionShift = dataSetByIndex.getSelectionShift();
                RectF circleBox = this.mChart.getCircleBox();
                RectF rectF = new RectF(circleBox.left - selectionShift, circleBox.top - selectionShift, circleBox.right + selectionShift, circleBox.bottom + selectionShift);
                this.mRenderPaint.setColor(dataSetByIndex.getColor(xIndex));
                this.mBitmapCanvas.drawArc(rectF, phaseY + (dataSetByIndex.getSliceSpace() / 2.0f), (f2 * this.mAnimator.getPhaseY()) - (dataSetByIndex.getSliceSpace() / 2.0f), true, this.mRenderPaint);
            }
        }
    }

    protected void drawRoundedSlices(Canvas canvas) {
        List<Entry> list;
        float[] fArr;
        if (this.mChart.isDrawRoundedSlicesEnabled()) {
            PieDataSet dataSet = ((PieData) this.mChart.getData()).getDataSet();
            if (dataSet.isVisible()) {
                PointF centerCircleBox = this.mChart.getCenterCircleBox();
                float radius = this.mChart.getRadius();
                float holeRadius = (radius - ((this.mChart.getHoleRadius() * radius) / 100.0f)) / 2.0f;
                List<Entry> yVals = dataSet.getYVals();
                float[] drawAngles = this.mChart.getDrawAngles();
                float rotationAngle = this.mChart.getRotationAngle();
                int i = 0;
                while (i < yVals.size()) {
                    float f = drawAngles[i];
                    if (((double) Math.abs(yVals.get(i).getVal())) > 1.0E-6d) {
                        double d = (double) (radius - holeRadius);
                        float f2 = rotationAngle + f;
                        list = yVals;
                        fArr = drawAngles;
                        float sin = (float) ((d * Math.sin(Math.toRadians((double) (f2 * this.mAnimator.getPhaseY())))) + ((double) centerCircleBox.y));
                        this.mRenderPaint.setColor(dataSet.getColor(i));
                        this.mBitmapCanvas.drawCircle((float) ((Math.cos(Math.toRadians((double) (this.mAnimator.getPhaseY() * f2))) * d) + ((double) centerCircleBox.x)), sin, holeRadius, this.mRenderPaint);
                    } else {
                        list = yVals;
                        fArr = drawAngles;
                    }
                    rotationAngle += f * this.mAnimator.getPhaseX();
                    i++;
                    yVals = list;
                    drawAngles = fArr;
                }
            }
        }
    }

    public void releaseBitmap() {
        Bitmap bitmap = this.mDrawBitmap;
        if (bitmap != null) {
            bitmap.recycle();
            this.mDrawBitmap = null;
        }
    }
}
