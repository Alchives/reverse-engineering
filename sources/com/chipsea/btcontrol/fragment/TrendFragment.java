package com.chipsea.btcontrol.fragment;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.code.business.ImageBusiness;
import com.chipsea.code.db.RoleDataDayDBUtil;
import com.chipsea.code.db.RoleDataWeekDBUtil;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.listener.OnChangedListener;
import com.chipsea.code.listener.OnGridItemClicklisenter;
import com.chipsea.code.util.NetWorkUtil;
import com.chipsea.code.util.ScreenUtils;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.mode.json.JsonRoleDataDayInfo;
import com.chipsea.mode.json.JsonRoleDataWeekInfo;
import com.chipsea.view.ChartMarkerView;
import com.chipsea.view.CircleImageView;
import com.chipsea.view.CustomBarChart;
import com.chipsea.view.SelecteScrollView;
import com.chipsea.view.button.ThreeSwitchButton;
import com.chipsea.view.dialog.RoleGridDialog;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public class TrendFragment extends Fragment implements View.OnClickListener, SelecteScrollView.OnScrollingListener, OnChangedListener, OnGridItemClicklisenter {
    private static final String TAG = "TrendFragment";
    private int curDateType;
    private String curEndTDate;
    private int curItemType;
    private String curLastEndTDate;
    private String curLastStartDate;
    private RoleInfo curRole;
    private String curStartDate;
    private HttpsBusiness mApi;
    private DataEngine mDataEngine;
    private List<View> mDataTtems;
    private RoleGridDialog mRoleGridDialog;
    private ArrayList<RoleInfo> mRoleInfos;
    private ViewHolder mViewHolder;
    private ChartMarkerView markerView;
    private Map<String, Map<String, Map<String, List<float[]>>>> roleDataItenMap;

    @Override // com.chipsea.view.SelecteScrollView.OnScrollingListener
    public void onScrollingFinished(SelecteScrollView selecteScrollView, int i) {
    }

    @Override // com.chipsea.view.SelecteScrollView.OnScrollingListener
    public void onScrollingStarted(SelecteScrollView selecteScrollView) {
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        CustomTextView avageUnit;
        CustomTextView avageValue;
        ImageView back;
        CustomBarChart barChart;
        CustomTextView compareName;
        CustomTextView compareValue;
        ThreeSwitchButton dateSelecte;
        CustomTextView dateType;
        CustomTextView heightValue;
        ImageView left;
        CustomTextView lowValue;
        ImageView right;
        CircleImageView role;
        SelecteScrollView roleNameScrollView;
        CustomTextView selecteDate;
        ImageView share;
        CustomTextView weightValueUnit;
        CustomTextView weightWalue;

        private ViewHolder() {
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.fragment_trend, viewGroup, false);
        initView(inflate);
        return inflate;
    }

    private void initView(View view) {
        this.mViewHolder = new ViewHolder();
        ArrayList arrayList = new ArrayList();
        this.mDataTtems = arrayList;
        arrayList.add(view.findViewById(R.id.point1));
        this.mDataTtems.add(view.findViewById(R.id.point2));
        this.mDataTtems.add(view.findViewById(R.id.point3));
        this.mDataTtems.add(view.findViewById(R.id.point4));
        this.mDataTtems.add(view.findViewById(R.id.point5));
        this.mDataTtems.add(view.findViewById(R.id.point6));
        this.mDataTtems.add(view.findViewById(R.id.point7));
        this.mDataTtems.add(view.findViewById(R.id.point8));
        this.mViewHolder.back = (ImageView) view.findViewById(R.id.back);
        this.mViewHolder.role = (CircleImageView) view.findViewById(R.id.trend_head_image);
        this.mViewHolder.share = (ImageView) view.findViewById(R.id.trend_share);
        this.mViewHolder.left = (ImageView) view.findViewById(R.id.trend_date_selecte_left);
        this.mViewHolder.right = (ImageView) view.findViewById(R.id.trend_date_selecte_right);
        this.mViewHolder.selecteDate = (CustomTextView) view.findViewById(R.id.trend_date_time);
        this.mViewHolder.dateType = (CustomTextView) view.findViewById(R.id.trend_date_type);
        this.mViewHolder.avageValue = (CustomTextView) view.findViewById(R.id.ternd_average);
        this.mViewHolder.avageUnit = (CustomTextView) view.findViewById(R.id.trend_average_unit);
        this.mViewHolder.heightValue = (CustomTextView) view.findViewById(R.id.trend_value_heigh);
        this.mViewHolder.lowValue = (CustomTextView) view.findViewById(R.id.trend_velue_low);
        this.mViewHolder.compareName = (CustomTextView) view.findViewById(R.id.trend_compare_name);
        this.mViewHolder.compareValue = (CustomTextView) view.findViewById(R.id.trend_compare_value);
        this.mViewHolder.weightWalue = (CustomTextView) view.findViewById(R.id.trend_date);
        this.mViewHolder.weightValueUnit = (CustomTextView) view.findViewById(R.id.trend_weight_unit);
        this.mViewHolder.dateSelecte = (ThreeSwitchButton) view.findViewById(R.id.trend_date_selecte);
        this.mViewHolder.roleNameScrollView = (SelecteScrollView) view.findViewById(R.id.trend_role_name);
        this.mViewHolder.barChart = (CustomBarChart) view.findViewById(R.id.trend_chart);
        this.mViewHolder.back.setOnClickListener(this);
        this.mViewHolder.role.setOnClickListener(this);
        this.mViewHolder.share.setOnClickListener(this);
        this.mViewHolder.left.setOnClickListener(this);
        this.mViewHolder.right.setOnClickListener(this);
        this.mViewHolder.roleNameScrollView.setOnScrollingListener(this);
        this.mViewHolder.dateSelecte.setOnChangedListener(this);
        this.mDataEngine = DataEngine.getInstance(getContext());
        this.mApi = new HttpsBusiness(getContext());
        ArrayList<String> arrayList2 = new ArrayList<>();
        arrayList2.add(getString(R.string.trendWeightRecord));
        arrayList2.add(getString(R.string.trendBMIRecord));
        arrayList2.add(getString(R.string.trendFatRateRecord));
        arrayList2.add(getString(R.string.trendVisceralFatRecord));
        arrayList2.add(getString(R.string.trendMuscleRecord));
        arrayList2.add(getString(R.string.trendBoneRecord));
        arrayList2.add(getString(R.string.trendWaterRecord));
        arrayList2.add(getString(R.string.trendMetabolismRecord));
        this.mViewHolder.roleNameScrollView.setTexts(arrayList2);
        this.markerView = new ChartMarkerView(getContext(), R.layout.custom_marker_view, getString(this.mDataEngine.getWeightExchangeUnit()));
        this.mViewHolder.barChart.setMarkerView(this.markerView);
        this.roleDataItenMap = new HashMap();
        initValue();
    }

    private void initValue() {
        initRoleDataIetmMap();
        this.curItemType = 0;
        this.mViewHolder.dateSelecte.setChecked(0);
        this.curRole = this.mDataEngine.getMainRole();
        setIcon();
    }

    private void initRoleDataIetmMap() {
        ArrayList<RoleInfo> findRoleALL = this.mDataEngine.findRoleALL();
        this.mRoleInfos = findRoleALL;
        Iterator<RoleInfo> it = findRoleALL.iterator();
        while (it.hasNext()) {
            RoleInfo next = it.next();
            this.roleDataItenMap.put(next.getId() + "", getDateMap(next.getId()));
        }
    }

    private Map<String, Map<String, List<float[]>>> getDateMap(int i) {
        HashMap hashMap = new HashMap();
        hashMap.put("0", getDataMap(i, 0));
        hashMap.put("1", getDataMap(i, 1));
        hashMap.put("2", getDataMap(i, 2));
        return hashMap;
    }

    private Map<String, List<float[]>> getDataMap(int i, int i2) {
        HashMap hashMap = new HashMap();
        if (i2 == 0) {
            String[] weekDateRange = TimeUtil.getWeekDateRange(TimeUtil.getCurDate());
            String[] weekDateRange2 = TimeUtil.getWeekDateRange(TimeUtil.minusOneDay(weekDateRange[0]));
            this.mDataEngine.findRoleDataWithArgs(hashMap, i2, i, weekDateRange[0], weekDateRange[1]);
            this.mDataEngine.findRoleDataWithArgs(hashMap, i2, i, weekDateRange2[0], weekDateRange2[1]);
        } else if (1 == i2) {
            String[] monthDateRange = TimeUtil.getMonthDateRange(TimeUtil.getCurDate());
            String[] monthDateRange2 = TimeUtil.getMonthDateRange(TimeUtil.minusOneDay(monthDateRange[0]));
            this.mDataEngine.findRoleDataWithArgs(hashMap, i2, i, monthDateRange[0], monthDateRange[1]);
            this.mDataEngine.findRoleDataWithArgs(hashMap, i2, i, monthDateRange2[0], monthDateRange2[1]);
        } else if (2 == i2) {
            String[] quarterDateRange = TimeUtil.getQuarterDateRange(TimeUtil.getCurDate());
            String[] quarterDateRange2 = TimeUtil.getQuarterDateRange(TimeUtil.minusOneDay(quarterDateRange[0]));
            this.mDataEngine.findRoleDataWithArgs(hashMap, i2, i, quarterDateRange[0], quarterDateRange[1]);
            this.mDataEngine.findRoleDataWithArgs(hashMap, i2, i, quarterDateRange2[0], quarterDateRange2[1]);
        }
        return hashMap;
    }

    private void setIcon() {
        new ImageBusiness(getContext());
        ImageBusiness.setIcon(this.mViewHolder.role, this.curRole.getIcon_image_path(), R.mipmap.default_head_image);
    }

    private void update() {
        setView();
    }

    private void setView() {
        String str;
        String str2;
        String string;
        setChartData();
        if (this.mViewHolder != null && this.curRole != null) {
            DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
            decimalFormatSymbols.setDecimalSeparator('.');
            DecimalFormat decimalFormat = new DecimalFormat("##0.0", decimalFormatSymbols);
            int i = this.curItemType;
            String str3 = "";
            if (i == 0 || i == 5) {
                this.mViewHolder.avageValue.setText(this.mDataEngine.getWeightExchangeValue(this.mViewHolder.barChart.getAverage(), str3, (byte) 1));
                this.mViewHolder.avageUnit.setText(getString(this.mDataEngine.getWeightExchangeUnit()));
                this.mViewHolder.heightValue.setText(this.mDataEngine.getWeightExchangeValue(this.mViewHolder.barChart.getYMMax(), str3, (byte) 1));
                this.mViewHolder.lowValue.setText(this.mDataEngine.getWeightExchangeValue(this.mViewHolder.barChart.getYMMin(), str3, (byte) 1));
                this.mViewHolder.compareName.setText(getCompareName());
                this.mViewHolder.compareValue.setText(getCompareValue(getString(this.mDataEngine.getWeightExchangeUnit())));
            } else {
                this.mViewHolder.avageValue.setText(decimalFormat.format((double) this.mViewHolder.barChart.getAverage()) + str3);
                int i2 = this.curItemType;
                if (i2 == 7) {
                    this.mViewHolder.avageUnit.setText(R.string.metabolismUnit);
                } else if (i2 == 1) {
                    this.mViewHolder.avageUnit.setText(str3);
                } else {
                    this.mViewHolder.avageUnit.setText("%");
                }
                this.mViewHolder.heightValue.setText(decimalFormat.format((double) this.mViewHolder.barChart.getYMMax()));
                this.mViewHolder.lowValue.setText(decimalFormat.format((double) this.mViewHolder.barChart.getYMMin()));
                this.mViewHolder.compareName.setText(getCompareName());
                this.mViewHolder.compareValue.setText(getCompareValue("%"));
            }
            this.mViewHolder.weightWalue.setText(this.mViewHolder.barChart.valid());
            int i3 = this.curDateType;
            if (i3 == 0) {
                String string2 = getContext().getString(R.string.time_format_style1);
                str = TimeUtil.dateFormatChange(this.curStartDate, "yyyy-MM-dd", string2) + " ~ " + TimeUtil.dateFormatChange(this.curEndTDate, "yyyy-MM-dd", string2);
                this.mViewHolder.weightValueUnit.setText(getString(R.string.day));
            } else {
                if (i3 == 1) {
                    str2 = TimeUtil.dateFormatChange(this.curStartDate, "yyyy-MM-dd", getContext().getString(R.string.time_format_style2));
                    string = getString(R.string.day);
                    this.mViewHolder.weightValueUnit.setText(getString(R.string.day));
                } else if (i3 == 2) {
                    String string3 = getContext().getString(R.string.time_format_style2);
                    str2 = TimeUtil.dateFormatChange(this.curStartDate, "yyyy-MM-dd", string3) + " - " + TimeUtil.dateFormatChange(this.curEndTDate, "yyyy-MM-dd", string3);
                    string = getString(R.string.week);
                    this.mViewHolder.weightValueUnit.setText(getString(R.string.week));
                } else {
                    str = str3;
                }
                str3 = string;
                str = str2;
            }
            this.mViewHolder.dateType.setText(str3);
            this.mViewHolder.selecteDate.setText(str);
        }
    }

    private String getCompareValueEx(float f) {
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        int i = this.curItemType;
        if (i == 0 || i == 5) {
            int i2 = (f > 0.0f ? 1 : (f == 0.0f ? 0 : -1));
            if (i2 > 0) {
                return "+" + this.mDataEngine.getWeightExchangeValue(f, "", (byte) 5);
            }
            if (i2 == 0) {
                return "" + new DecimalFormat("##0.00", decimalFormatSymbols).format((double) f);
            }
            return "-" + this.mDataEngine.getWeightExchangeValue(Math.abs(f), "", (byte) 5);
        } else if (f > 0.0f) {
            return "+" + new DecimalFormat("##0.00", decimalFormatSymbols).format((double) f);
        } else {
            return new DecimalFormat("##0.00", decimalFormatSymbols).format((double) f);
        }
    }

    public String getCompareValue(String str) {
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        float average = this.mViewHolder.barChart.getAverage();
        float lasAverage = this.mViewHolder.barChart.getLasAverage();
        float f = average - lasAverage;
        if (lasAverage == 0.0f || Float.compare(Math.abs(f), average) == 0 || Float.compare(Math.abs(f), lasAverage) == 0) {
            return "- -";
        }
        if (f > 0.0f) {
            if (str.equals("%")) {
                return "+" + new DecimalFormat("##0.0", decimalFormatSymbols).format((double) f);
            }
            return getCompareValueEx(f);
        } else if (str.equals("%")) {
            return new DecimalFormat("##0.0", decimalFormatSymbols).format((double) f);
        } else {
            return getCompareValueEx(f);
        }
    }

    public int getCompareName() {
        int i = this.curDateType;
        if (i == 1) {
            return R.string.trendCompareLastMonth;
        }
        if (i == 2) {
            return R.string.trendCompareLastQuarter;
        }
        return R.string.trendCompareLastWeek;
    }

    private List<RoleDataInfo> setRoleDataMap() {
        if (this.roleDataItenMap.get(this.curRole.getId() + "").get(this.curDateType + "").get(this.curStartDate) == null) {
            this.mDataEngine.findRoleDataWithArgs(this.roleDataItenMap.get(this.curRole.getId() + "").get(this.curDateType + ""), this.curDateType, this.curRole.getId(), this.curStartDate, this.curEndTDate);
        }
        if (this.roleDataItenMap.get(this.curRole.getId() + "").get(this.curDateType + "").get(this.curLastStartDate) == null) {
            return this.mDataEngine.findRoleDataWithArgs(this.roleDataItenMap.get(this.curRole.getId() + "").get(this.curDateType + ""), this.curDateType, this.curRole.getId(), this.curLastStartDate, this.curLastEndTDate);
        }
        return null;
    }

    private void getProfile(String str, String str2, String str3) {
        if (NetWorkUtil.isNetworkConnected(getContext())) {
            this.mApi.getProfile((long) this.curRole.getId(), str, TimeUtil.dateFormatChange(str2, "yyyy-MM-dd", "yyyyMMdd"), TimeUtil.dateFormatChange(str3, "yyyy-MM-dd", "yyyyMMdd"), 8);
            this.mApi.setApiImplListener(new ApiImplListener() { // from class: com.chipsea.btcontrol.fragment.TrendFragment.1
                int roleId;

                @Override // com.chipsea.code.listener.ApiImplListener
                public void onFailure(String str4, int i) {
                }

                {
                    this.roleId = TrendFragment.this.curRole.getId();
                }

                @Override // com.chipsea.code.listener.ApiImplListener
                public void onSuccess(Object obj, Type type) {
                    if (obj != null) {
                        ArrayList<RoleDataInfo> arrayList = new ArrayList<>();
                        if (type == JsonRoleDataDayInfo.getType()) {
                            Map<String, RoleDataInfo> gson = JsonRoleDataDayInfo.gson(obj);
                            if (gson.size() != 0) {
                                RoleDataDayDBUtil instance = RoleDataDayDBUtil.getInstance(TrendFragment.this.getContext());
                                for (Map.Entry<String, RoleDataInfo> entry : gson.entrySet()) {
                                    String dateFormatChange = TimeUtil.dateFormatChange(entry.getKey(), "yyyyMMdd", "yyyy-MM-dd");
                                    RoleDataInfo value = entry.getValue();
                                    value.setRole_id(this.roleId);
                                    value.setWeight_time(dateFormatChange);
                                    arrayList.add(value);
                                    if (instance.findRoleDataDay(dateFormatChange, this.roleId) == null) {
                                        instance.createRoleDataDay(value);
                                    } else {
                                        instance.modifyRoleDataDay(value);
                                    }
                                }
                            } else {
                                return;
                            }
                        } else if (type == JsonRoleDataWeekInfo.getType()) {
                            Map<String, RoleDataInfo> gson2 = JsonRoleDataWeekInfo.gson(obj);
                            if (gson2.size() != 0) {
                                RoleDataWeekDBUtil instance2 = RoleDataWeekDBUtil.getInstance(TrendFragment.this.getContext());
                                for (Map.Entry<String, RoleDataInfo> entry2 : gson2.entrySet()) {
                                    String dateFormatChange2 = TimeUtil.dateFormatChange(entry2.getKey(), "yyyyMMdd", "yyyy-MM-dd");
                                    RoleDataInfo value2 = entry2.getValue();
                                    value2.setRole_id(this.roleId);
                                    value2.setWeight_time(dateFormatChange2);
                                    arrayList.add(value2);
                                    if (instance2.findRoleDataWeekByTimeAndRoleId(dateFormatChange2, this.roleId) == null) {
                                        instance2.createRoleDataWeek(value2);
                                    } else {
                                        instance2.modifyRoleDataWeek(value2);
                                    }
                                }
                            } else {
                                return;
                            }
                        }
                        if (TrendFragment.this.roleDataItenMap != null) {
                            if (type == JsonRoleDataDayInfo.getType()) {
                                if (TrendFragment.this.curDateType == 0 && arrayList.size() <= 7) {
                                    TrendFragment.this.mDataEngine.findRoleDataWithArgs((Map) ((Map) TrendFragment.this.roleDataItenMap.get(this.roleId + "")).get("0"), 0, arrayList);
                                } else if (TrendFragment.this.curDateType != 2) {
                                    TrendFragment.this.mDataEngine.findRoleDataWithArgs((Map) ((Map) TrendFragment.this.roleDataItenMap.get(this.roleId + "")).get("1"), 1, arrayList);
                                }
                            } else if (type == JsonRoleDataWeekInfo.getType()) {
                                TrendFragment.this.mDataEngine.findRoleDataWithArgs((Map) ((Map) TrendFragment.this.roleDataItenMap.get(this.roleId + "")).get("2"), 2, arrayList);
                            }
                        }
                    }
                }
            });
        }
    }

    private void setChartData() {
        float[] fArr;
        float[] fArr2;
        ArrayList<String> arrayList = new ArrayList<>();
        List<float[]> list = this.roleDataItenMap.get(this.curRole.getId() + "").get(this.curDateType + "").get(this.curStartDate);
        List<float[]> list2 = this.roleDataItenMap.get(this.curRole.getId() + "").get(this.curDateType + "").get(this.curLastStartDate);
        int i = this.curDateType;
        int i2 = 0;
        if (i == 0) {
            i2 = 7;
            arrayList.add(getString(R.string.sun));
            arrayList.add(getString(R.string.mon));
            arrayList.add(getString(R.string.tue));
            arrayList.add(getString(R.string.wed));
            arrayList.add(getString(R.string.thu));
            arrayList.add(getString(R.string.fri));
            arrayList.add(getString(R.string.sat));
        } else if (1 == i) {
            int daysWithDate = TimeUtil.getDaysWithDate(this.curStartDate);
            while (i2 < daysWithDate) {
                i2++;
                arrayList.add(i2 + "");
            }
            i2 = daysWithDate;
        } else if (2 == i) {
            while (i2 < 13) {
                i2++;
                arrayList.add(i2 + "");
            }
            i2 = 13;
        }
        if (list != null) {
            fArr = list.get(this.curItemType);
        } else {
            fArr = new float[i2];
        }
        if (list2 != null) {
            fArr2 = list2.get(this.curItemType);
        } else {
            fArr2 = new float[i2];
        }
        this.mViewHolder.barChart.setItemData(fArr, arrayList);
        this.mViewHolder.barChart.setLastItemData(fArr2);
    }

    @Override // com.chipsea.code.listener.OnChangedListener
    public void OnChanged(View view, int i) {
        String str;
        List<RoleDataInfo> roleDataMap;
        int intValue = Integer.valueOf(i).intValue();
        this.curDateType = intValue;
        if (intValue == 0) {
            String[] weekDateRange = TimeUtil.getWeekDateRange(TimeUtil.getCurDate());
            String str2 = weekDateRange[0];
            this.curStartDate = str2;
            this.curEndTDate = weekDateRange[1];
            String[] weekDateRange2 = TimeUtil.getWeekDateRange(TimeUtil.minusOneDay(str2));
            this.curLastStartDate = weekDateRange2[0];
            this.curLastEndTDate = weekDateRange2[1];
        } else if (1 == intValue) {
            String[] monthDateRange = TimeUtil.getMonthDateRange(TimeUtil.getCurDate());
            String str3 = monthDateRange[0];
            this.curStartDate = str3;
            this.curEndTDate = monthDateRange[1];
            String[] monthDateRange2 = TimeUtil.getMonthDateRange(TimeUtil.minusOneDay(str3));
            this.curLastStartDate = monthDateRange2[0];
            this.curLastEndTDate = monthDateRange2[1];
        } else if (2 == intValue) {
            String[] quarterDateRange = TimeUtil.getQuarterDateRange(TimeUtil.getCurDate());
            String str4 = quarterDateRange[0];
            this.curStartDate = str4;
            this.curEndTDate = quarterDateRange[1];
            String[] quarterDateRange2 = TimeUtil.getQuarterDateRange(TimeUtil.minusOneDay(str4));
            this.curLastStartDate = quarterDateRange2[0];
            this.curLastEndTDate = quarterDateRange2[1];
            str = "week";
            roleDataMap = setRoleDataMap();
            if (roleDataMap != null || roleDataMap.size() == 0) {
                getProfile(str, this.curLastStartDate, this.curLastEndTDate);
            }
            update();
        }
        str = "day";
        roleDataMap = setRoleDataMap();
        if (roleDataMap != null) {
        }
        getProfile(str, this.curLastStartDate, this.curLastEndTDate);
        update();
    }

    @Override // com.chipsea.code.listener.OnGridItemClicklisenter
    public void onItemClick(RoleInfo roleInfo, int i) {
        this.mViewHolder.dateSelecte.setChecked(0);
        this.curRole = roleInfo;
        setIcon();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        String str;
        List<RoleDataInfo> roleDataMap;
        if (!ScreenUtils.isFastClick(500)) {
            if (view == this.mViewHolder.back) {
                getActivity().finish();
            } else if (view == this.mViewHolder.share) {
                this.mApi.onShare(getActivity(), null);
            } else if (view == this.mViewHolder.role) {
                this.mRoleGridDialog = null;
                RoleGridDialog roleGridDialog = new RoleGridDialog(getContext(), this.mRoleInfos, (int) (((float) this.mViewHolder.roleNameScrollView.getWidth()) * 0.9f), -2);
                this.mRoleGridDialog = roleGridDialog;
                roleGridDialog.setOnGridItemClicklisenter(this);
                this.mRoleGridDialog.showDialog();
            } else if (view == this.mViewHolder.left) {
                if (TimeUtil.compareTime(this.curStartDate, this.curRole.getCreate_time()) <= 0) {
                    Toast.makeText(getContext(), R.string.trendNoDataMore, 0).show();
                    return;
                }
                String str2 = this.curLastStartDate;
                this.curStartDate = str2;
                this.curEndTDate = this.curLastEndTDate;
                int i = this.curDateType;
                if (i == 0) {
                    String[] weekDateRange = TimeUtil.getWeekDateRange(TimeUtil.minusOneDay(str2));
                    this.curLastStartDate = weekDateRange[0];
                    this.curLastEndTDate = weekDateRange[1];
                } else if (1 == i) {
                    String[] monthDateRange = TimeUtil.getMonthDateRange(TimeUtil.minusOneDay(str2));
                    this.curLastStartDate = monthDateRange[0];
                    this.curLastEndTDate = monthDateRange[1];
                } else if (2 == i) {
                    String[] quarterDateRange = TimeUtil.getQuarterDateRange(TimeUtil.minusOneDay(str2));
                    this.curLastStartDate = quarterDateRange[0];
                    this.curLastEndTDate = quarterDateRange[1];
                    str = "week";
                    roleDataMap = setRoleDataMap();
                    if (roleDataMap != null || roleDataMap.size() == 0) {
                        getProfile(str, this.curLastStartDate, this.curLastEndTDate);
                    }
                    update();
                }
                str = "day";
                roleDataMap = setRoleDataMap();
                if (roleDataMap != null) {
                }
                getProfile(str, this.curLastStartDate, this.curLastEndTDate);
                update();
            } else if (view != this.mViewHolder.right) {
            } else {
                if (TimeUtil.compareTime(this.curEndTDate, TimeUtil.getCurDate()) >= 0) {
                    Toast.makeText(getContext(), R.string.trendNoDataMore, 0).show();
                    return;
                }
                this.curLastStartDate = this.curStartDate;
                String str3 = this.curEndTDate;
                this.curLastEndTDate = str3;
                int i2 = this.curDateType;
                if (i2 == 0) {
                    String[] weekDateRange2 = TimeUtil.getWeekDateRange(TimeUtil.addOneDay(str3));
                    this.curStartDate = weekDateRange2[0];
                    this.curEndTDate = weekDateRange2[1];
                } else if (1 == i2) {
                    String[] monthDateRange2 = TimeUtil.getMonthDateRange(TimeUtil.addOneDay(str3));
                    this.curStartDate = monthDateRange2[0];
                    this.curEndTDate = monthDateRange2[1];
                } else if (2 == i2) {
                    String[] quarterDateRange2 = TimeUtil.getQuarterDateRange(TimeUtil.addOneDay(str3));
                    this.curStartDate = quarterDateRange2[0];
                    this.curEndTDate = quarterDateRange2[1];
                }
                update();
            }
        }
    }

    @Override // com.chipsea.view.SelecteScrollView.OnScrollingListener
    public void onChanged(SelecteScrollView selecteScrollView, int i) {
        this.curItemType = i;
        this.markerView.setCurItem(i);
        setRoleDataMap();
        update();
        for (int i2 = 0; i2 < this.mDataTtems.size(); i2++) {
            if (i2 == i) {
                this.mDataTtems.get(i2).setBackgroundResource(R.drawable.trend_item_on);
            } else {
                this.mDataTtems.get(i2).setBackgroundResource(R.drawable.trend_item_off);
            }
        }
    }
}
