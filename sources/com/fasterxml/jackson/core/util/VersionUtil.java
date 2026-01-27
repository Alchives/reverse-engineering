package com.fasterxml.jackson.core.util;

import com.bumptech.glide.load.Key;
import com.fasterxml.jackson.core.Version;
import com.fasterxml.jackson.core.Versioned;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.UnsupportedEncodingException;
import java.util.Properties;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
public class VersionUtil {
    private static final Pattern V_SEP = Pattern.compile("[-_./;:]");
    private final Version _v;

    protected VersionUtil() {
        Version version;
        try {
            version = versionFor(getClass());
        } catch (Exception unused) {
            System.err.println("ERROR: Failed to load Version information from " + getClass());
            version = null;
        }
        this._v = version == null ? Version.unknownVersion() : version;
    }

    public Version version() {
        return this._v;
    }

    public static Version versionFor(Class<?> cls) {
        Version packageVersionFor = packageVersionFor(cls);
        if (packageVersionFor != null) {
            return packageVersionFor;
        }
        InputStream resourceAsStream = cls.getResourceAsStream("VERSION.txt");
        try {
            if (resourceAsStream == null) {
                return Version.unknownVersion();
            }
            return doReadVersion(new InputStreamReader(resourceAsStream, Key.STRING_CHARSET_NAME));
        } catch (UnsupportedEncodingException unused) {
            return Version.unknownVersion();
        } finally {
            _close(resourceAsStream);
        }
    }

    public static Version packageVersionFor(Class<?> cls) {
        Object obj;
        try {
            try {
                return ((Versioned) Class.forName(cls.getPackage().getName() + ".PackageVersion", true, cls.getClassLoader()).newInstance()).version();
            } catch (Exception unused) {
                throw new IllegalArgumentException("Failed to get Versioned out of " + obj);
            }
        } catch (Exception unused2) {
            return null;
        }
    }

    /* JADX INFO: finally extract failed */
    /* JADX WARNING: Removed duplicated region for block: B:18:0x0030  */
    /* JADX WARNING: Removed duplicated region for block: B:20:0x0036  */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    private static com.fasterxml.jackson.core.Version doReadVersion(java.io.Reader r4) {
        /*
            java.io.BufferedReader r0 = new java.io.BufferedReader
            r0.<init>(r4)
            r4 = 0
            java.lang.String r1 = r0.readLine()     // Catch: IOException -> 0x0026, all -> 0x0021
            if (r1 == 0) goto L_0x001c
            java.lang.String r2 = r0.readLine()     // Catch: IOException -> 0x001a, all -> 0x0021
            if (r2 == 0) goto L_0x0016
            java.lang.String r4 = r0.readLine()     // Catch: IOException -> 0x0028, all -> 0x0021
        L_0x0016:
            r3 = r2
            r2 = r4
            r4 = r3
            goto L_0x001d
        L_0x001a:
            r2 = r4
            goto L_0x0028
        L_0x001c:
            r2 = r4
        L_0x001d:
            _close(r0)
            goto L_0x002e
        L_0x0021:
            r4 = move-exception
            _close(r0)
            throw r4
        L_0x0026:
            r1 = r4
            r2 = r1
        L_0x0028:
            _close(r0)
            r3 = r2
            r2 = r4
            r4 = r3
        L_0x002e:
            if (r4 == 0) goto L_0x0034
            java.lang.String r4 = r4.trim()
        L_0x0034:
            if (r2 == 0) goto L_0x003a
            java.lang.String r2 = r2.trim()
        L_0x003a:
            com.fasterxml.jackson.core.Version r4 = parseVersion(r1, r4, r2)
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.fasterxml.jackson.core.util.VersionUtil.doReadVersion(java.io.Reader):com.fasterxml.jackson.core.Version");
    }

    public static Version mavenVersionFor(ClassLoader classLoader, String str, String str2) {
        InputStream resourceAsStream = classLoader.getResourceAsStream("META-INF/maven/" + str.replaceAll("\\.", "/") + "/" + str2 + "/pom.properties");
        if (resourceAsStream != null) {
            try {
                Properties properties = new Properties();
                properties.load(resourceAsStream);
                return parseVersion(properties.getProperty("version"), properties.getProperty("groupId"), properties.getProperty("artifactId"));
            } catch (IOException unused) {
            } finally {
                _close(resourceAsStream);
            }
        }
        return Version.unknownVersion();
    }

    public static Version parseVersion(String str, String str2, String str3) {
        String str4 = null;
        if (str != null) {
            String trim = str.trim();
            if (trim.length() > 0) {
                String[] split = V_SEP.split(trim);
                int parseVersionPart = parseVersionPart(split[0]);
                int parseVersionPart2 = split.length > 1 ? parseVersionPart(split[1]) : 0;
                int parseVersionPart3 = split.length > 2 ? parseVersionPart(split[2]) : 0;
                if (split.length > 3) {
                    str4 = split[3];
                }
                return new Version(parseVersionPart, parseVersionPart2, parseVersionPart3, str4, str2, str3);
            }
        }
        return null;
    }

    protected static int parseVersionPart(String str) {
        int length = str.length();
        int i = 0;
        for (int i2 = 0; i2 < length; i2++) {
            char charAt = str.charAt(i2);
            if (charAt > '9' || charAt < '0') {
                break;
            }
            i = (i * 10) + (charAt - '0');
        }
        return i;
    }

    private static final void _close(Closeable closeable) {
        try {
            closeable.close();
        } catch (IOException unused) {
        }
    }

    public static final void throwInternal() {
        throw new RuntimeException("Internal error: this code path should never get executed");
    }
}
