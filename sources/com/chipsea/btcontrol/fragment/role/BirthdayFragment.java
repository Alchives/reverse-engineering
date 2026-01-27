package com.chipsea.btcontrol.fragment.role;

import android.graphics.Color;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.chipsea.btcontrol.activity.family.RoleAddActivity;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.view.adapter.WheelViewAdapter;
import com.chipsea.view.wheel.TosAdapterView;
import com.chipsea.view.wheel.WheelView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class BirthdayFragment extends Fragment implements TosAdapterView.OnItemSelectedListener {
    private static String day;
    private static String month;
    private static String year;
    private WheelViewAdapter dateAdapter;
    private RoleAddActivity instance;
    private View mParentView;
    private ViewHolder mViewHolder;
    private WheelViewAdapter monthAdapter;
    private WheelViewAdapter yearAdapter;

    @Override // com.chipsea.view.wheel.TosAdapterView.OnItemSelectedListener
    public void onNothingSelected(TosAdapterView<?> tosAdapterView) {
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        WheelView dateView;
        WheelView monthView;
        WheelView yearView;

        private ViewHolder() {
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.mParentView = layoutInflater.inflate(R.layout.fragment_birthday, viewGroup, false);
        this.instance = (RoleAddActivity) getActivity();
        initRootView();
        return this.mParentView;
    }

    public static String getDate() {
        return year + "-" + (Integer.valueOf(month).intValue() < 10 ? "0" + Integer.parseInt(month) : month) + "-" + day;
    }

    private void initRootView() {
        year = "2000";
        month = "06";
        day = "07";
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.yearView = (WheelView) this.mParentView.findViewById(R.id.birthday_year);
        WheelViewAdapter wheelViewAdapter = new WheelViewAdapter(this.instance, 1900, 2100);
        this.yearAdapter = wheelViewAdapter;
        wheelViewAdapter.setGravity(5);
        initWheelView(this.mViewHolder.yearView, this.yearAdapter, 100);
        this.mViewHolder.yearView.setOnItemSelectedListener(this);
        this.mViewHolder.monthView = (WheelView) this.mParentView.findViewById(R.id.birthday_month);
        WheelViewAdapter wheelViewAdapter2 = new WheelViewAdapter(this.instance, 1, 12);
        this.monthAdapter = wheelViewAdapter2;
        wheelViewAdapter2.setGravity(1);
        initWheelView(this.mViewHolder.monthView, this.monthAdapter, 5);
        this.mViewHolder.monthView.setOnItemSelectedListener(this);
        this.mViewHolder.dateView = (WheelView) this.mParentView.findViewById(R.id.birthday_day);
        WheelViewAdapter wheelViewAdapter3 = new WheelViewAdapter(this.instance, 1, TimeUtil.getDaysWithDate(year + "-" + (Integer.parseInt(month) < 10 ? "0" + month : month) + "-01"));
        this.dateAdapter = wheelViewAdapter3;
        wheelViewAdapter3.setGravity(3);
        initWheelView(this.mViewHolder.dateView, this.dateAdapter, 11);
        this.mViewHolder.dateView.setOnItemSelectedListener(this);
    }

    private void initWheelView(WheelView wheelView, WheelViewAdapter wheelViewAdapter, int i) {
        if (wheelView != null) {
            wheelView.setBackgroundColor(0);
            wheelView.setAdapter((SpinnerAdapter) wheelViewAdapter);
            wheelView.setSelection(i);
            wheelViewAdapter.setTextColor(i, -1, Color.parseColor("#A0ffffff"));
        }
    }

    @Override // com.chipsea.view.wheel.TosAdapterView.OnItemSelectedListener
    public void onItemSelected(TosAdapterView<?> tosAdapterView, View view, int i, long j) {
        if (tosAdapterView == this.mViewHolder.yearView) {
            this.yearAdapter.setTextColor(i, -1, Color.parseColor("#A0ffffff"));
            this.yearAdapter.setGravity(5);
            year = ((TextView) view).getText().toString();
            this.dateAdapter.setDateRanger(TimeUtil.getDaysWithDate(year + "-" + (Integer.parseInt(month) < 10 ? "0" + month : month) + "-01"));
        } else if (tosAdapterView == this.mViewHolder.monthView) {
            this.monthAdapter.setTextColor(i, -1, Color.parseColor("#A0ffffff"));
            this.monthAdapter.setGravity(1);
            month = ((TextView) view).getText().toString();
            this.dateAdapter.setDateRanger(TimeUtil.getDaysWithDate(year + "-" + (Integer.parseInt(month) < 10 ? "0" + month : month) + "-01"));
        } else if (tosAdapterView == this.mViewHolder.dateView) {
            this.dateAdapter.setTextColor(i, -1, Color.parseColor("#A0ffffff"));
            this.dateAdapter.setGravity(3);
            day = ((TextView) view).getText().toString();
        }
    }
}
