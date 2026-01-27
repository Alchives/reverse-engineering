package com.fasterxml.jackson.databind.jsonFormatVisitors;

/* loaded from: classes.dex */
public enum JsonValueFormat {
    DATE_TIME {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "date-time";
        }
    },
    DATE {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "date";
        }
    },
    TIME {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "time";
        }
    },
    UTC_MILLISEC {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "utc-millisec";
        }
    },
    REGEX {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "regex";
        }
    },
    COLOR {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "color";
        }
    },
    STYLE {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "style";
        }
    },
    PHONE {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "phone";
        }
    },
    URI {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "uri";
        }
    },
    EMAIL {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "email";
        }
    },
    IP_ADDRESS {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "ip-address";
        }
    },
    IPV6 {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "ipv6";
        }
    },
    HOST_NAME {
        @Override // java.lang.Enum, java.lang.Object
        public String toString() {
            return "host-name";
        }
    }
}
