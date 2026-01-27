package com.chipsea.view.adapter;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout;
import com.chipsea.code.business.ImageBusiness;
import com.chipsea.code.db.RoleDBUtil;
import com.chipsea.code.db.RoleDataDBUtil;
import com.chipsea.code.engine.CsBtEngine;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.OnChangedListener;
import com.chipsea.code.listener.OnswipeItemClicklisenter;
import com.chipsea.code.util.LanguageUIUtil;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.mode.SwipeDataItem;
import com.chipsea.view.CircleImageView;
import com.chipsea.view.gif.GifImageView;
import com.chipsea.view.text.CustomTextView;
import com.fasterxml.jackson.core.util.MinimalPrettyPrinter;
import com.leaone.btcontrol.view_library.R;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class DynamicWeightAdapter extends BaseAdapter implements View.OnClickListener {
    public static final int CHANGE_BLUETOOTH_STATE = 0;
    public static final int CHANGE_DELETE_STATE = 2;
    public static final int CHANGE_WEIGHT_ADD_STATE = 1;
    private Context context;
    private List<SwipeDataItem> dataItems;
    private RoleDataInfo deleteDataInfo;
    private View emptyView;
    private DecimalFormat format;
    private int gifsize;
    private ViewHolder holder;
    private int imageId;
    private OnChangedListener l;
    private DataEngine mDataEngine;
    private LayoutInflater mInflater;
    private List<BGASwipeItemLayout> mOpenedSil = new ArrayList();
    private RoleDBUtil mRoleDBUtil;
    private List<RoleDataInfo> mRoleDataInfos;
    private StandardUtil mStandardUtil;
    private OnswipeItemClicklisenter onswipeItemClicklisenter;
    private String state;
    private WViewHolder wHolder;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return (long) i;
    }

    public DynamicWeightAdapter(Context context, List<RoleDataInfo> list, String str, int i) {
        this.context = context;
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        this.format = new DecimalFormat("##0.0", decimalFormatSymbols);
        this.mRoleDBUtil = RoleDBUtil.getInstance(context);
        this.mStandardUtil = StandardUtil.getInstance(context);
        this.mDataEngine = DataEngine.getInstance(context);
        this.mInflater = LayoutInflater.from(context);
        reLoadData(list, str, i);
        Bitmap decodeResource = BitmapFactory.decodeResource(context.getResources(), R.mipmap.weight_bg);
        this.gifsize = Math.min(decodeResource.getHeight(), decodeResource.getWidth());
    }

    public void setEmptyVIew(View view) {
        this.emptyView = view;
    }

    public void delete(RoleDataInfo roleDataInfo) {
        int i = 0;
        while (true) {
            if (i >= this.mRoleDataInfos.size()) {
                i = -1;
                break;
            } else if (this.mRoleDataInfos.get(i).getWeight_time().equals(roleDataInfo.getWeight_time())) {
                break;
            } else {
                i++;
            }
        }
        if (i != -1) {
            onDelete(i);
        }
    }

    public void reLoadData(List<RoleDataInfo> list, String str, int i) {
        this.state = str;
        this.imageId = i;
        this.mRoleDataInfos = list;
        List<SwipeDataItem> onSwipeDatas = onSwipeDatas(list);
        this.dataItems = onSwipeDatas;
        onSwipeDataItems(onSwipeDatas);
        notifyDataSetChanged();
    }

    public void upData(List<RoleDataInfo> list) {
        List<SwipeDataItem> onSwipeDatas = onSwipeDatas(list);
        if (this.dataItems == null) {
            this.dataItems = new ArrayList();
        }
        if (onSwipeDatas != null && onSwipeDatas.size() > 0) {
            this.mRoleDataInfos.addAll(list);
            this.dataItems.addAll(onSwipeDatas);
        }
        onSwipeDataItems(this.dataItems);
        notifyDataSetChanged();
    }

    public List<RoleDataInfo> getItems() {
        return this.mRoleDataInfos;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        List<SwipeDataItem> list = this.dataItems;
        if (list == null) {
            return 1;
        }
        return 1 + list.size();
    }

    @Override // android.widget.Adapter
    public RoleDataInfo getItem(int i) {
        List<RoleDataInfo> list = this.mRoleDataInfos;
        if (list == null) {
            return null;
        }
        return list.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        if (this.emptyView != null) {
            if (getCount() == 1) {
                this.emptyView.setVisibility(0);
                this.emptyView.setBackgroundResource(LanguageUIUtil.getInstance(this.context).getRoleDataEmptyDrawbleResId());
            } else {
                this.emptyView.setVisibility(8);
            }
        }
        if (i == 0) {
            return onWeightData(viewGroup);
        }
        return onRoleData(i - 1, view, viewGroup);
    }

    private List<SwipeDataItem> onSwipeDatas(List<RoleDataInfo> list) {
        if (list == null || list.size() == 0) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < list.size(); i++) {
            SwipeDataItem swipeData = toSwipeData(list.get(i));
            if (swipeData != null) {
                arrayList.add(swipeData);
            }
        }
        return arrayList;
    }

    private void onSwipeDataItems(List<SwipeDataItem> list) {
        if (!(list == null || list.size() == 0)) {
            String date = list.get(0).getDate();
            String nickName = list.get(0).getNickName();
            list.get(0).setHasHeadable(true);
            for (int i = 1; i < list.size(); i++) {
                if (!list.get(i).getDate().equals(date)) {
                    String nickName2 = list.get(i).getNickName();
                    String date2 = list.get(i).getDate();
                    list.get(i).setHasHeadable(true);
                    nickName = nickName2;
                    date = date2;
                } else if (nickName.equals(list.get(i).getNickName())) {
                    list.get(i).setHasHeadable(false);
                } else {
                    nickName = list.get(i).getNickName();
                    list.get(i).setHasHeadable(true);
                }
            }
        }
    }

    private SwipeDataItem toSwipeData(RoleDataInfo roleDataInfo) {
        RoleInfo findRoleById = this.mRoleDBUtil.findRoleById(roleDataInfo.getRole_id());
        if (findRoleById == null) {
            return null;
        }
        SwipeDataItem swipeDataItem = new SwipeDataItem();
        swipeDataItem.setDate(roleDataInfo.getWeight_time().split(MinimalPrettyPrinter.DEFAULT_ROOT_VALUE_SEPARATOR)[0]);
        swipeDataItem.setAxunge(roleDataInfo.getAxunge());
        swipeDataItem.setWeight(roleDataInfo.getWeight());
        swipeDataItem.setTime(TimeUtil.dateFormatChange(roleDataInfo.getWeight_time(), TimeUtil.TIME_FORMAT1, "HH:mm"));
        swipeDataItem.setNickName(findRoleById.getNickname());
        swipeDataItem.setImgeUrl(findRoleById.getIcon_image_path());
        swipeDataItem.setScaleWeight(roleDataInfo.getScaleWeight());
        swipeDataItem.setScaleProperty(roleDataInfo.getScaleProperty());
        return swipeDataItem;
    }

    private View onWeightData(ViewGroup viewGroup) {
        View inflate = this.mInflater.inflate(R.layout.item_swipe_weight, viewGroup, false);
        WViewHolder wViewHolder = new WViewHolder();
        this.wHolder = wViewHolder;
        wViewHolder.state = (CustomTextView) inflate.findViewById(R.id.item_swipe_weight_state);
        this.wHolder.weightValue = (CustomTextView) inflate.findViewById(R.id.item_swipe_weight_value);
        this.wHolder.weightUnit = (CustomTextView) inflate.findViewById(R.id.item_swipe_weight_unit);
        this.wHolder.lastWeekCompareUnit = (CustomTextView) inflate.findViewById(R.id.item_swipe_week_compare_unit);
        this.wHolder.lastWeekCompareValue = (CustomTextView) inflate.findViewById(R.id.item_swipe_week_compare_value);
        this.wHolder.bmi = (CustomTextView) inflate.findViewById(R.id.item_swipe_weight_bmi_value);
        this.wHolder.goalCompareUnit = (CustomTextView) inflate.findViewById(R.id.item_swipe_goal_compare_unit);
        this.wHolder.goalCompareValue = (CustomTextView) inflate.findViewById(R.id.item_swipe_goal_compare_value);
        this.wHolder.weightAdd = (ImageView) inflate.findViewById(R.id.item_swipe_weight_add);
        this.wHolder.stateImage = (ImageView) inflate.findViewById(R.id.item_swipe_weight_state_image);
        this.wHolder.gif = (GifImageView) inflate.findViewById(R.id.item_swipe_weight_gif);
        initGif();
        if (this.mRoleDataInfos.size() == 0) {
            this.wHolder.weightValue.setText("0.0");
        } else {
            this.wHolder.weightValue.setText(this.mStandardUtil.getWeightExchangeValue(this.mRoleDataInfos.get(0).getWeight(), this.mRoleDataInfos.get(0).getScaleWeight(), this.mRoleDataInfos.get(0).getScaleProperty()));
        }
        this.wHolder.weightUnit.setText(String.format(this.context.getString(R.string.dynamicCurWeight), this.context.getString(this.mStandardUtil.getWeightExchangeUnit())));
        this.wHolder.lastWeekCompareUnit.setText(Html.fromHtml(String.format(this.context.getString(R.string.dynamicCompareLastWeek), "<small>" + this.context.getString(this.mStandardUtil.getWeightExchangeUnit()) + "</small>")));
        this.wHolder.goalCompareUnit.setText(Html.fromHtml(String.format(this.context.getString(R.string.dynamicCompareGoal), "<small>" + this.context.getString(this.mStandardUtil.getWeightExchangeUnit()) + "</small>")));
        this.wHolder.weightAdd.setOnClickListener(this);
        this.wHolder.state.setOnClickListener(this);
        if (this.mDataEngine.isBluetoothBounded()) {
            if (!CsBtEngine.getInstance(this.context).isBluetoothEnable()) {
                this.wHolder.stateImage.setImageResource(R.mipmap.ble_noconnect);
                this.wHolder.state.setText(R.string.reportStateClose);
            } else if (this.mDataEngine.isFatScale()) {
                this.wHolder.stateImage.setImageResource(R.mipmap.ble_connecting_2);
                this.wHolder.state.setText(R.string.reportStateWatting);
            } else {
                this.wHolder.stateImage.setImageResource(R.mipmap.ble_connecting_1);
                this.wHolder.state.setText("");
            }
            this.wHolder.state.setClickable(false);
        } else {
            this.wHolder.stateImage.setImageResource(R.mipmap.ble_connecting_1);
            this.wHolder.state.setText(R.string.reportBoundTip);
            this.wHolder.state.setClickable(true);
        }
        this.wHolder.stateImage.setImageResource(this.imageId);
        this.wHolder.state.setText(this.state);
        setCompareData(this.mRoleDataInfos.size() == 0 ? new RoleDataInfo() : this.mRoleDataInfos.get(0));
        return inflate;
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [java.io.IOException, java.io.InputStream] */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:11:0x0065
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1148)
        	at jadx.core.dex.visitors.regions.RegionMaker.processTryCatchBlocks(RegionMaker.java:1020)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:55)
        */
    public void initGif() {
        /*
            r6 = this;
            android.widget.FrameLayout$LayoutParams r0 = new android.widget.FrameLayout$LayoutParams
            int r1 = r6.gifsize
            r0.<init>(r1, r1)
            r1 = 17
            r0.gravity = r1
            com.chipsea.view.adapter.DynamicWeightAdapter$WViewHolder r1 = r6.wHolder
            com.chipsea.view.gif.GifImageView r1 = r1.gif
            r1.setLayoutParams(r0)
            com.chipsea.view.adapter.DynamicWeightAdapter$WViewHolder r0 = r6.wHolder
            com.chipsea.view.gif.GifImageView r0 = r0.gif
            android.content.Context r1 = r6.context
            r2 = 1090519040(0x41000000, float:8.0)
            int r1 = com.chipsea.code.util.ImageUtil.dip2px(r1, r2)
            android.content.Context r3 = r6.context
            int r3 = com.chipsea.code.util.ImageUtil.dip2px(r3, r2)
            android.content.Context r4 = r6.context
            int r4 = com.chipsea.code.util.ImageUtil.dip2px(r4, r2)
            android.content.Context r5 = r6.context
            int r2 = com.chipsea.code.util.ImageUtil.dip2px(r5, r2)
            r0.setPadding(r1, r3, r4, r2)
            r0 = 0
            android.content.Context r1 = r6.context     // Catch: IOException -> 0x005b, all -> 0x0059
            android.content.res.AssetManager r1 = r1.getAssets()     // Catch: IOException -> 0x005b, all -> 0x0059
            java.lang.String r2 = "weight.gif"
            java.io.InputStream r0 = r1.open(r2)     // Catch: IOException -> 0x005b, all -> 0x0059
            int r1 = r0.available()     // Catch: IOException -> 0x005b, all -> 0x0059
            byte[] r1 = new byte[r1]     // Catch: IOException -> 0x005b, all -> 0x0059
            r0.read(r1)     // Catch: IOException -> 0x005b, all -> 0x0059
            com.chipsea.view.adapter.DynamicWeightAdapter$WViewHolder r2 = r6.wHolder     // Catch: IOException -> 0x005b, all -> 0x0059
            com.chipsea.view.gif.GifImageView r2 = r2.gif     // Catch: IOException -> 0x005b, all -> 0x0059
            r2.setBytes(r1)     // Catch: IOException -> 0x005b, all -> 0x0059
            r0.close()     // Catch: IOException -> 0x005b, all -> 0x0059
            if (r0 == 0) goto L_0x0069
            r0.close()     // Catch: IOException -> 0x0065
            goto L_0x0069
        L_0x0059:
            r1 = move-exception
            goto L_0x006a
        L_0x005b:
            r1 = move-exception
            r1.printStackTrace()     // Catch: all -> 0x0059
            if (r0 == 0) goto L_0x0069
            r0.close()     // Catch: IOException -> 0x0065
            goto L_0x0069
        L_0x0065:
            r0 = move-exception
            r0.printStackTrace()
        L_0x0069:
            return
        L_0x006a:
            if (r0 == 0) goto L_0x0074
            r0.close()     // Catch: IOException -> 0x0070
            goto L_0x0074
        L_0x0070:
            r0 = move-exception
            r0.printStackTrace()
        L_0x0074:
            throw r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.view.adapter.DynamicWeightAdapter.initGif():void");
    }

    public void startGif() {
        this.wHolder.gif.setRepeatCount(1);
        this.wHolder.gif.startAnimation();
        this.wHolder.gif.setOnFrameAvailable(new GifImageView.OnFrameAvailable() { // from class: com.chipsea.view.adapter.DynamicWeightAdapter.1
            @Override // com.chipsea.view.gif.GifImageView.OnFrameAvailable
            public Bitmap onFrameAvailable(final Bitmap bitmap) {
                ((Activity) DynamicWeightAdapter.this.context).runOnUiThread(new Runnable() { // from class: com.chipsea.view.adapter.DynamicWeightAdapter.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        DynamicWeightAdapter.this.wHolder.gif.setImageBitmap(bitmap);
                    }
                });
                return bitmap;
            }
        });
    }

    public void setOnChangedListener(OnChangedListener onChangedListener) {
        this.l = onChangedListener;
    }

    public void setOnswipeItemClicklisenter(OnswipeItemClicklisenter onswipeItemClicklisenter) {
        this.onswipeItemClicklisenter = onswipeItemClicklisenter;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        OnChangedListener onChangedListener;
        WViewHolder wViewHolder = this.wHolder;
        if (wViewHolder == null) {
            return;
        }
        if (view == wViewHolder.state) {
            OnChangedListener onChangedListener2 = this.l;
            if (onChangedListener2 != null) {
                onChangedListener2.OnChanged(view, 0);
            }
        } else if (view == this.wHolder.weightAdd && (onChangedListener = this.l) != null) {
            onChangedListener.OnChanged(view, 1);
        }
    }

    public void setDynamicState(float f, float f2) {
        WViewHolder wViewHolder = this.wHolder;
        if (wViewHolder != null) {
            wViewHolder.weightValue.setText(this.format.format((double) f));
            if (this.mDataEngine.isAccountLogined()) {
                this.wHolder.bmi.setText(f2 + "");
            }
        }
    }

    public void setDynamicState(String str, float f) {
        WViewHolder wViewHolder = this.wHolder;
        if (wViewHolder != null) {
            wViewHolder.weightValue.setText(str);
            if (this.mDataEngine.isAccountLogined()) {
                this.wHolder.bmi.setText(f + "");
            }
        }
    }

    public void onBluetoothState(String str, int i) {
        this.state = str;
        this.imageId = i;
        if (this.wHolder != null) {
            if (str != null) {
                if (this.mDataEngine.isFatScale()) {
                    this.wHolder.state.setText(str);
                } else {
                    this.wHolder.state.setText("");
                }
            }
            if (i != 0) {
                this.wHolder.stateImage.setImageResource(i);
            }
        }
    }

    public void setCompareData(RoleDataInfo roleDataInfo) {
        WViewHolder wViewHolder = this.wHolder;
        if (wViewHolder != null) {
            wViewHolder.goalCompareValue.setText(this.mDataEngine.getGoalCompare(roleDataInfo));
            this.wHolder.lastWeekCompareValue.setText(this.mDataEngine.getLastWeekCompare(roleDataInfo));
            if (!this.mDataEngine.isAccountLogined() || roleDataInfo.getWeight() == 0.0f) {
                this.wHolder.bmi.setText("- - ");
            } else {
                this.wHolder.bmi.setText(roleDataInfo.getBmi() + "");
            }
        }
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class WViewHolder {
        CustomTextView bmi;
        GifImageView gif;
        CustomTextView goalCompareUnit;
        CustomTextView goalCompareValue;
        CustomTextView lastWeekCompareUnit;
        CustomTextView lastWeekCompareValue;
        CustomTextView state;
        ImageView stateImage;
        ImageView weightAdd;
        CustomTextView weightUnit;
        CustomTextView weightValue;

        private WViewHolder() {
        }
    }

    private View onRoleData(final int i, View view, ViewGroup viewGroup) {
        if (view == null || !(view.getTag() instanceof ViewHolder)) {
            this.holder = new ViewHolder();
            view = this.mInflater.inflate(R.layout.item_swipe, viewGroup, false);
            this.holder.headLine = (TextView) view.findViewById(R.id.head_line);
            this.holder.nickname = (CustomTextView) view.findViewById(R.id.item_swipe_head_name);
            this.holder.date = (CustomTextView) view.findViewById(R.id.item_swipe_date);
            this.holder.time = (CustomTextView) view.findViewById(R.id.item_swipe_time);
            this.holder.weightValue = (CustomTextView) view.findViewById(R.id.item_swipe_content_weight_value);
            this.holder.weightUnit = (CustomTextView) view.findViewById(R.id.item_swipe_content_weight_unit);
            this.holder.axugeValue = (CustomTextView) view.findViewById(R.id.item_swipe_content_axuge_value);
            this.holder.axugeUnit = (CustomTextView) view.findViewById(R.id.item_swipe_content_axuge_unit);
            this.holder.headImage = (CircleImageView) view.findViewById(R.id.item_swipe_head_image);
            this.holder.headLayout = (RelativeLayout) view.findViewById(R.id.head);
            this.holder.deleteButton = (ImageView) view.findViewById(R.id.item_swipe_delete);
            this.holder.swipeItemLayout = (BGASwipeItemLayout) view.findViewById(R.id.swipe_view);
            view.setTag(this.holder);
        } else {
            this.holder = (ViewHolder) view.getTag();
        }
        this.holder.deleteButton.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.view.adapter.DynamicWeightAdapter.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                DynamicWeightAdapter.this.closeOpenedSwipeItemLayout();
                DynamicWeightAdapter.this.onDelete(i);
            }
        });
        this.holder.swipeItemLayout.setTag(Integer.valueOf(i));
        this.holder.swipeItemLayout.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.view.adapter.DynamicWeightAdapter.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (DynamicWeightAdapter.this.onswipeItemClicklisenter != null) {
                    DynamicWeightAdapter.this.onswipeItemClicklisenter.onItemClick(Integer.valueOf(view2.getTag().toString()).intValue());
                }
            }
        });
        this.holder.swipeItemLayout.setDelegate(new BGASwipeItemLayout.BGASwipeItemLayoutDelegate() { // from class: com.chipsea.view.adapter.DynamicWeightAdapter.4
            @Override // cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout.BGASwipeItemLayoutDelegate
            public void onBGASwipeItemLayoutOpened(BGASwipeItemLayout bGASwipeItemLayout) {
                DynamicWeightAdapter.this.closeOpenedSwipeItemLayoutWithAnim();
                DynamicWeightAdapter.this.mOpenedSil.add(bGASwipeItemLayout);
            }

            @Override // cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout.BGASwipeItemLayoutDelegate
            public void onBGASwipeItemLayoutClosed(BGASwipeItemLayout bGASwipeItemLayout) {
                DynamicWeightAdapter.this.mOpenedSil.remove(bGASwipeItemLayout);
            }

            @Override // cn.bingoogolapple.swipeitemlayout.BGASwipeItemLayout.BGASwipeItemLayoutDelegate
            public void onBGASwipeItemLayoutStartOpen(BGASwipeItemLayout bGASwipeItemLayout) {
                DynamicWeightAdapter.this.closeOpenedSwipeItemLayoutWithAnim();
            }
        });
        initValue(i);
        return view;
    }

    /* access modifiers changed from: private */
    public void onDelete(int i) {
        RoleDataInfo roleDataInfo = this.mRoleDataInfos.get(i);
        this.deleteDataInfo = roleDataInfo;
        if (roleDataInfo != null) {
            this.deleteDataInfo = RoleDataDBUtil.getInstance(this.context).findRoleDataByRoleIdAndTime(this.deleteDataInfo.getRole_id(), this.deleteDataInfo.getWeight_time());
        }
        if (this.deleteDataInfo != null) {
            if (TimeUtil.getGapDays(TimeUtil.getCurrentTime(TimeUtil.TIME_FORMAT1), this.deleteDataInfo.getWeight_time()) > 7) {
                Toast.makeText(this.context, R.string.reportUnDelete, 0).show();
                return;
            }
            this.dataItems.remove(i);
            this.mRoleDataInfos.remove(i);
            if (this.deleteDataInfo.getId() == 0) {
                RoleDataDBUtil.getInstance(this.context).removeRoleData((long) this.deleteDataInfo.getRole_id(), this.deleteDataInfo.getWeight_time());
            } else {
                this.deleteDataInfo.setIsdelete(1);
                RoleDataDBUtil.getInstance(this.context).modifyRoleDataByTime(this.deleteDataInfo);
            }
            this.mDataEngine.parseDeleteRoleData(this.deleteDataInfo);
            onSwipeDataItems(this.dataItems);
            notifyDataSetChanged();
            OnChangedListener onChangedListener = this.l;
            if (onChangedListener != null) {
                onChangedListener.OnChanged(null, 2);
            }
        }
    }

    public RoleDataInfo getDeleteRoleData() {
        return this.deleteDataInfo;
    }

    private void initValue(int i) {
        String str;
        String str2;
        String str3;
        SwipeDataItem swipeDataItem = this.dataItems.get(i);
        if (i == 0) {
            this.holder.headLine.setVisibility(4);
        } else {
            this.holder.headLine.setVisibility(0);
        }
        if (swipeDataItem.isHasHeadable()) {
            this.holder.headLayout.setVisibility(0);
            if (i != 0) {
                this.holder.headLine.setVisibility(0);
            }
            this.holder.headImage.setImageResource(R.mipmap.default_head_image);
            ImageBusiness.setIcon(this.holder.headImage, swipeDataItem.getImgeUrl(), R.mipmap.default_head_image);
        } else {
            this.holder.headLayout.setVisibility(8);
            this.holder.headLine.setVisibility(8);
        }
        if (this.mDataEngine.isAccountLogined()) {
            CustomTextView customTextView = this.holder.nickname;
            if (swipeDataItem.getNickName() == null) {
                str3 = "";
            } else {
                str3 = swipeDataItem.getNickName();
            }
            customTextView.setText(str3);
        } else {
            this.holder.nickname.setText(this.context.getText(R.string.visitor));
        }
        CustomTextView customTextView2 = this.holder.date;
        if (swipeDataItem.getDate() == null) {
            str = "";
        } else {
            str = swipeDataItem.getDate();
        }
        customTextView2.setText(str);
        CustomTextView customTextView3 = this.holder.time;
        if (swipeDataItem.getTime() == null) {
            str2 = "";
        } else {
            str2 = swipeDataItem.getTime();
        }
        customTextView3.setText(str2);
        String weightExchangeValue = this.mStandardUtil.getWeightExchangeValue(swipeDataItem.getWeight(), swipeDataItem.getScaleWeight(), swipeDataItem.getScaleProperty());
        CustomTextView customTextView4 = this.holder.weightValue;
        if (weightExchangeValue == "0") {
            weightExchangeValue = "";
        }
        customTextView4.setText(weightExchangeValue);
        this.holder.weightUnit.setText(String.format(this.context.getString(R.string.roleDataWeight), this.context.getString(this.mStandardUtil.getWeightExchangeUnit())));
        if (swipeDataItem.getAxunge() == 0.0f || !this.mDataEngine.isAccountLogined()) {
            this.holder.axugeValue.setText("- -");
            this.holder.axugeUnit.setVisibility(8);
            return;
        }
        this.holder.axugeValue.setText(swipeDataItem.getAxunge() + "");
        this.holder.axugeUnit.setVisibility(0);
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        CustomTextView axugeUnit;
        CustomTextView axugeValue;
        CustomTextView date;
        ImageView deleteButton;
        CircleImageView headImage;
        RelativeLayout headLayout;
        TextView headLine;
        CustomTextView nickname;
        BGASwipeItemLayout swipeItemLayout;
        CustomTextView time;
        CustomTextView weightUnit;
        CustomTextView weightValue;

        private ViewHolder() {
        }
    }

    public void closeOpenedSwipeItemLayoutWithAnim() {
        for (BGASwipeItemLayout bGASwipeItemLayout : this.mOpenedSil) {
            bGASwipeItemLayout.closeWithAnim();
        }
        this.mOpenedSil.clear();
    }

    public void closeOpenedSwipeItemLayout() {
        for (BGASwipeItemLayout bGASwipeItemLayout : this.mOpenedSil) {
            bGASwipeItemLayout.close();
        }
        this.mOpenedSil.clear();
    }
}
