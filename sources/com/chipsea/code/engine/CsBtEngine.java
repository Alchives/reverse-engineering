package com.chipsea.code.engine;

import android.bluetooth.BluetoothGattCharacteristic;
import android.content.Context;
import android.os.Handler;
import android.os.Message;
import com.chipsea.btlib.model.device.CsFatConfirm;
import com.chipsea.btlib.model.device.CsFatScale;
import com.chipsea.btlib.protocal.RoleInfo;
import com.chipsea.btlib.protocal.chipseaBroadcastFrame;
import com.chipsea.btlib.protocal.syncChipseaInstruction;
import com.chipsea.btlib.protocal.syncJdInstruction;
import com.chipsea.btlib.util.CsBtUtil_v11;
import com.chipsea.btlib.util.ThreadUtil;
import com.chipsea.code.algorithm.CsAlgoBuilder;
import com.chipsea.code.business.DelayTimer;
import com.chipsea.code.business.ScaleParser;
import com.chipsea.code.db.RoleDBUtil;
import com.chipsea.code.db.RoleDataDBUtil;
import com.chipsea.code.db.WeightTmpDB;
import com.chipsea.code.util.LogUtil;
import com.chipsea.code.util.PrefsUtil;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.json.WeightTmpEntity;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class CsBtEngine implements CsBtUtil_v11.OnBluetoothListener {
    private static final String TAG = "CsBtEngine";
    private static CsBtEngine instance;
    private static CsBtUtil_v11 mCsBtUtil;
    private Context context;
    private int deviceType;
    private boolean jdSyncRoleResponse;
    private OnCsBtBusinessListerner listerner;
    private DataEngine mDataEngine;
    private ArrayList<RoleInfo> mRoleList;
    private String mac;
    private String protocalType;
    private ArrayList<String> times;
    private BluetoothGattCharacteristic write;
    private boolean mUserInfoSyncing = false;
    private boolean mRecWeightData = false;
    private boolean isReconectable = true;
    private List<RoleDataInfo> curRoleMatchHistoryDataList = new ArrayList();
    private String mLastWeight_time = "";
    private boolean hasSyncHistoryEnd = true;
    private DelayTimer delayTimer = new DelayTimer(new Handler() { // from class: com.chipsea.code.engine.CsBtEngine.2
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            CsBtEngine.this.hasSyncHistoryEnd = true;
            if (CsBtEngine.this.listerner != null) {
                CsBtEngine.this.listerner.syncHistoryEnd();
            }
        }
    });
    private Handler mHandler = new Handler();

    /* loaded from: classes.dex */
    public interface OnCsBtBusinessListerner {
        void BluetoothTurnOff();

        void BluetoothTurnOn();

        void bluetoothStateChange(int i);

        void broadcastChipseaData(chipseaBroadcastFrame chipseabroadcastframe);

        void matchUserMsg(CsFatConfirm csFatConfirm);

        void specialFatScaleInfo(CsFatScale csFatScale);

        void syncHistoryEnd();

        void syncHistoryEnd(List<RoleDataInfo> list);
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void broadcastData(String str, String str2) {
    }

    public CsBtEngine(Context context) {
        this.context = context;
        CsBtUtil_v11 csBtUtil_v11 = new CsBtUtil_v11();
        mCsBtUtil = csBtUtil_v11;
        csBtUtil_v11.setBluetoothListener(this);
        this.mDataEngine = DataEngine.getInstance(context);
    }

    public static CsBtEngine getInstance(Context context) {
        if (instance == null) {
            synchronized (CsBtEngine.class) {
                if (instance == null) {
                    instance = new CsBtEngine(context.getApplicationContext());
                }
            }
        }
        return instance;
    }

    public void openBluetooth(boolean z) {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null) {
            csBtUtil_v11.openBluetooth(z);
        }
    }

    public boolean isBluetoothEnable() {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 == null) {
            return false;
        }
        return csBtUtil_v11.isBluetoothEnable();
    }

    public int getCurBluetoothState() {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 == null) {
            return 1;
        }
        return csBtUtil_v11.getCurBluetoothState();
    }

    public void stopSearch() {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null && csBtUtil_v11.isBluetoothEnable()) {
            mCsBtUtil.stopSearching();
        }
    }

    public void startSearch() {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null && csBtUtil_v11.isBluetoothEnable()) {
            mCsBtUtil.startSearching();
        }
    }

    public void sync(Runnable runnable) {
        Handler handler = this.mHandler;
        if (handler != null) {
            synchronized (handler) {
                this.mHandler.postDelayed(runnable, 150);
            }
        }
    }

    public void closeGATT(boolean z) {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null) {
            csBtUtil_v11.forceClose(z);
        }
    }

    public void registerReceiver(Context context) {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null) {
            csBtUtil_v11.registerReceiver(context);
        }
    }

    public void unregisterReceiver(Context context) {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null) {
            csBtUtil_v11.unregisterReceiver(context);
        }
    }

    public void stopAutoConnect() {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null) {
            csBtUtil_v11.stopAutoConnect();
        }
    }

    public void forceCloseBLE() {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null) {
            csBtUtil_v11.disconnectGATT();
        }
    }

    public void connectDevice(String str, String str2, int i) {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null && csBtUtil_v11.isBluetoothEnable() && str != null) {
            this.mac = str;
            this.protocalType = str2;
            LogUtil.i(TAG, "Connect Device protocalType===>" + str2);
            this.mUserInfoSyncing = false;
            if (str2.equals(CsBtUtil_v11.Protocal_Type.JD.toString())) {
                mCsBtUtil.autoConnect(str, CsBtUtil_v11.Protocal_Type.JD, i);
            } else if (str2.equals(CsBtUtil_v11.Protocal_Type.ALIBABA.toString())) {
                mCsBtUtil.autoConnect(str, CsBtUtil_v11.Protocal_Type.ALIBABA, i);
            } else if (str2.equals(CsBtUtil_v11.Protocal_Type.OKOKCloud.toString())) {
                mCsBtUtil.autoConnect(str, CsBtUtil_v11.Protocal_Type.OKOKCloud, i);
            } else if (str2.equals(CsBtUtil_v11.Protocal_Type.LEXIN.toString())) {
                mCsBtUtil.autoConnect(str, CsBtUtil_v11.Protocal_Type.LEXIN, i);
            } else {
                mCsBtUtil.autoConnect(str, CsBtUtil_v11.Protocal_Type.OKOK, i);
            }
        }
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void broadcastChipseaData(chipseaBroadcastFrame chipseabroadcastframe) {
        OnCsBtBusinessListerner onCsBtBusinessListerner = this.listerner;
        if (onCsBtBusinessListerner != null) {
            onCsBtBusinessListerner.broadcastChipseaData(chipseabroadcastframe);
        }
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void specialFatScaleInfo(CsFatScale csFatScale) {
        if (csFatScale.getLockFlag() == 1) {
            if (this.deviceType == 0) {
                int deviceInfo = mCsBtUtil.getDeviceInfo(this.mDataEngine.getScale().getMac());
                this.deviceType = deviceInfo;
                if (deviceInfo == 2) {
                    csFatScale.cleanFatInfo();
                    csFatScale.setLockFlag((byte) 0);
                    writeRoleInfo();
                }
            }
            if (csFatScale.isHistoryData()) {
                parseHistoryData(csFatScale);
            }
        }
        if (this.listerner != null && !csFatScale.isHistoryData()) {
            this.mRecWeightData = true;
            this.listerner.specialFatScaleInfo(csFatScale);
        }
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void matchUserMsg(CsFatConfirm csFatConfirm) {
        OnCsBtBusinessListerner onCsBtBusinessListerner = this.listerner;
        if (onCsBtBusinessListerner != null) {
            onCsBtBusinessListerner.matchUserMsg(csFatConfirm);
        }
    }

    public void setReConnectable(boolean z) {
        this.isReconectable = z;
    }

    public boolean isReconectable() {
        return this.isReconectable;
    }

    public void writeSelecedRole(final int i) {
        this.mRecWeightData = false;
        ThreadUtil.executeThread(new Runnable() { // from class: com.chipsea.code.engine.CsBtEngine.1
            @Override // java.lang.Runnable
            public void run() {
                for (int i2 = 0; i2 < 10; i2++) {
                    if (CsBtEngine.mCsBtUtil != null && !CsBtEngine.this.mUserInfoSyncing) {
                        if (!CsBtEngine.this.mRecWeightData) {
                            CsBtEngine.mCsBtUtil.writeCharacteristic(CsBtEngine.this.write, syncChipseaInstruction.syncSelectedUserId(i), CsBtUtil_v11.Down_Instruction_Type.Sync_UserInfo);
                            try {
                                Thread.sleep(800);
                            } catch (InterruptedException e) {
                                e.printStackTrace();
                            }
                        } else {
                            return;
                        }
                    }
                }
            }
        });
    }

    public int getRoleDataHistoryCount() {
        return this.curRoleMatchHistoryDataList.size();
    }

    public void clearHistory() {
        this.curRoleMatchHistoryDataList.clear();
    }

    private void parseHistoryData(CsFatScale csFatScale) {
        if (csFatScale.getWeighingDate().getTime() >= 1262275200) {
            if (this.hasSyncHistoryEnd) {
                this.hasSyncHistoryEnd = false;
                clearHistory();
            }
            RoleDataInfo csDeviceDataToRoleDataInfo = StandardUtil.getInstance(this.context).csDeviceDataToRoleDataInfo(csFatScale, 1);
            csDeviceDataToRoleDataInfo.setWeight_time(TimeUtil.dateTimeChange(csFatScale.getWeighingDate()));
            if (csFatScale.getRoleId() > 0) {
                com.chipsea.mode.RoleInfo findRole = this.mDataEngine.findRole(csFatScale.getRoleId());
                if (findRole != null) {
                    float bmi = StandardUtil.getInstance(this.context).getBMI(findRole.getHeight(), (double) csDeviceDataToRoleDataInfo.getWeight());
                    csDeviceDataToRoleDataInfo.setMetabolism(CsAlgoBuilder.getBMR(findRole.getSex(), csDeviceDataToRoleDataInfo.getWeight(), findRole.getHeight(), TimeUtil.getAgeThroughBirthday(findRole.getBirthday())));
                    if (bmi > 40.0f) {
                        bmi = 40.0f;
                    }
                    csDeviceDataToRoleDataInfo.setBmi(bmi);
                    csDeviceDataToRoleDataInfo.setAccount_id(findRole.getAccount_id());
                    LogUtil.i(TAG, "ID:" + findRole.getId() + ";角色昵称：" + findRole.getNickname());
                    this.curRoleMatchHistoryDataList.add(csDeviceDataToRoleDataInfo);
                }
                this.mDataEngine.storeRoleData(csDeviceDataToRoleDataInfo);
                ArrayList<String> arrayList = this.times;
                if (arrayList == null) {
                    this.times = new ArrayList<>();
                } else {
                    arrayList.clear();
                }
                this.times.add(csDeviceDataToRoleDataInfo.getWeight_time());
                this.mDataEngine.parseLocalRoleData(csFatScale.getRoleId(), this.times);
            } else {
                parseHistoryDataWithImpedance(csDeviceDataToRoleDataInfo);
            }
            this.delayTimer.check(2000);
        }
    }

    private void parseHistoryDataWithImpedance(RoleDataInfo roleDataInfo) {
        if (!roleDataInfo.getWeight_time().equals(this.mLastWeight_time)) {
            this.mLastWeight_time = roleDataInfo.getWeight_time();
            ArrayList<com.chipsea.mode.RoleInfo> findRoleAllByAccountId = RoleDBUtil.getInstance(this.context).findRoleAllByAccountId(this.mDataEngine.getMainRole().getAccount_id());
            ArrayList arrayList = new ArrayList();
            Iterator<com.chipsea.mode.RoleInfo> it = findRoleAllByAccountId.iterator();
            while (true) {
                boolean z = false;
                if (!it.hasNext()) {
                    break;
                }
                com.chipsea.mode.RoleInfo next = it.next();
                RoleDataInfo findLastRoleDataByRoleId = RoleDataDBUtil.getInstance(this.context).findLastRoleDataByRoleId(next.getId());
                if (findLastRoleDataByRoleId != null) {
                    if (Math.abs(roleDataInfo.getWeight() - findLastRoleDataByRoleId.getWeight()) <= 3.0f) {
                        z = true;
                    }
                    if (z) {
                        arrayList.add(next);
                    }
                }
            }
            if (arrayList.size() == 1) {
                StandardUtil.getInstance(this.context).fillFatWithImpedance(roleDataInfo, (com.chipsea.mode.RoleInfo) arrayList.get(0));
                this.curRoleMatchHistoryDataList.add(roleDataInfo);
                this.mDataEngine.storeRoleData(roleDataInfo);
                ArrayList<String> arrayList2 = this.times;
                if (arrayList2 == null) {
                    this.times = new ArrayList<>();
                } else {
                    arrayList2.clear();
                }
                this.times.add(roleDataInfo.getWeight_time());
                this.mDataEngine.parseLocalRoleData(roleDataInfo.getRole_id(), this.times);
                return;
            }
            WeightTmpEntity weightTmpEntity = new WeightTmpEntity();
            weightTmpEntity.setImpedance(roleDataInfo.getR1());
            weightTmpEntity.setAccount_id((long) PrefsUtil.getInstance(this.context).getAccountInfo().getId());
            weightTmpEntity.setWeight(roleDataInfo.getWeight());
            weightTmpEntity.setWeight_time(roleDataInfo.getWeight_time());
            weightTmpEntity.setScaleweight(roleDataInfo.getScaleWeight());
            weightTmpEntity.setScaleproperty(roleDataInfo.getScaleProperty());
            WeightTmpDB.getInstance(this.context).create(weightTmpEntity);
        }
    }

    public void syncWriteHistory() {
        if (ScaleParser.getInstance(this.context).getScale().getVersion() == 17) {
            ThreadUtil.executeThread(new Runnable() { // from class: com.chipsea.code.engine.CsBtEngine.3
                @Override // java.lang.Runnable
                public void run() {
                    for (int i = 0; i < 1; i++) {
                        try {
                            Thread.sleep(150);
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                        if (!(CsBtEngine.this.write == null || CsBtEngine.mCsBtUtil == null)) {
                            CsBtEngine.mCsBtUtil.writeCharacteristic(CsBtEngine.this.write, syncChipseaInstruction.sycnRetrieveHistoryData_v11(), CsBtUtil_v11.Down_Instruction_Type.Sync_UserInfo);
                        }
                    }
                }
            });
        }
    }

    public void syncSelectedUserId(int i) {
        final byte[] syncSelectedUserId = syncChipseaInstruction.syncSelectedUserId(i);
        this.mRecWeightData = false;
        ThreadUtil.executeThread(new Runnable() { // from class: com.chipsea.code.engine.CsBtEngine.4
            @Override // java.lang.Runnable
            public void run() {
                for (int i2 = 0; i2 < 10; i2++) {
                    if (CsBtEngine.mCsBtUtil == null || CsBtEngine.this.mUserInfoSyncing) {
                        try {
                            Thread.sleep(500);
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                    } else if (!CsBtEngine.this.mRecWeightData) {
                        CsBtEngine.mCsBtUtil.writeCharacteristic(CsBtEngine.this.write, syncSelectedUserId, CsBtUtil_v11.Down_Instruction_Type.Sync_UserInfo);
                        try {
                            Thread.sleep(800);
                        } catch (InterruptedException e2) {
                            e2.printStackTrace();
                        }
                    } else {
                        return;
                    }
                }
            }
        });
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void bluetoothWriteChannelDone(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        if (mCsBtUtil != null) {
            getRoleInfo();
            this.write = bluetoothGattCharacteristic;
            this.deviceType = mCsBtUtil.getDeviceInfo(this.mDataEngine.getScale().getMac());
            int version = this.mDataEngine.getScale().getVersion();
            LogUtil.i(TAG, "本地协议版本===================V" + Integer.toHexString(version));
            if (this.protocalType.equals(CsBtUtil_v11.Protocal_Type.JD.toString())) {
                witeJDRoleInfo();
            } else if (this.protocalType.equals(CsBtUtil_v11.Protocal_Type.ALIBABA.toString()) || this.protocalType.equals(CsBtUtil_v11.Protocal_Type.OKOKCloud.toString())) {
                mCsBtUtil.syncTime2Scale();
                try {
                    Thread.sleep(500);
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
                mCsBtUtil.enableHistroryService();
            } else if (this.protocalType.equals(CsBtUtil_v11.Protocal_Type.LEXIN.toString())) {
                mCsBtUtil.startLeXinMeasure();
            } else if (version == 17) {
                writeRoleInfoWithV11();
            } else {
                writeRoleInfo();
            }
        }
    }

    public void reSendAllRoleInfoV11() {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 != null && csBtUtil_v11.isConnected() && this.mDataEngine.getScale().getProcotalType().equals(CsBtUtil_v11.Protocal_Type.OKOK.toString()) && this.mDataEngine.getScale().getVersion() == 17) {
            getRoleInfo();
            writeRoleInfoWithV11();
        }
    }

    public void writeSelecedRole12() {
        if (this.protocalType != null && getCurBluetoothState() == 5 && isOKOKV12()) {
            writeRoleInfo();
        }
    }

    public boolean isOKOKV12() {
        int version = this.mDataEngine.getScale().getVersion();
        if (this.mDataEngine.getScale().getType_id() == 2) {
            return true;
        }
        if ((!this.protocalType.equals(CsBtUtil_v11.Protocal_Type.OKOK.toString()) || version != 16) && !this.protocalType.equals(CsBtUtil_v11.Protocal_Type.ALIBABA.toString()) && !this.protocalType.equals(CsBtUtil_v11.Protocal_Type.OKOKCloud.toString())) {
            return false;
        }
        return true;
    }

    private void witeJDRoleInfo() {
        LogUtil.i(TAG, "JD==============================v10");
        com.chipsea.mode.RoleInfo curRole = this.mDataEngine.getCurRole();
        boolean equals = curRole.getSex().equals("男");
        this.jdSyncRoleResponse = false;
        final long currentTimeMillis = System.currentTimeMillis();
        final byte height = (byte) (curRole.getHeight() & 255);
        final byte ageThroughBirthday = (byte) (TimeUtil.getAgeThroughBirthday(curRole.getBirthday()) & 255);
        final byte b = equals ? (byte) 1 : 0;
        ThreadUtil.executeThread(new Runnable() { // from class: com.chipsea.code.engine.CsBtEngine.5
            @Override // java.lang.Runnable
            public void run() {
                while (!CsBtEngine.this.jdSyncRoleResponse && System.currentTimeMillis() - currentTimeMillis < 30000) {
                    LogUtil.e("jdSyncRoleResponse", CsBtEngine.this.jdSyncRoleResponse + "");
                    try {
                        Thread.sleep(150);
                        if (!(CsBtEngine.this.write == null || CsBtEngine.mCsBtUtil == null)) {
                            CsBtEngine.mCsBtUtil.writeCharacteristic(CsBtEngine.this.write, syncJdInstruction.syncUserInformation(b, ageThroughBirthday, (short) height), CsBtUtil_v11.Down_Instruction_Type.Sync_UserInfo);
                        }
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                }
            }
        });
    }

    private void writeRoleInfoWithV11() {
        LogUtil.i(TAG, "OKOK=============================v11");
        ArrayList<RoleInfo> arrayList = this.mRoleList;
        if (arrayList != null) {
            final ArrayList<byte[]> sycnAllRoleInfo_v11 = syncChipseaInstruction.sycnAllRoleInfo_v11(arrayList);
            for (int i = 0; i < this.mRoleList.size(); i++) {
                LogUtil.i(TAG, " ==" + this.mRoleList.get(i).toString());
            }
            ThreadUtil.executeThread(new Runnable() { // from class: com.chipsea.code.engine.CsBtEngine.6
                @Override // java.lang.Runnable
                public void run() {
                    CsBtEngine.this.mUserInfoSyncing = true;
                    for (int i2 = 0; i2 < 2; i2++) {
                        for (int i3 = 0; i3 < sycnAllRoleInfo_v11.size(); i3++) {
                            try {
                                Thread.sleep(200);
                            } catch (InterruptedException e) {
                                e.printStackTrace();
                            }
                            byte[] bArr = (byte[]) sycnAllRoleInfo_v11.get(i3);
                            if (!(CsBtEngine.this.write == null || CsBtEngine.mCsBtUtil == null)) {
                                CsBtEngine.mCsBtUtil.writeCharacteristic(CsBtEngine.this.write, bArr, CsBtUtil_v11.Down_Instruction_Type.Sync_UserInfo);
                            }
                        }
                    }
                    CsBtEngine.this.mUserInfoSyncing = false;
                }
            });
        }
    }

    private void writeRoleInfo() {
        LogUtil.i(TAG, "OKOK==============================v10");
        final com.chipsea.mode.RoleInfo curRole = this.mDataEngine.getCurRole();
        final byte b = 0;
        if (this.deviceType != 2 ? !curRole.getSex().equals("女") : !curRole.getSex().equals("男")) {
            b = 1;
        }
        final byte height = (byte) (curRole.getHeight() & 255);
        ThreadUtil.executeThread(new Runnable() { // from class: com.chipsea.code.engine.CsBtEngine.7
            @Override // java.lang.Runnable
            public void run() {
                int i = 0;
                while (i < 4) {
                    try {
                        Thread.sleep(150);
                        if (!(CsBtEngine.this.write == null || CsBtEngine.mCsBtUtil == null)) {
                            CsBtEngine.mCsBtUtil.writeCharacteristic(CsBtEngine.this.write, syncChipseaInstruction.syncRoleInfo_v10(curRole.getId(), b, height, CsBtEngine.this.mDataEngine.getCurRole().getBirthday()), CsBtUtil_v11.Down_Instruction_Type.Sync_UserInfo);
                        }
                        i++;
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                }
            }
        });
    }

    private void getRoleInfo() {
        ArrayList<com.chipsea.mode.RoleInfo> findRoleAllByAccountId = RoleDBUtil.getInstance(this.context).findRoleAllByAccountId(this.mDataEngine.getAccount().getId());
        RoleDataDBUtil instance2 = RoleDataDBUtil.getInstance(this.context);
        this.mRoleList = new ArrayList<>();
        for (int i = 0; i < findRoleAllByAccountId.size(); i++) {
            RoleInfo roleInfo = new RoleInfo();
            roleInfo.age = (byte) (TimeUtil.getAgeThroughBirthday(findRoleAllByAccountId.get(i).getBirthday()) & 255);
            roleInfo.height = (byte) (findRoleAllByAccountId.get(i).getHeight() & 255);
            roleInfo.roleId = findRoleAllByAccountId.get(i).getId();
            if (findRoleAllByAccountId.get(i).getSex().equals("男")) {
                roleInfo.sex = 1;
            } else {
                roleInfo.sex = 0;
            }
            RoleDataInfo findLastRoleDataByRoleId = instance2.findLastRoleDataByRoleId(findRoleAllByAccountId.get(i).getId());
            if (findLastRoleDataByRoleId != null) {
                roleInfo.weight = (short) ((int) (findLastRoleDataByRoleId.getWeight() * 10.0f));
            } else {
                roleInfo.weight = 0;
            }
            this.mRoleList.add(roleInfo);
        }
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void BluetoothTurnOff() {
        OnCsBtBusinessListerner onCsBtBusinessListerner = this.listerner;
        if (onCsBtBusinessListerner != null) {
            onCsBtBusinessListerner.bluetoothStateChange(0);
        }
        if (this.mDataEngine.isFatScale()) {
            stopAutoConnect();
            forceCloseBLE();
        }
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void LocationModeChanged() {
        OnCsBtBusinessListerner onCsBtBusinessListerner = this.listerner;
        if (onCsBtBusinessListerner != null) {
            onCsBtBusinessListerner.bluetoothStateChange(10);
        }
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void BluetoothTurnOn() {
        OnCsBtBusinessListerner onCsBtBusinessListerner = this.listerner;
        if (onCsBtBusinessListerner != null) {
            onCsBtBusinessListerner.bluetoothStateChange(1);
        }
        LogUtil.i(TAG, "Device Info: " + this.mDataEngine.getScale().toString());
        if (this.mDataEngine.isFatScale()) {
            connectDevice(this.mDataEngine.getScale().getMac(), this.mDataEngine.getScale().getProcotalType(), this.mDataEngine.getScale().getProduct_id());
            return;
        }
        stopSearch();
        startSearch();
    }

    public void reConnect() {
        if (this.mac != null) {
            connectDevice(this.mDataEngine.getScale().getMac(), this.mDataEngine.getScale().getProcotalType(), this.mDataEngine.getScale().getProduct_id());
            WriteLog("蓝牙GATT连接断开,自动尝试重新连接");
        }
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void bluetoothStateChange(int i) {
        if (i == 5) {
            WriteLog("蓝牙GATT连接成功");
        }
        OnCsBtBusinessListerner onCsBtBusinessListerner = this.listerner;
        if (onCsBtBusinessListerner != null) {
            onCsBtBusinessListerner.bluetoothStateChange(i);
        }
    }

    public boolean isConnected() {
        CsBtUtil_v11 csBtUtil_v11 = mCsBtUtil;
        if (csBtUtil_v11 == null) {
            return false;
        }
        return csBtUtil_v11.isConnected();
    }

    private void WriteLog(String str) {
        LogUtil.i(TAG, str);
    }

    public void setOnCsBtBusinessListerner(OnCsBtBusinessListerner onCsBtBusinessListerner) {
        this.listerner = onCsBtBusinessListerner;
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void BluetoothTurningOff() {
        stopSearch();
    }

    @Override // com.chipsea.btlib.util.CsBtUtil_v11.OnBluetoothListener
    public void jdSyncRoleResponse() {
        this.jdSyncRoleResponse = true;
    }
}
