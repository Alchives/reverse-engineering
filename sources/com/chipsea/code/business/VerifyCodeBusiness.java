package com.chipsea.code.business;

import android.app.Activity;
import android.os.Handler;
import android.os.Message;
import android.widget.TextView;
import com.leaone.btcontrol.code.R;
import java.util.Timer;
import java.util.TimerTask;

/* loaded from: classes.dex */
public class VerifyCodeBusiness {
    private static final int TIME_END = 1;
    private static final int TIME_SEND = 0;
    private static Timer mTimer;
    private Activity mContext;
    private TextView mTextView;
    Handler timeHandler = new Handler() { // from class: com.chipsea.code.business.VerifyCodeBusiness.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i = message.what;
            if (i == 0) {
                VerifyCodeBusiness.this.mTextView.setText(message.arg1 + "");
            } else if (i == 1) {
                VerifyCodeBusiness.this.mTextView.setText(R.string.registerGetVerification);
                VerifyCodeBusiness.this.mTextView.setClickable(true);
            }
        }
    };

    public VerifyCodeBusiness(Activity activity, TextView textView) {
        this.mContext = activity;
        this.mTextView = textView;
        mTimer = new Timer();
    }

    public void cancelTask() {
        Timer timer = mTimer;
        if (timer != null) {
            timer.cancel();
        }
    }

    public void startTimer() {
        mTimer.schedule(new TimerTask() { // from class: com.chipsea.code.business.VerifyCodeBusiness.2
            int sum = 180;

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                while (this.sum >= 0 && !VerifyCodeBusiness.this.mContext.isFinishing()) {
                    try {
                        Thread.sleep(1000);
                        this.sum--;
                        Message message = new Message();
                        message.what = 0;
                        message.arg1 = this.sum;
                        VerifyCodeBusiness.this.timeHandler.sendMessage(message);
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                }
                VerifyCodeBusiness.this.timeHandler.sendEmptyMessage(1);
            }
        }, 100);
    }
}
