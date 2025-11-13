package com.stardewvalley.web;

import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Instant;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@RestController
@RequestMapping("/api/wiki")
public class WikiProxyController {

    private static final String REMOTE_API = "https://stardewvalleywiki.com/api.php";
    private static final long TTL_MILLIS = 10 * 60 * 1000; // 10 分钟
    private final HttpClient http = HttpClient.newBuilder().build();
    private final Map<String, CacheEntry> cache = new ConcurrentHashMap<>();

    @GetMapping(value = "/categorymembers", produces = MediaType.APPLICATION_JSON_VALUE)
    public String categoryMembers(@RequestParam("cmtitle") String cmtitle,
                                  @RequestParam(value = "cmlimit", defaultValue = "100") String cmlimit) throws Exception {
        String key = "cm:" + cmtitle + ":" + cmlimit;
        String url = REMOTE_API + "?action=query&format=json&list=categorymembers&cmtitle=" + encode(cmtitle) + "&cmlimit=" + encode(cmlimit) + "&origin=*";
        return getOrFetch(key, url);
    }

    @GetMapping(value = "/extract", produces = MediaType.APPLICATION_JSON_VALUE)
    public String extract(@RequestParam("pageid") String pageid) throws Exception {
        String key = "ex:" + pageid;
        String url = REMOTE_API + "?action=query&format=json&prop=extracts&exintro=1&explaintext=1&pageids=" + encode(pageid) + "&origin=*";
        return getOrFetch(key, url);
    }

    private String getOrFetch(String key, String url) throws Exception {
        CacheEntry entry = cache.get(key);
        long now = Instant.now().toEpochMilli();
        if (entry != null && (now - entry.ts) < TTL_MILLIS) {
            return entry.body;
        }
        HttpRequest req = HttpRequest.newBuilder(URI.create(url)).header("User-Agent", "StardewValleyHelper/1.0").GET().build();
        HttpResponse<String> resp = http.send(req, HttpResponse.BodyHandlers.ofString());
        String body = resp.body();
        cache.put(key, new CacheEntry(body, now));
        return body;
    }

    private String encode(String s) {
        return java.net.URLEncoder.encode(s, java.nio.charset.StandardCharsets.UTF_8);
    }

    private static class CacheEntry {
        final String body; final long ts;
        CacheEntry(String b, long t) { this.body = b; this.ts = t; }
    }
}

