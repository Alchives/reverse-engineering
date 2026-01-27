package com.chipsea.btcontrol.adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import com.chipsea.mode.ProductInfo;
import com.chipsea.mode.RoleDataInfo;
import com.leaone.btcontrol.main.R;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
public class ProductInfoAdapter extends BaseAdapter {
    private Context context;
    private LayoutInflater inflater;
    private ArrayList<Map<String, Object>> mList;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return (long) i;
    }

    public ProductInfoAdapter(Context context, ProductInfo productInfo) {
        this.context = context;
        this.inflater = LayoutInflater.from(context);
        initList(productInfo);
    }

    private void initList(ProductInfo productInfo) {
        this.mList = new ArrayList<>();
        HashMap hashMap = new HashMap();
        hashMap.put(RoleDataInfo.ROLEDATA_NAME_INTENT_FLAG, this.context.getString(R.string.settingCompanyName));
        hashMap.put("content", productInfo.getName());
        this.mList.add(hashMap);
        HashMap hashMap2 = new HashMap();
        hashMap2.put(RoleDataInfo.ROLEDATA_NAME_INTENT_FLAG, this.context.getString(R.string.settingCompanyPhone));
        hashMap2.put("content", productInfo.getPhone());
        this.mList.add(hashMap2);
        HashMap hashMap3 = new HashMap();
        hashMap3.put(RoleDataInfo.ROLEDATA_NAME_INTENT_FLAG, this.context.getString(R.string.settingCompanyAddr));
        hashMap3.put("content", productInfo.getAddress());
        this.mList.add(hashMap3);
    }

    @Override // android.widget.Adapter
    public int getCount() {
        ArrayList<Map<String, Object>> arrayList = this.mList;
        if (arrayList == null) {
            return 0;
        }
        return arrayList.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return this.mList.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        View inflate = this.inflater.inflate(R.layout.item_product_info_listview, (ViewGroup) null);
        ((TextView) inflate.findViewById(R.id.name)).setText(this.mList.get(i).get(RoleDataInfo.ROLEDATA_NAME_INTENT_FLAG) + "");
        ((TextView) inflate.findViewById(R.id.content)).setText(this.mList.get(i).get("content") + "");
        return inflate;
    }
}
