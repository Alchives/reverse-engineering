package com.chipsea.btcontrol.newversion.view.fragment;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class NewFamilyFragment extends Fragment {
    private View view;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.new_fragment_family, viewGroup, false);
        this.view = inflate;
        return inflate;
    }
}
