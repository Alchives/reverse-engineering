package com.chipsea.btlib.scanner;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.os.Handler;
import com.chipsea.btlib.model.exception.FrameFormatIllegalException;
import com.chipsea.btlib.protocal.chipseaBroadcastFrame;
import com.chipsea.btlib.util.BytesUtil;
import com.chipsea.btlib.util.ConfigurableDeviceUtil;
import com.chipsea.btlib.util.CsBtUtil_v11;
import com.chipsea.btlib.util.LogUtil;

/* loaded from: classes.dex */
public abstract class BluetoothLeScannerCompat {
    protected static final String TAG = "CsBtUtil_v11";
    private boolean mScanning = false;
    private int mRefreshInterval = 1000;
    private CsBtUtil_v11.OnBluetoothListener bluetoothListener = null;
    private CsBtUtil_v11.SeachDeviceCallback searchCallBack = null;
    private String mBoundMac = "";
    private Runnable mScanRunnable = new Runnable() { // from class: com.chipsea.btlib.scanner.BluetoothLeScannerCompat.1
        @Override // java.lang.Runnable
        public void run() {
            try {
                if (BluetoothLeScannerCompat.this.isBluetoothEnable()) {
                    LogUtil.i(BluetoothLeScannerCompat.TAG, "stopLeScanInternal");
                    BluetoothLeScannerCompat.this.stopLeScanInternal();
                    if (BluetoothLeScannerCompat.this.isBluetoothEnable()) {
                        LogUtil.i(BluetoothLeScannerCompat.TAG, "startLeScanInternal");
                        BluetoothLeScannerCompat.this.startLeScanInternal();
                        BluetoothLeScannerCompat.this.mHandler.postDelayed(this, (long) BluetoothLeScannerCompat.this.mRefreshInterval);
                    }
                }
            } catch (Exception e) {
                LogUtil.e(BluetoothLeScannerCompat.TAG, e.getMessage());
            }
        }
    };
    private final Handler mHandler = new Handler();

    protected abstract boolean startLeScanInternal();

    protected abstract void stopLeScanInternal();

    public void setBluetoothListener(CsBtUtil_v11.OnBluetoothListener onBluetoothListener) {
        this.bluetoothListener = onBluetoothListener;
    }

    public void starSeachBindDevice(String str, CsBtUtil_v11.SeachDeviceCallback seachDeviceCallback) {
        if (this.mScanning) {
            LogUtil.w(TAG, "Scan thread is running..");
            return;
        }
        this.mScanning = true;
        this.searchCallBack = seachDeviceCallback;
        this.mBoundMac = str;
        if (ConfigurableDeviceUtil.IsContinuousScann(this instanceof LollipopBluetoothLeScannerImpl)) {
            this.mHandler.post(this.mScanRunnable);
        } else {
            startLeScanInternal();
        }
    }

    public void stopSeachBindDevice() {
        this.mScanning = false;
        this.searchCallBack = null;
        this.mBoundMac = "";
        this.mHandler.removeCallbacks(this.mScanRunnable);
        stopLeScanInternal();
    }

    public void startSearching() {
        if (this.mScanning) {
            LogUtil.w(TAG, "Scan thread is running..");
            return;
        }
        this.mScanning = true;
        this.searchCallBack = null;
        if (ConfigurableDeviceUtil.IsContinuousScann(this instanceof LollipopBluetoothLeScannerImpl)) {
            this.mHandler.post(this.mScanRunnable);
        } else {
            startLeScanInternal();
        }
    }

    public void stopSearching() {
        this.mScanning = false;
        this.mHandler.removeCallbacks(this.mScanRunnable);
        stopLeScanInternal();
    }

    protected boolean isBluetoothEnable() {
        if (BluetoothAdapter.getDefaultAdapter() == null) {
            return false;
        }
        int state = BluetoothAdapter.getDefaultAdapter().getState();
        if (!BluetoothAdapter.getDefaultAdapter().isEnabled() || state != 12) {
            return false;
        }
        return true;
    }

