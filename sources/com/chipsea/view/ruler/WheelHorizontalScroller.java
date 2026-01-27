package com.chipsea.view.ruler;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.animation.Interpolator;
import android.widget.Scroller;
import androidx.appcompat.widget.ActivityChooserView;

/* loaded from: classes.dex */
public class WheelHorizontalScroller {
    public static final int MIN_DELTA_FOR_SCROLLING = 1;
    public static final int SCROLLING_DURATION = 400;
    private Context context;
    private GestureDetector gestureDetector;
    private boolean isScrollingPerformed;
    private int lastScrollX;
    private float lastTouchedX;
    private ScrollingListener listener;
    private Scroller scroller;
    private GestureDetector.SimpleOnGestureListener gestureListener = new GestureDetector.SimpleOnGestureListener() { // from class: com.chipsea.view.ruler.WheelHorizontalScroller.1
        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
            return true;
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
            WheelHorizontalScroller.this.lastScrollX = 0;
            WheelHorizontalScroller.this.scroller.fling(0, WheelHorizontalScroller.this.lastScrollX, (int) (-f), 0, -2147483647, ActivityChooserView.ActivityChooserViewAdapter.MAX_ACTIVITY_COUNT_UNLIMITED, 0, 0);
            WheelHorizontalScroller.this.setNextMessage(0);
            return true;
        }
    };
    private final int MESSAGE_SCROLL = 0;
    private final int MESSAGE_JUSTIFY = 1;
    private Handler animationHandler = new Handler(new Handler.Callback() { // from class: com.chipsea.view.ruler.WheelHorizontalScroller.2
        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            WheelHorizontalScroller.this.scroller.computeScrollOffset();
            int currX = WheelHorizontalScroller.this.scroller.getCurrX();
            int i = WheelHorizontalScroller.this.lastScrollX - currX;
            WheelHorizontalScroller.this.lastScrollX = currX;
            if (i != 0) {
                WheelHorizontalScroller.this.listener.onScroll(i);
            }
            if (Math.abs(currX - WheelHorizontalScroller.this.scroller.getFinalX()) < 1) {
                WheelHorizontalScroller wheelHorizontalScroller = WheelHorizontalScroller.this;
                wheelHorizontalScroller.lastScrollX = wheelHorizontalScroller.scroller.getFinalX();
                WheelHorizontalScroller.this.scroller.forceFinished(true);
            }
            if (!WheelHorizontalScroller.this.scroller.isFinished()) {
                WheelHorizontalScroller.this.animationHandler.sendEmptyMessage(message.what);
            } else if (message.what == 0) {
                WheelHorizontalScroller.this.justify();
            } else {
                WheelHorizontalScroller.this.finishScrolling();
            }
            return true;
        }
    });

    /* loaded from: classes.dex */
    public interface ScrollingListener {
        void onFinished();

        void onJustify();

        void onScroll(int i);

        void onStarted();
    }

    public WheelHorizontalScroller(Context context, ScrollingListener scrollingListener) {
        GestureDetector gestureDetector = new GestureDetector(context, this.gestureListener);
        this.gestureDetector = gestureDetector;
        gestureDetector.setIsLongpressEnabled(false);
        Scroller scroller = new Scroller(context);
        this.scroller = scroller;
        scroller.setFriction(0.05f);
        this.listener = scrollingListener;
        this.context = context;
    }

    public void setInterpolator(Interpolator interpolator) {
        this.scroller.forceFinished(true);
        this.scroller = new Scroller(this.context, interpolator);
    }

    public void scroll(int i, int i2) {
        this.scroller.forceFinished(true);
        this.lastScrollX = 0;
        this.scroller.startScroll(0, 0, i, 0, i2 != 0 ? i2 : SCROLLING_DURATION);
        setNextMessage(0);
        startScrolling();
    }

    public void stopScrolling() {
        this.scroller.forceFinished(true);
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        int x;
        int action = motionEvent.getAction();
        if (action == 0) {
            this.lastTouchedX = motionEvent.getX();
            this.scroller.forceFinished(true);
            clearMessages();
        } else if (action == 2 && (x = (int) (motionEvent.getX() - this.lastTouchedX)) != 0) {
            startScrolling();
            this.listener.onScroll(x);
            this.lastTouchedX = motionEvent.getX();
        }
        if (!this.gestureDetector.onTouchEvent(motionEvent) && motionEvent.getAction() == 1) {
            justify();
        }
        return true;
    }

    /* access modifiers changed from: private */
    public void setNextMessage(int i) {
        clearMessages();
        this.animationHandler.sendEmptyMessage(i);
    }

    private void clearMessages() {
        this.animationHandler.removeMessages(0);
        this.animationHandler.removeMessages(1);
    }

    /* access modifiers changed from: private */
    public void justify() {
        this.listener.onJustify();
        setNextMessage(1);
    }

    private void startScrolling() {
        if (!this.isScrollingPerformed) {
            this.isScrollingPerformed = true;
            this.listener.onStarted();
        }
    }

    void finishScrolling() {
        if (this.isScrollingPerformed) {
            this.listener.onFinished();
            this.isScrollingPerformed = false;
        }
    }
}
