package com.devops.app;

import org.apache.commons.lang3.StringUtils;
import com.google.gson.Gson;
import java.util.HashMap;
import java.util.Map;

public class App {
    public static void main(String[] args) {
        System.out.println("=== DevOps Build Automation Project ===\n");
        
        // StringUtils example
        String message = "  hello, devops engineer!  ";
        String processed = StringUtils.capitalize(StringUtils.trim(message));
        System.out.println("StringUtils: " + processed);
        
        // Gson example (JSON)
        Gson gson = new Gson();
        Map<String, String> data = new HashMap<>();
        data.put("status", "success");
        data.put("message", "Maven build automation working!");
        data.put("timestamp", java.time.Instant.now().toString());
        
        String json = gson.toJson(data);
        System.out.println("\nGson JSON Output:");
        System.out.println(json);
        
        // Parse JSON back
        Map parsed = gson.fromJson(json, Map.class);
        System.out.println("\nParsed status: " + parsed.get("status"));
    }
}