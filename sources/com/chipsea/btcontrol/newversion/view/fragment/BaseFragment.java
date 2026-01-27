package com.chipsea.btcontrol.newversion.view.fragment;

import android.app.Activity;
import android.widget.Toast;
import androidx.fragment.app.Fragment;

/* loaded from: classes.dex */
public class BaseFragment extends Fragment {
    public Activity instance;

    @Override // androidx.fragment.app.Fragment
    public void onAttach(Activity activity) {
        super.onAttach(activity);
        this.instance = getActivity();
    }

    public void print(String str) {
        Toast.makeText(this.instance, str, 0).show();
    }
}
