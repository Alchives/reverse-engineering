package com.chipsea.btcontrol.helper;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.view.WindowManager;
import android.widget.ScrollView;
import android.widget.Toast;
import com.chipsea.btcontrol.activity.account.LoginActivity;
import com.chipsea.code.business.ApiImpl;
import com.chipsea.code.util.NewShareUtil;
import com.chipsea.code.util.ScreenUtils;
import com.chipsea.view.dialog.TokenDialog;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class HttpsBusiness extends ApiImpl {
    private Context context;
    private TokenDialog mTokenDialog;
    private int width;

    public HttpsBusiness(final Context context) {
        super(context);
        this.context = context;
        this.width = ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getWidth();
        TokenDialog tokenDialog = new TokenDialog(context, (int) (((float) this.width) * 0.8f), -2);
        this.mTokenDialog = tokenDialog;
        tokenDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.helper.HttpsBusiness.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (HttpsBusiness.this.mTokenDialog != null) {
                    context.startActivity(new Intent(context, LoginActivity.class));
                    Context context2 = context;
                    if (context2 instanceof Activity) {
                        ((Activity) context2).overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
                    }
                    HttpsBusiness.this.mTokenDialog.dismiss();
                }
            }
        });
    }

    @Override // com.chipsea.code.business.ApiImpl
    protected void onTokenOver() {
        super.onTokenOver();
        if (this.mTokenDialog == null) {
            this.mTokenDialog = new TokenDialog(this.context, (int) (((float) this.width) * 0.8f), -2);
        }
        Context context = this.context;
        if ((context instanceof Activity) && !((Activity) context).isDestroyed()) {
            this.mTokenDialog.showDialog();
        }
    }

    public void showTokenDialog() {
        TokenDialog tokenDialog = this.mTokenDialog;
        if (tokenDialog != null) {
            tokenDialog.showDialog();
        }
    }

    public void onShare(Activity activity, ScrollView scrollView) {
        String str;
        if (scrollView != null) {
            str = ScreenUtils.oneKeyShoot(scrollView);
        } else {
            str = ScreenUtils.oneKeyShoot(activity);
        }
        NewShareUtil.toShare(activity, str);
    }

    private void show(final int i) {
        ((Activity) this.context).runOnUiThread(new Runnable() { // from class: com.chipsea.btcontrol.helper.HttpsBusiness.2
            @Override // java.lang.Runnable
            public void run() {
                Toast.makeText(HttpsBusiness.this.context, i, 0).show();
            }
        });
    }
}
