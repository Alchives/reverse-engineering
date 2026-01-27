package com.chipsea.btlib;

import android.app.Activity;
import android.bluetooth.BluetoothGattCharacteristic;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.widget.Button;
import com.chipsea.btlib.model.device.CsFatScale;
import com.chipsea.btlib.model.device.CsWeigher;
import com.chipsea.btlib.util.CsBtUtil;
import com.leaone.btcontrol.libbt.R;

/* loaded from: classes.dex */
public class MainActivity extends Activity implements CsBtUtil.OnBluetoothListener {
    BluetoothGattCharacteristic mWriteCharacteristic;
    CsBtUtil aaa = null;
    String mac = null;

    @Override // com.chipsea.btlib.util.CsBtUtil.OnBluetoothListener
    public void bluetoothStateChange(int i) {
    }

    @Override // com.chipsea.btlib.util.CsBtUtil.OnBluetoothListener
    public void broadcastFatScaleInfo(CsFatScale csFatScale, boolean z) {
    }

    @Override // com.chipsea.btlib.util.CsBtUtil.OnBluetoothListener
    public void specialFatScaleInfo(CsFatScale csFatScale, boolean z) {
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_main);
        CsBtUtil csBtUtil = new CsBtUtil(this);
        this.aaa = csBtUtil;
        csBtUtil.setBluetoothListener(this);
        ((Button) findViewById(R.id.bn)).setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btlib.MainActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.aaa.openBluetooth(true);
                MainActivity.this.aaa.startSearching();
            }
        });
        ((Button) findViewById(R.id.bn1)).setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btlib.MainActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.aaa.stopSearching();
            }
        });
        ((Button) findViewById(R.id.bn2)).setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btlib.MainActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Log.i("0000000000", "MAC --->  " + MainActivity.this.mac);
                MainActivity.this.aaa.stopSearching();
                if (MainActivity.this.mac != null) {
                    MainActivity.this.aaa.connectBTDevice(MainActivity.this.mac);
                }
            }
        });
        ((Button) findViewById(R.id.bn3)).setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btlib.MainActivity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Log.i("0000000000", "MAC --->  " + MainActivity.this.mac);
                MainActivity.this.aaa.disconnectBTDevice();
                MainActivity.this.aaa.startSearching();
            }
        });
        ((Button) findViewById(R.id.bn4)).setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btlib.MainActivity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                byte[] bArr;
                if (MainActivity.this.mWriteCharacteristic == null || !MainActivity.this.aaa.isConnected()) {
                    bArr = null;
                } else {
                    bArr = new byte[]{-54, 16, 14, 1, 14, 12, 12, 12, 0, 0, 0, 0, 0, 0, 1, 12, 2, 1, 0, 0};
                }
                MainActivity.this.aaa.writeCharacteristic(MainActivity.this.mWriteCharacteristic, bArr);
            }
        });
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.aaa.stopSearching();
    }

    @Override // com.chipsea.btlib.util.CsBtUtil.OnBluetoothListener
    public void broadcastData(String str, byte[] bArr) {
        Log.i("XXX", "MAC-" + str + " advData-" + bArr);
        this.mac = str;
    }

    @Override // com.chipsea.btlib.util.CsBtUtil.OnBluetoothListener
    public void broadcastWeigherInfo(CsWeigher csWeigher, boolean z) {
        Log.i("XXX", "weigher-" + csWeigher);
    }

    @Override // com.chipsea.btlib.util.CsBtUtil.OnBluetoothListener
    public void didConnectedGetWriteNotifyCharacteristic(BluetoothGattCharacteristic bluetoothGattCharacteristic, BluetoothGattCharacteristic bluetoothGattCharacteristic2) {
        this.mWriteCharacteristic = bluetoothGattCharacteristic2;
    }

    @Override // com.chipsea.btlib.util.CsBtUtil.OnBluetoothListener
    public void disconnectBluetooth() {
        Log.i("", "disconnectBluetooth");
    }
}