    private byte[] getManufacturerData(byte[] bArr) {
        byte[] bArr2 = null;
        int i = 0;
        while (i < bArr.length) {
            try {
                byte b = bArr[i];
                int i2 = i + 1;
                byte[] subBytes = BytesUtil.subBytes(bArr, i2, b);
                i = i2 + b;
                if (subBytes != null && subBytes[0] == -1) {
                    int length = subBytes.length - 1;
                    byte[] bArr3 = new byte[length];
                    bArr2 = BytesUtil.subBytes(subBytes, 1, length);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return bArr2;
    }

    private ScanMsg getProtocalTypeByBroadcast(byte[] bArr) {
        ScanMsg scanMsg = new ScanMsg();
        scanMsg.protocalType = CsBtUtil_v11.Protocal_Type.UNKNOWN;
        int i = 0;
        boolean z = false;
        while (i < bArr.length) {
            try {
                byte b = bArr[i];
                int i2 = i + 1;
                byte[] subBytes = BytesUtil.subBytes(bArr, i2, b);
                i = i2 + b;
                if (subBytes != null) {
                    byte b2 = subBytes[0];
                    if (b2 == -1) {
                        scanMsg.manufacturerData = new byte[subBytes.length - 1];
                        scanMsg.manufacturerData = BytesUtil.subBytes(subBytes, 1, scanMsg.manufacturerData.length);
                        if (!(subBytes[1] == -54 || subBytes[1] == -64)) {
                            if (subBytes[1] == -88 && subBytes[2] == 1) {
                                scanMsg.protocalType = CsBtUtil_v11.Protocal_Type.ALIBABA;
                            } else if (subBytes[1] == -1 && subBytes[2] == -16) {
                                scanMsg.protocalType = CsBtUtil_v11.Protocal_Type.OKOKCloud;
                            }
                            z = true;
                        }
                        scanMsg.protocalType = CsBtUtil_v11.Protocal_Type.OKOK;
                        z = true;
                    } else if (b2 == 2 || b2 == 3) {
                        int i3 = 1;
                        while (i3 < subBytes.length) {
                            int i4 = i3 + 1;
                            if (i4 <= subBytes.length) {
                                if (subBytes[i3] == 24 && subBytes[i4] == -42) {
                                    scanMsg.protocalType = CsBtUtil_v11.Protocal_Type.JD;
                                } else if (subBytes[i3] == 2 && subBytes[i4] == -90) {
                                    scanMsg.protocalType = CsBtUtil_v11.Protocal_Type.LEXIN;
                                }
                                z = true;
                            }
                            i3 = i4;
                        }
                    }
                    if (z) {
                        break;
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return scanMsg;
    }

    protected void handleBroadcastInfo(BluetoothDevice bluetoothDevice, int i, byte[] bArr) {
        LogUtil.i(TAG, "current device MAC:" + bluetoothDevice.getAddress() + " Name:" + bluetoothDevice.getName());
        ScanMsg scanMsg = new ScanMsg();
        if (this.searchCallBack == null || this.mBoundMac == null) {
            scanMsg = getProtocalTypeByBroadcast(bArr);
        } else if (bluetoothDevice.getAddress().equalsIgnoreCase(this.mBoundMac)) {
            this.searchCallBack.success(getManufacturerData(bArr));
            return;
        }
        if (scanMsg.protocalType == CsBtUtil_v11.Protocal_Type.OKOK || scanMsg.protocalType == CsBtUtil_v11.Protocal_Type.OKOKCloud) {
            try {
                LogUtil.i("Cs", "===Broadcast:" + BytesUtil.bytesToPrintString(scanMsg.manufacturerData));
                chipseaBroadcastFrame chipseabroadcastframe = new chipseaBroadcastFrame(scanMsg.manufacturerData, bluetoothDevice.getAddress());
                chipseabroadcastframe.procotalType = scanMsg.protocalType.toString();
                if (this.bluetoothListener != null) {
                    LogUtil.i("Cs", "===Broadcast:" + chipseabroadcastframe.toString());
                    this.bluetoothListener.broadcastChipseaData(chipseabroadcastframe);
                }
            } catch (FrameFormatIllegalException e) {
                e.printStackTrace();
            }
        } else if (scanMsg.protocalType == CsBtUtil_v11.Protocal_Type.JD || scanMsg.protocalType == CsBtUtil_v11.Protocal_Type.LEXIN || scanMsg.protocalType == CsBtUtil_v11.Protocal_Type.ALIBABA) {
            chipseaBroadcastFrame chipseabroadcastframe2 = new chipseaBroadcastFrame(bluetoothDevice.getAddress());
            chipseabroadcastframe2.procotalType = scanMsg.protocalType.toString();
            CsBtUtil_v11.OnBluetoothListener onBluetoothListener = this.bluetoothListener;
            if (onBluetoothListener != null) {
                onBluetoothListener.broadcastChipseaData(chipseabroadcastframe2);
            }
        }
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ScanMsg {
        public byte[] manufacturerData;
        public CsBtUtil_v11.Protocal_Type protocalType;

        private ScanMsg() {
        }
    }
}
