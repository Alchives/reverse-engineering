package com.chipsea.btcontrol.newversion.view.fragment;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.chipsea.btcontrol.fragment.LazyFragment;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class NewSetFragment extends LazyFragment {
    private View view;

    @Override // com.chipsea.btcontrol.fragment.LazyFragment, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.new_fragment_set, viewGroup, false);
        this.view = inflate;
        return inflate;
    }
}
