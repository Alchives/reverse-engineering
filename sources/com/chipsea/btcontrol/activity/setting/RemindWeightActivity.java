package com.chipsea.btcontrol.activity.setting;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.btcontrol.helper.AlarmBusiness;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.btcontrol.service.MusicService;
import com.chipsea.code.db.RemindWeightDBUtil;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.util.PrefsUtil;
import com.chipsea.mode.RemindeWeightTimeInfo;
import com.chipsea.view.button.SwitchButton;
import com.chipsea.view.dialog.TimeSelectDialog;
import com.fasterxml.jackson.core.util.MinimalPrettyPrinter;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class RemindWeightActivity extends CommonActivity implements SwitchButton.OnChangedListener {
    private ArrayList<RemindeWeightTimeInfo> endTimeInfos;
    private HttpsBusiness mHttpsBusiness;
    private PrefsUtil mPrefsUtil;
    private TimeSelectDialog mTimeSelectDialog;
    private Viewholder mViewholder;
    private RemindeWeightTimeInfo one;
    private RemindWeightDBUtil remindWeightDBUtil;
    private ArrayList<RemindeWeightTimeInfo> startTimeInfos;
    private RemindeWeightTimeInfo three;
    private int timeId = 0;
    private RemindeWeightTimeInfo two;

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentSubView(R.layout.activity_remind_weight, R.string.settingWeightTip);
        initView();
    }

    private void initView() {
        this.remindWeightDBUtil = RemindWeightDBUtil.getInstance(this);
        this.mPrefsUtil = PrefsUtil.getInstance(this);
        Viewholder viewholder = new Viewholder();
        this.mViewholder = viewholder;
        viewholder.item1 = (RelativeLayout) findViewById(R.id.remind_weight_item_1);
        this.mViewholder.item2 = (RelativeLayout) findViewById(R.id.remind_weight_item_2);
        this.mViewholder.item3 = (RelativeLayout) findViewById(R.id.remind_weight_item_3);
        this.mViewholder.time1 = (TextView) findViewById(R.id.remind_weight_time_1);
        this.mViewholder.time2 = (TextView) findViewById(R.id.remind_weight_time_2);
        this.mViewholder.time3 = (TextView) findViewById(R.id.remind_weight_time_3);
        this.mViewholder.state1 = (TextView) findViewById(R.id.remind_weight_state_1);
        this.mViewholder.state2 = (TextView) findViewById(R.id.remind_weight_state_2);
        this.mViewholder.state3 = (TextView) findViewById(R.id.remind_weight_state_3);
        this.mViewholder.switch1 = (SwitchButton) findViewById(R.id.remind_weight_switch_1);
        this.mViewholder.switch2 = (SwitchButton) findViewById(R.id.remind_weight_switch_2);
        this.mViewholder.switch3 = (SwitchButton) findViewById(R.id.remind_weight_switch_3);
        this.mViewholder.item1.setOnClickListener(this);
        this.mViewholder.item2.setOnClickListener(this);
        this.mViewholder.item3.setOnClickListener(this);
        this.mViewholder.switch1.setOnChangedListener(this);
        this.mViewholder.switch2.setOnChangedListener(this);
        this.mViewholder.switch3.setOnChangedListener(this);
        HttpsBusiness httpsBusiness = new HttpsBusiness(this);
        this.mHttpsBusiness = httpsBusiness;
        httpsBusiness.setApiImplListener(new ApiImplListener() { // from class: com.chipsea.btcontrol.activity.setting.RemindWeightActivity.1
            @Override // com.chipsea.code.listener.ApiImplListener
            public void onFailure(String str, int i) {
            }

            @Override // com.chipsea.code.listener.ApiImplListener
            public void onSuccess(Object obj, Type type) {
            }
        });
    }

    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        initAlarmState();
    }

    private void initAlarmState() {
        ArrayList<RemindeWeightTimeInfo> findWeightRemindAllByAccountId = this.remindWeightDBUtil.findWeightRemindAllByAccountId(this.mPrefsUtil.getAccountInfo().getId());
        this.startTimeInfos = findWeightRemindAllByAccountId;
        if (findWeightRemindAllByAccountId.size() != 0) {
            this.one = this.startTimeInfos.get(0);
            this.two = this.startTimeInfos.get(1);
            this.three = this.startTimeInfos.get(2);
            initAlarm(this.one, this.mViewholder.time1, this.mViewholder.state1, this.mViewholder.switch1);
            initAlarm(this.two, this.mViewholder.time2, this.mViewholder.state2, this.mViewholder.switch2);
            initAlarm(this.three, this.mViewholder.time3, this.mViewholder.state3, this.mViewholder.switch3);
        }
    }

    private void initAlarm(RemindeWeightTimeInfo remindeWeightTimeInfo, TextView textView, TextView textView2, SwitchButton switchButton) {
        StringBuilder sb = new StringBuilder();
        textView.setText(remindeWeightTimeInfo.getRemind_time());
        if (remindeWeightTimeInfo.getIs_open() == 0) {
            if (switchButton != null) {
                switchButton.setChecked(false);
            }
        } else if (switchButton != null) {
            switchButton.setChecked(true);
        }
        if (remindeWeightTimeInfo.getOnce_open() == 1) {
            sb.append(MinimalPrettyPrinter.DEFAULT_ROOT_VALUE_SEPARATOR);
        } else if (remindeWeightTimeInfo.getSat_open() == 1) {
            sb.append(MinimalPrettyPrinter.DEFAULT_ROOT_VALUE_SEPARATOR);
            sb.append(getString(R.string.everyDay));
        } else if (remindeWeightTimeInfo.getMon_open() == 1 && remindeWeightTimeInfo.getSat_open() == 0) {
            sb.append(MinimalPrettyPrinter.DEFAULT_ROOT_VALUE_SEPARATOR);
            sb.append(getString(R.string.monToFri));
        }
        textView2.setText(sb.toString());
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class Viewholder {
        RelativeLayout item1;
        RelativeLayout item2;
        RelativeLayout item3;
        TextView state1;
        TextView state2;
        TextView state3;
        SwitchButton switch1;
        SwitchButton switch2;
        SwitchButton switch3;
        TextView time1;
        TextView time2;
        TextView time3;

        private Viewholder() {
        }
    }

    @Override // com.chipsea.view.button.SwitchButton.OnChangedListener
    public void OnChanged(SwitchButton switchButton, boolean z) {
        RemindeWeightTimeInfo remindeWeightTimeInfo;
        RemindeWeightTimeInfo remindeWeightTimeInfo2 = null;
        if (switchButton == this.mViewholder.switch1) {
            remindeWeightTimeInfo = this.one;
            if (z) {
                remindeWeightTimeInfo.setIs_open(1);
                AlarmBusiness.cancleAlarmBroadcast(this, this.one.getId());
                AlarmBusiness.sendAlarmBroadcast(this, this.one.getId(), remindeWeightTimeInfo.getOnce_open(), remindeWeightTimeInfo.getRemind_time());
            } else {
                remindeWeightTimeInfo.setIs_open(0);
                AlarmBusiness.cancleAlarmBroadcast(this, this.one.getId());
            }
            initAlarm(remindeWeightTimeInfo, this.mViewholder.time1, this.mViewholder.state1, null);
        } else if (switchButton == this.mViewholder.switch2) {
            remindeWeightTimeInfo = this.two;
            if (z) {
                remindeWeightTimeInfo.setIs_open(1);
                AlarmBusiness.cancleAlarmBroadcast(this, this.two.getId());
                AlarmBusiness.sendAlarmBroadcast(this, this.two.getId(), remindeWeightTimeInfo.getOnce_open(), remindeWeightTimeInfo.getRemind_time());
            } else {
                remindeWeightTimeInfo.setIs_open(0);
                AlarmBusiness.cancleAlarmBroadcast(this, this.two.getId());
            }
            initAlarm(remindeWeightTimeInfo, this.mViewholder.time2, this.mViewholder.state2, null);
        } else {
            if (switchButton == this.mViewholder.switch3) {
                remindeWeightTimeInfo = this.three;
                if (z) {
                    remindeWeightTimeInfo.setIs_open(1);
                    AlarmBusiness.cancleAlarmBroadcast(this, this.three.getId());
                    AlarmBusiness.sendAlarmBroadcast(this, this.three.getId(), remindeWeightTimeInfo.getOnce_open(), remindeWeightTimeInfo.getRemind_time());
                } else {
                    remindeWeightTimeInfo.setIs_open(0);
                    AlarmBusiness.cancleAlarmBroadcast(this, this.three.getId());
                }
                initAlarm(remindeWeightTimeInfo, this.mViewholder.time3, this.mViewholder.state3, null);
            }
            this.remindWeightDBUtil.modifyWeightRemind(remindeWeightTimeInfo2);
            ArrayList<RemindeWeightTimeInfo> findWeightRemindAllByAccountId = this.remindWeightDBUtil.findWeightRemindAllByAccountId(this.mPrefsUtil.getAccountInfo().getId());
            this.endTimeInfos = findWeightRemindAllByAccountId;
            this.mHttpsBusiness.updateRemind(findWeightRemindAllByAccountId);
        }
        remindeWeightTimeInfo2 = remindeWeightTimeInfo;
        this.remindWeightDBUtil.modifyWeightRemind(remindeWeightTimeInfo2);
        ArrayList<RemindeWeightTimeInfo> findWeightRemindAllByAccountId = this.remindWeightDBUtil.findWeightRemindAllByAccountId(this.mPrefsUtil.getAccountInfo().getId());
        this.endTimeInfos = findWeightRemindAllByAccountId;
        this.mHttpsBusiness.updateRemind(findWeightRemindAllByAccountId);
    }

    @Override // com.chipsea.btcontrol.activity.CommonActivity
    public void onOtherClick(View view) {
        String str;
        String string = getString(R.string.justOne);
        if (view == this.mViewholder.item1) {
            this.timeId = 0;
            str = this.mViewholder.time1.getText().toString();
            string = this.mViewholder.state1.getText().toString();
        } else if (view == this.mViewholder.item2) {
            this.timeId = 1;
            str = this.mViewholder.time2.getText().toString();
            string = this.mViewholder.state2.getText().toString();
        } else if (view == this.mViewholder.item3) {
            this.timeId = 2;
            str = this.mViewholder.time3.getText().toString();
            string = this.mViewholder.state3.getText().toString();
        } else {
            str = "00:00";
        }
        if (string.length() == 0) {
            string = getString(R.string.justOne);
        }
        showTimeSelectDialog(str, string);
    }

    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onPause() {
        super.onPause();
        closeTimeSelectDialog();
    }

    private void closeTimeSelectDialog() {
        TimeSelectDialog timeSelectDialog = this.mTimeSelectDialog;
        if (timeSelectDialog != null) {
            timeSelectDialog.dismiss();
            this.mTimeSelectDialog = null;
        }
    }

    private void showTimeSelectDialog(String str, String str2) {
        closeTimeSelectDialog();
        TimeSelectDialog timeSelectDialog = new TimeSelectDialog(this, this.mViewholder.item1, str, str2);
        this.mTimeSelectDialog = timeSelectDialog;
        timeSelectDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.setting.RemindWeightActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                RemindWeightActivity remindWeightActivity = RemindWeightActivity.this;
                remindWeightActivity.onTimeSelect(remindWeightActivity.mTimeSelectDialog.getValue());
            }
        });
        this.mTimeSelectDialog.showAtLocation(this.mViewholder.item1, 80, 0, 0);
    }

    public void onTimeSelect(Object obj) {
        if (obj != null) {
            String[] split = obj.toString().split("-");
            RemindeWeightTimeInfo remindeWeightTimeInfo = new RemindeWeightTimeInfo();
            remindeWeightTimeInfo.setAccount_id(this.mPrefsUtil.getAccountInfo().getId());
            remindeWeightTimeInfo.setRemind_time(split[0]);
            remindeWeightTimeInfo.setIs_open(1);
            if (split[1].equals(getString(R.string.justOne))) {
                remindeWeightTimeInfo.setOnce_open(1);
            } else if (split[1].equals(getString(R.string.everyDay))) {
                remindeWeightTimeInfo.setMon_open(1);
                remindeWeightTimeInfo.setTue_open(1);
                remindeWeightTimeInfo.setWed_open(1);
                remindeWeightTimeInfo.setThu_open(1);
                remindeWeightTimeInfo.setFri_open(1);
                remindeWeightTimeInfo.setSat_open(1);
                remindeWeightTimeInfo.setSun_open(1);
            } else if (split[1].equals(getString(R.string.monToFri))) {
                remindeWeightTimeInfo.setMon_open(1);
                remindeWeightTimeInfo.setTue_open(1);
                remindeWeightTimeInfo.setWed_open(1);
                remindeWeightTimeInfo.setThu_open(1);
                remindeWeightTimeInfo.setFri_open(1);
            }
            int i = this.timeId;
            if (i == 0) {
                remindeWeightTimeInfo.setId(this.one.getId());
                this.one = remindeWeightTimeInfo;
                initAlarm(remindeWeightTimeInfo, this.mViewholder.time1, this.mViewholder.state1, this.mViewholder.switch1);
            } else if (i == 1) {
                remindeWeightTimeInfo.setId(this.two.getId());
                this.two = remindeWeightTimeInfo;
                initAlarm(remindeWeightTimeInfo, this.mViewholder.time2, this.mViewholder.state2, this.mViewholder.switch2);
            } else if (i == 2) {
                remindeWeightTimeInfo.setId(this.three.getId());
                this.three = remindeWeightTimeInfo;
                initAlarm(remindeWeightTimeInfo, this.mViewholder.time3, this.mViewholder.state3, this.mViewholder.switch3);
            }
            this.remindWeightDBUtil.modifyWeightRemind(remindeWeightTimeInfo);
        }
    }

    /* loaded from: classes.dex */
    public static class AlarmReceiver extends BroadcastReceiver {
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            PendingIntent pendingIntent;
            NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
            Intent intent2 = new Intent(context, RemindWeightDialog.class);
            intent2.putExtra(RemindWeightDBUtil.ALARM_INTENT, RemindWeightDBUtil.ALARM_INTENT);
            intent2.setFlags(337641472);
            if (Build.VERSION.SDK_INT >= 31) {
                pendingIntent = PendingIntent.getActivity(context, 0, intent2, 67108864);
            } else {
                pendingIntent = PendingIntent.getActivity(context, 0, intent2, 268435456);
            }
            Notification.Builder builder = new Notification.Builder(context);
            builder.setContentTitle(context.getString(R.string.alarmTip1));
            builder.setSmallIcon(R.mipmap.icon);
            builder.setContentText(context.getString(R.string.settingWeightTip));
            builder.setContentIntent(pendingIntent);
            Notification build = builder.build();
            build.flags = 16;
            build.flags |= 32;
            notificationManager.notify(R.string.appName, build);
            RemindeWeightTimeInfo findWeightRemindById = RemindWeightDBUtil.getInstance(context).findWeightRemindById(Integer.parseInt(intent.getType()));
            Intent intent3 = new Intent();
            intent3.setClassName(context.getPackageName(), MusicService.class.getName());
            if (findWeightRemindById.getMon_open() == 1) {
                startAlarm(context, intent3);
            } else if (findWeightRemindById.getTue_open() == 1) {
                startAlarm(context, intent3);
            } else if (findWeightRemindById.getWed_open() == 1) {
                startAlarm(context, intent3);
            } else if (findWeightRemindById.getThu_open() == 1) {
                startAlarm(context, intent3);
            } else if (findWeightRemindById.getFri_open() == 1) {
                startAlarm(context, intent3);
                if (findWeightRemindById.getSat_open() == 0) {
                    findWeightRemindById.setIs_open(0);
                    RemindWeightDBUtil.getInstance(context).modifyWeightRemind(findWeightRemindById);
                }
            } else if (findWeightRemindById.getSat_open() == 1) {
                startAlarm(context, intent3);
            } else if (findWeightRemindById.getSun_open() == 1) {
                startAlarm(context, intent3);
            } else if (findWeightRemindById.getOnce_open() == 1) {
                startAlarm(context, intent3);
                findWeightRemindById.setIs_open(0);
                RemindWeightDBUtil.getInstance(context).modifyWeightRemind(findWeightRemindById);
            }
        }

        private void startAlarm(Context context, Intent intent) {
            context.startService(intent);
        }
    }
}
