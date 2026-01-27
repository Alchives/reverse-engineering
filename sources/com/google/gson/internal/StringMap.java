package com.google.gson.internal;

import java.util.AbstractCollection;
import java.util.AbstractMap;
import java.util.AbstractSet;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Objects;
import java.util.Random;
import java.util.Set;

/* loaded from: classes.dex */
public final class StringMap<V> extends AbstractMap<String, V> {
    private static final int MAXIMUM_CAPACITY = 1073741824;
    private static final int MINIMUM_CAPACITY = 4;
    private Set<Map.Entry<String, V>> entrySet;
    private Set<String> keySet;
    private int size;
    private Collection<V> values;
    private static final Map.Entry[] EMPTY_TABLE = new LinkedEntry[2];
    private static final int seed = new Random().nextInt();
    private LinkedEntry<V>[] table = (LinkedEntry[]) EMPTY_TABLE;
    private int threshold = -1;
    private LinkedEntry<V> header = new LinkedEntry<>();

    /* JADX DEBUG: Multi-variable search result rejected for r2v0, resolved type: java.lang.Object */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.AbstractMap, java.util.Map
    public /* bridge */ /* synthetic */ Object put(Object obj, Object obj2) {
        return put((String) obj, (String) obj2);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public int size() {
        return this.size;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public boolean containsKey(Object obj) {
        return (obj instanceof String) && getEntry((String) obj) != null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V get(Object obj) {
        LinkedEntry<V> entry;
        if (!(obj instanceof String) || (entry = getEntry((String) obj)) == null) {
            return null;
        }
        return entry.value;
    }

    private LinkedEntry<V> getEntry(String str) {
        if (str == null) {
            return null;
        }
        int hash = hash(str);
        LinkedEntry<V>[] linkedEntryArr = this.table;
        for (LinkedEntry<V> linkedEntry = linkedEntryArr[(linkedEntryArr.length - 1) & hash]; linkedEntry != null; linkedEntry = linkedEntry.next) {
            String str2 = linkedEntry.key;
            if (str2 == str || (linkedEntry.hash == hash && str.equals(str2))) {
                return linkedEntry;
            }
        }
        return null;
    }

    public V put(String str, V v) {
        Objects.requireNonNull(str, "key == null");
        int hash = hash(str);
        LinkedEntry<V>[] linkedEntryArr = this.table;
        int length = (linkedEntryArr.length - 1) & hash;
        for (LinkedEntry<V> linkedEntry = linkedEntryArr[length]; linkedEntry != null; linkedEntry = linkedEntry.next) {
            if (linkedEntry.hash == hash && str.equals(linkedEntry.key)) {
                V v2 = linkedEntry.value;
                linkedEntry.value = v;
                return v2;
            }
        }
        int i = this.size;
        this.size = i + 1;
        if (i > this.threshold) {
            length = hash & (doubleCapacity().length - 1);
        }
        addNewEntry(str, v, hash, length);
        return null;
    }

    private void addNewEntry(String str, V v, int i, int i2) {
        LinkedEntry<V> linkedEntry = this.header;
        LinkedEntry<V> linkedEntry2 = linkedEntry.prv;
        LinkedEntry<V> linkedEntry3 = new LinkedEntry<>(str, v, i, this.table[i2], linkedEntry, linkedEntry2);
        LinkedEntry<V>[] linkedEntryArr = this.table;
        linkedEntry.prv = linkedEntry3;
        linkedEntry2.nxt = linkedEntry3;
        linkedEntryArr[i2] = linkedEntry3;
    }

    private LinkedEntry<V>[] makeTable(int i) {
        LinkedEntry<V>[] linkedEntryArr = new LinkedEntry[i];
        this.table = linkedEntryArr;
        this.threshold = (i >> 1) + (i >> 2);
        return linkedEntryArr;
    }

    private LinkedEntry<V>[] doubleCapacity() {
        LinkedEntry<V>[] linkedEntryArr = this.table;
        int length = linkedEntryArr.length;
        if (length == 1073741824) {
            return linkedEntryArr;
        }
        LinkedEntry<V>[] makeTable = makeTable(length * 2);
        if (this.size == 0) {
            return makeTable;
        }
        for (int i = 0; i < length; i++) {
            LinkedEntry<V> linkedEntry = linkedEntryArr[i];
            if (linkedEntry != null) {
                int i2 = linkedEntry.hash & length;
                makeTable[i | i2] = linkedEntry;
                LinkedEntry<V> linkedEntry2 = null;
                LinkedEntry<V> linkedEntry3 = linkedEntry;
                int i3 = i2;
                for (LinkedEntry<V> linkedEntry4 = linkedEntry.next; linkedEntry4 != null; linkedEntry4 = linkedEntry4.next) {
                    int i4 = linkedEntry4.hash & length;
                    if (i4 != i3) {
                        if (linkedEntry2 == null) {
                            makeTable[i | i4] = linkedEntry4;
                        } else {
                            linkedEntry2.next = linkedEntry4;
                        }
                        linkedEntry2 = linkedEntry3;
                        i3 = i4;
                    }
                    linkedEntry3 = linkedEntry4;
                }
                if (linkedEntry2 != null) {
                    linkedEntry2.next = null;
                }
            }
        }
        return makeTable;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V remove(Object obj) {
        if (obj != null && (obj instanceof String)) {
            int hash = hash((String) obj);
            LinkedEntry<V>[] linkedEntryArr = this.table;
            int length = (linkedEntryArr.length - 1) & hash;
            LinkedEntry<V> linkedEntry = linkedEntryArr[length];
            LinkedEntry<V> linkedEntry2 = null;
            while (linkedEntry != null) {
                if (linkedEntry.hash != hash || !obj.equals(linkedEntry.key)) {
                    linkedEntry = linkedEntry.next;
                    linkedEntry2 = linkedEntry;
                } else {
                    if (linkedEntry2 == null) {
                        linkedEntryArr[length] = linkedEntry.next;
                    } else {
                        linkedEntry2.next = linkedEntry.next;
                    }
                    this.size--;
                    unlink(linkedEntry);
                    return linkedEntry.value;
                }
            }
        }
        return null;
    }

    private void unlink(LinkedEntry<V> linkedEntry) {
        linkedEntry.prv.nxt = linkedEntry.nxt;
        linkedEntry.nxt.prv = linkedEntry.prv;
        linkedEntry.prv = null;
        linkedEntry.nxt = null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        if (this.size != 0) {
            Arrays.fill(this.table, (Object) null);
            this.size = 0;
        }
        LinkedEntry<V> linkedEntry = this.header;
        LinkedEntry<V> linkedEntry2 = linkedEntry.nxt;
        while (linkedEntry2 != linkedEntry) {
            LinkedEntry<V> linkedEntry3 = linkedEntry2.nxt;
            linkedEntry2.prv = null;
            linkedEntry2.nxt = null;
            linkedEntry2 = linkedEntry3;
        }
        linkedEntry.prv = linkedEntry;
        linkedEntry.nxt = linkedEntry;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Set<String> keySet() {
        Set<String> set = this.keySet;
        if (set != null) {
            return set;
        }
        KeySet keySet = new KeySet();
        this.keySet = keySet;
        return keySet;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Collection<V> values() {
        Collection<V> collection = this.values;
        if (collection != null) {
            return collection;
        }
        Values values = new Values();
        this.values = values;
        return values;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Set<Map.Entry<String, V>> entrySet() {
        Set<Map.Entry<String, V>> set = this.entrySet;
        if (set != null) {
            return set;
        }
        EntrySet entrySet = new EntrySet();
        this.entrySet = entrySet;
        return entrySet;
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class LinkedEntry<V> implements Map.Entry<String, V> {
        final int hash;
        final String key;
        LinkedEntry<V> next;
        LinkedEntry<V> nxt;
        LinkedEntry<V> prv;
        V value;

        LinkedEntry() {
            this(null, null, 0, null, null, null);
            this.prv = this;
            this.nxt = this;
        }

        LinkedEntry(String str, V v, int i, LinkedEntry<V> linkedEntry, LinkedEntry<V> linkedEntry2, LinkedEntry<V> linkedEntry3) {
            this.key = str;
            this.value = v;
            this.hash = i;
            this.next = linkedEntry;
            this.nxt = linkedEntry2;
            this.prv = linkedEntry3;
        }

        @Override // java.util.Map.Entry
        public final String getKey() {
            return this.key;
        }

        @Override // java.util.Map.Entry
        public final V getValue() {
            return this.value;
        }

        @Override // java.util.Map.Entry
        public final V setValue(V v) {
            V v2 = this.value;
            this.value = v;
            return v2;
        }

        @Override // java.util.Map.Entry, java.lang.Object
        public final boolean equals(Object obj) {
            if (!(obj instanceof Map.Entry)) {
                return false;
            }
            Map.Entry entry = (Map.Entry) obj;
            Object value = entry.getValue();
            if (!this.key.equals(entry.getKey())) {
                return false;
            }
            V v = this.value;
            if (v == null) {
                if (value != null) {
                    return false;
                }
            } else if (!v.equals(value)) {
                return false;
            }
            return true;
        }

        @Override // java.util.Map.Entry, java.lang.Object
        public final int hashCode() {
            String str = this.key;
            int i = 0;
            int hashCode = str == null ? 0 : str.hashCode();
            V v = this.value;
            if (v != null) {
                i = v.hashCode();
            }
            return hashCode ^ i;
        }

        @Override // java.lang.Object
        public final String toString() {
            return this.key + "=" + this.value;
        }
    }

    /* access modifiers changed from: private */
    public boolean removeMapping(Object obj, Object obj2) {
        if (obj != null && (obj instanceof String)) {
            int hash = hash((String) obj);
            LinkedEntry<V>[] linkedEntryArr = this.table;
            int length = (linkedEntryArr.length - 1) & hash;
            LinkedEntry<V> linkedEntry = linkedEntryArr[length];
            LinkedEntry<V> linkedEntry2 = null;
            while (linkedEntry != null) {
                if (linkedEntry.hash != hash || !obj.equals(linkedEntry.key)) {
                    linkedEntry = linkedEntry.next;
                    linkedEntry2 = linkedEntry;
                } else {
                    V v = linkedEntry.value;
                    if (obj2 != null ? !obj2.equals(v) : v != null) {
                        return false;
                    }
                    if (linkedEntry2 == null) {
                        linkedEntryArr[length] = linkedEntry.next;
                    } else {
                        linkedEntry2.next = linkedEntry.next;
                    }
                    this.size--;
                    unlink(linkedEntry);
                    return true;
                }
            }
        }
        return false;
    }

    /* loaded from: classes.dex */
    private abstract class LinkedHashIterator<T> implements Iterator<T> {
        LinkedEntry<V> lastReturned;
        LinkedEntry<V> next;

        private LinkedHashIterator() {
            this.next = StringMap.this.header.nxt;
            this.lastReturned = null;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.next != StringMap.this.header;
        }

        final LinkedEntry<V> nextEntry() {
            LinkedEntry<V> linkedEntry = this.next;
            if (linkedEntry != StringMap.this.header) {
                this.next = linkedEntry.nxt;
                this.lastReturned = linkedEntry;
                return linkedEntry;
            }
            throw new NoSuchElementException();
        }

        @Override // java.util.Iterator
        public final void remove() {
            LinkedEntry<V> linkedEntry = this.lastReturned;
            if (linkedEntry != null) {
                StringMap.this.remove(linkedEntry.key);
                this.lastReturned = null;
                return;
            }
            throw new IllegalStateException();
        }
    }

    /* loaded from: classes.dex */
    private final class KeySet extends AbstractSet<String> {
        private KeySet() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set, java.lang.Iterable
        public Iterator<String> iterator() {
            return new StringMap<V>.LinkedHashIterator() { // from class: com.google.gson.internal.StringMap.KeySet.1
                {
                    StringMap stringMap = StringMap.this;
                }

                @Override // java.util.Iterator
                public final String next() {
                    return nextEntry().key;
                }
            };
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public int size() {
            return StringMap.this.size;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean contains(Object obj) {
            return StringMap.this.containsKey(obj);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean remove(Object obj) {
            int i = StringMap.this.size;
            StringMap.this.remove(obj);
            return StringMap.this.size != i;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public void clear() {
            StringMap.this.clear();
        }
    }

    /* loaded from: classes.dex */
    private final class Values extends AbstractCollection<V> {
        private Values() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
        public Iterator<V> iterator() {
            return new StringMap<V>.LinkedHashIterator() { // from class: com.google.gson.internal.StringMap.Values.1
                {
                    StringMap stringMap = StringMap.this;
                }

                @Override // java.util.Iterator
                public final V next() {
                    return nextEntry().value;
                }
            };
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public int size() {
            return StringMap.this.size;
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public boolean contains(Object obj) {
            return StringMap.this.containsValue(obj);
        }

        @Override // java.util.AbstractCollection, java.util.Collection
        public void clear() {
            StringMap.this.clear();
        }
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public final class EntrySet extends AbstractSet<Map.Entry<String, V>> {
        private EntrySet() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set, java.lang.Iterable
        public Iterator<Map.Entry<String, V>> iterator() {
            return new StringMap<V>.LinkedHashIterator() { // from class: com.google.gson.internal.StringMap.EntrySet.1
                {
                    StringMap stringMap = StringMap.this;
                }

                @Override // java.util.Iterator
                public final Map.Entry<String, V> next() {
                    return nextEntry();
                }
            };
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean contains(Object obj) {
            if (!(obj instanceof Map.Entry)) {
                return false;
            }
            Map.Entry entry = (Map.Entry) obj;
            Object obj2 = StringMap.this.get(entry.getKey());
            if (obj2 == null || !obj2.equals(entry.getValue())) {
                return false;
            }
            return true;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean remove(Object obj) {
            if (!(obj instanceof Map.Entry)) {
                return false;
            }
            Map.Entry entry = (Map.Entry) obj;
            return StringMap.this.removeMapping(entry.getKey(), entry.getValue());
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public int size() {
            return StringMap.this.size;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public void clear() {
            StringMap.this.clear();
        }
    }

    private static int hash(String str) {
        int i = seed;
        for (int i2 = 0; i2 < str.length(); i2++) {
            int charAt = i + str.charAt(i2);
            int i3 = (charAt + charAt) << 10;
            i = i3 ^ (i3 >>> 6);
        }
        int i4 = ((i >>> 20) ^ (i >>> 12)) ^ i;
        return (i4 >>> 4) ^ ((i4 >>> 7) ^ i4);
    }
}
