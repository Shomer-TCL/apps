package com.shomer.test;

import java.io.*;
import java.net.*;
import java.lang.reflect.*;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.atomic.AtomicReference;

/** Runs in an offline AOSP guest against the actual rebuilt APK's classes. */
public final class TransportSmoke {
    static final String BASE = "com.brochos.jstream.streamer.";
    static void ensure(boolean ok, String msg) { if (!ok) throw new AssertionError(msg); }
    static void headers(Socket s, String target, int port) throws Exception {
        s.setSoTimeout(3000);
        BufferedReader r = new BufferedReader(new InputStreamReader(s.getInputStream(), StandardCharsets.US_ASCII));
        ensure(("GET " + target + " HTTP/1.0").equals(r.readLine()), "request target or protocol");
        boolean host = false; String line;
        while ((line = r.readLine()) != null && !line.isEmpty()) {
            if (line.equalsIgnoreCase("Host: 127.0.0.1:" + port)) host = true;
        }
        ensure(host, "non-default port missing from Host");
    }
    static void send(Socket s, String response) throws Exception {
        s.getOutputStream().write(response.getBytes(StandardCharsets.US_ASCII));
        s.getOutputStream().flush();
    }
    static void join(Thread t, AtomicReference<Throwable> failure) throws Exception {
        t.join(5000);
        ensure(!t.isAlive(), "test server did not stop");
        if (failure.get() != null) throw new AssertionError("synthetic server", failure.get());
    }
    static void expectRejected(Method m, URL base, String to) throws Exception {
        try {
            m.invoke(null, base, to);
            throw new AssertionError("forbidden alternate protocol accepted");
        } catch (InvocationTargetException e) {
            ensure(e.getCause() instanceof ProtocolException, "unexpected rejection: " + e.getCause());
        }
    }
    public static void main(String[] args) throws Exception {
        URL.setURLStreamHandlerFactory(protocol -> {
            if (!"icy".equals(protocol)) return null;
            try { return (URLStreamHandler)Class.forName(BASE + "e").getConstructor().newInstance(); }
            catch (Exception e) { throw new RuntimeException(e); }
        });
        // Use the exact player factory, then exact core redirect loop and connection class.
        Class<?> player = Class.forName(BASE + "a");
        Method create = player.getDeclaredMethod("shomerTransport");
        create.setAccessible(true);
        Object transport = create.invoke(null);
        Class<?> specClass = Class.forName("com.google.android.a.e.d");
        Class<?> uriClass = Class.forName("android.net.Uri");
        Method parse = uriClass.getMethod("parse", String.class);
        Constructor<?> specCtor = specClass.getConstructor(uriClass, long.class, long.class, String.class);
        Method open = transport.getClass().getDeclaredMethod("b", specClass);
        open.setAccessible(true);
        Method redirect = transport.getClass().getDeclaredMethod("a", URL.class, String.class);
        redirect.setAccessible(true);
        AtomicReference<Throwable> failure = new AtomicReference<>();
        try (ServerSocket server = new ServerSocket(0, 4, InetAddress.getByName("127.0.0.1"))) {
            server.setSoTimeout(4000);
            final int port = server.getLocalPort();
            Thread t = new Thread(() -> {
                try {
                    try (Socket s = server.accept()) {
                        headers(s, "/?initial=1", port);
                        send(s, "ICY 302 Redirect\r\nlOcAtIoN: /live?synthetic=42\r\nContent-Length: 0\r\n\r\n");
                    }
                    try (Socket s = server.accept()) {
                        headers(s, "/live?synthetic=42", port);
                        send(s, "ICY 200 OK\r\ncOnTeNt-TyPe: application/octet-stream\r\nContent-Length: 3\r\n\r\nOK!");
                    }
                } catch (Throwable e) { failure.set(e); }
            }, "local-headers");
            t.start();
            URL base = new URL("icy://127.0.0.1:" + port + "/?initial=1");
            Object ds = specCtor.newInstance(parse.invoke(null, base.toString()), 0L, -1L, null);
            HttpURLConnection conn = (HttpURLConnection)open.invoke(transport, ds);
            try {
                ensure(conn.getResponseCode() == 200, "relative redirect did not reach synthetic 200");
                ensure("application/octet-stream".equals(conn.getHeaderField("Content-Type")), "case-insensitive header lookup failed");
                InputStream in = conn.getInputStream();
                ensure(in.read() == 'O' && in.read() == 'K' && in.read() == '!', "synthetic bytes mismatch");
            } finally { conn.disconnect(); }
            join(t, failure);
            URL secure = (URL)redirect.invoke(null, base, "https://127.0.0.1:" + port + "/live");
            ensure("https".equals(secure.getProtocol()), "HTTP to HTTPS redirect");
            expectRejected(redirect, secure, "http://127.0.0.1:" + port + "/downgrade");
            expectRejected(redirect, base, "file:///synthetic");
            expectRejected(redirect, base, "icy://127.0.0.1:" + (port == 65535 ? port-1 : port+1) + "/cross-port");
        }
        failure.set(null);
        try (ServerSocket server = new ServerSocket(0, 1, InetAddress.getByName("127.0.0.1"))) {
            server.setSoTimeout(4000); int port = server.getLocalPort();
            Thread t = new Thread(() -> {
                try (Socket s = server.accept()) {
                    headers(s, "/wait", port);
                    Thread.sleep(800);
                } catch (Throwable e) { failure.set(e); }
            }, "local-stall");
            t.start();
            HttpURLConnection conn = (HttpURLConnection)new URL("icy://127.0.0.1:" + port + "/wait").openConnection();
            conn.setConnectTimeout(1500); conn.setReadTimeout(150);
            try {
                conn.connect();
                throw new AssertionError("legacy read did not time out");
            } catch (SocketTimeoutException expected) {
                // A failed endpoint must return from header reads instead of spinning.
            } finally { conn.disconnect(); }
            join(t, failure);
        }
        System.out.println("PASS: actual APK transport preserves host port and query, follows safe case-insensitive redirects, and times out stalled synthetic sockets.");
    }
}
