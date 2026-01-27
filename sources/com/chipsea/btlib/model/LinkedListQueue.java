package com.chipsea.btlib.model;

import java.util.LinkedList;

/* loaded from: classes.dex */
public class LinkedListQueue<E> {
    private LinkedList<E> list = new LinkedList<>();
    private int size = 0;

    public synchronized void put(E e) {
        this.size++;
        this.list.addLast(e);
    }

    public synchronized E get() {
        this.size--;
        return this.list.removeFirst();
    }

    public synchronized boolean empty() {
        boolean z;
        z = false;
        if (this.size == 0) {
            z = true;
        }
        return z;
    }

    public synchronized int size() {
        return this.size;
    }

    public synchronized void clear() {
        this.list.clear();
        this.size = 0;
    }

    public synchronized E get(int i) {
        return this.list.get(i);
    }
}
