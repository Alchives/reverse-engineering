package com.chipsea.btcontrol.fragment.role;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import com.chipsea.view.edit.CustomEditText;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class NicknameFragment extends Fragment {
    private static CustomEditText customEditText;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.fragment_nickname, viewGroup, false);
        customEditText = (CustomEditText) inflate.findViewById(R.id.nickname_edit);
        return inflate;
    }

    public static Object getNickName() {
        return customEditText.getText();
    }
}
