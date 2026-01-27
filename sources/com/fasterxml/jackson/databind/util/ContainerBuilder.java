package com.fasterxml.jackson.databind.util;

import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public final class ContainerBuilder {
    private static final int MAX_BUF = 1000;
    private Object[] b;
    private List<Object> list;
    private Map<String, Object> map;
    private int start;
    private int tail;

    public ContainerBuilder(int i) {
        this.b = new Object[i & -2];
    }

    public boolean canReuse() {
        return this.list == null && this.map == null;
    }

    public int bufferLength() {
        return this.b.length;
    }

    public int start() {
        if (this.list == null && this.map == null) {
            int i = this.start;
            this.start = this.tail;
            return i;
        }
        throw new IllegalStateException();
    }

    public int startList(Object obj) {
        if (this.list == null && this.map == null) {
            int i = this.start;
            this.start = this.tail;
            add(obj);
            return i;
        }
        throw new IllegalStateException();
    }

    public int startMap(String str, Object obj) {
        if (this.list == null && this.map == null) {
            int i = this.start;
            this.start = this.tail;
            put(str, obj);
            return i;
        }
        throw new IllegalStateException();
    }

    public void add(Object obj) {
        List<Object> list = this.list;
        if (list != null) {
            list.add(obj);
            return;
        }
        int i = this.tail;
        Object[] objArr = this.b;
        if (i >= objArr.length) {
            _expandList(obj);
            return;
        }
        this.tail = i + 1;
        objArr[i] = obj;
    }

    public void put(String str, Object obj) {
        Map<String, Object> map = this.map;
        if (map != null) {
            map.put(str, obj);
            return;
        }
        int i = this.tail;
        int i2 = i + 2;
        Object[] objArr = this.b;
        if (i2 > objArr.length) {
            _expandMap(str, obj);
            return;
        }
        int i3 = i + 1;
        this.tail = i3;
        objArr[i] = str;
        this.tail = i3 + 1;
        objArr[i3] = obj;
    }

    public List<Object> finishList(int i) {
        List<Object> list = this.list;
        if (list == null) {
            list = _buildList(true);
        } else {
            this.list = null;
        }
        this.start = i;
        return list;
    }

    public Object[] finishArray(int i) {
        Object[] objArr;
        List<Object> list = this.list;
        if (list == null) {
            objArr = Arrays.copyOfRange(this.b, this.start, this.tail);
        } else {
            objArr = list.toArray(new Object[this.tail - this.start]);
            this.list = null;
        }
        this.start = i;
        return objArr;
    }

    public <T> Object[] finishArray(int i, Class<T> cls) {
        int i2 = this.tail - this.start;
        Object[] objArr = (Object[]) Array.newInstance((Class<?>) cls, i2);
        List<Object> list = this.list;
        if (list == null) {
            System.arraycopy(this.b, this.start, objArr, 0, i2);
        } else {
            objArr = list.toArray(objArr);
            this.list = null;
        }
        this.start = i;
        return objArr;
    }

    public Map<String, Object> finishMap(int i) {
        Map<String, Object> map = this.map;
        if (map == null) {
            map = _buildMap(true);
        } else {
            this.map = null;
        }
        this.start = i;
        return map;
    }

    private void _expandList(Object obj) {
        Object[] objArr = this.b;
        if (objArr.length < 1000) {
            Object[] copyOf = Arrays.copyOf(objArr, objArr.length << 1);
            this.b = copyOf;
            int i = this.tail;
            this.tail = i + 1;
            copyOf[i] = obj;
            return;
        }
        List<Object> _buildList = _buildList(false);
        this.list = _buildList;
        _buildList.add(obj);
    }

    private List<Object> _buildList(boolean z) {
        int i = this.tail - this.start;
        if (z) {
            if (i < 2) {
                i = 2;
            }
        } else if (i < 20) {
            i = 20;
        } else {
            i += i < 1000 ? i >> 1 : i >> 2;
        }
        ArrayList arrayList = new ArrayList(i);
        for (int i2 = this.start; i2 < this.tail; i2++) {
            arrayList.add(this.b[i2]);
        }
        this.tail = this.start;
        return arrayList;
    }

    private void _expandMap(String str, Object obj) {
        Object[] objArr = this.b;
        if (objArr.length < 1000) {
            Object[] copyOf = Arrays.copyOf(objArr, objArr.length << 1);
            this.b = copyOf;
            int i = this.tail;
            int i2 = i + 1;
            this.tail = i2;
            copyOf[i] = str;
            this.tail = i2 + 1;
            copyOf[i2] = obj;
            return;
        }
        Map<String, Object> _buildMap = _buildMap(false);
        this.map = _buildMap;
        _buildMap.put(str, obj);
    }

    private Map<String, Object> _buildMap(boolean z) {
        int i;
        int i2;
        int i3 = (this.tail - this.start) >> 1;
        if (z) {
            if (i3 <= 3) {
                i = 4;
            } else {
                if (i3 > 40) {
                    i2 = (i3 >> 2) + (i3 >> 4);
                    i = i2 + i3;
                }
                i2 = i3 >> 1;
                i = i2 + i3;
            }
        } else if (i3 < 10) {
            i = 16;
        } else {
            if (i3 >= 1000) {
                i2 = i3 / 3;
                i = i2 + i3;
            }
            i2 = i3 >> 1;
            i = i2 + i3;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(i, 0.8f);
        for (int i4 = this.start; i4 < this.tail; i4 += 2) {
            Object[] objArr = this.b;
            linkedHashMap.put((String) objArr[i4], objArr[i4 + 1]);
        }
        this.tail = this.start;
        return linkedHashMap;
    }
}
