package com.chipsea.view;

import android.content.Context;
import android.widget.TextView;
import com.chipsea.code.util.StandardUtil;
import com.github.mikephil.charting.components.MarkerView;
import com.github.mikephil.charting.data.CandleEntry;
import com.github.mikephil.charting.data.Entry;
import com.github.mikephil.charting.highlight.Highlight;
import com.github.mikephil.charting.utils.Utils;
import com.leaone.btcontrol.view_library.R;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;

/* loaded from: classes.dex */
public class ChartMarkerView extends MarkerView {
    private Context _context;
    private int item;
    private TextView tvContent = (TextView) findViewById(R.id.tvContent);
    private String unit;

    public ChartMarkerView(Context context, int i, String str) {
        super(context, i);
        this.unit = "";
        this.unit = str;
        this._context = context;
    }

    public void setCurItem(int i) {
        this.item = i;
    }

    @Override // com.github.mikephil.charting.components.MarkerView
    public void refreshContent(Entry entry, Highlight highlight) {
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        if (entry instanceof CandleEntry) {
            this.tvContent.setText("" + Utils.formatNumber(((CandleEntry) entry).getHigh(), 0, true));
            return;
        }
        int i = this.item;
        if (i == 0 || i == 5) {
            this.tvContent.setText(StandardUtil.getInstance(this._context).getWeightExchangeValue(entry.getVal(), "", (byte) 1));
        } else {
            this.tvContent.setText(new DecimalFormat("##0.0", decimalFormatSymbols).format((double) entry.getVal()));
        }
    }

    public void setUnit(String str) {
        this.unit = str;
    }

    @Override // com.github.mikephil.charting.components.MarkerView
    public int getXOffset() {
        return -(getWidth() / 2);
    }

    @Override // com.github.mikephil.charting.components.MarkerView
    public int getYOffset() {
        return -getHeight();
    }
}
