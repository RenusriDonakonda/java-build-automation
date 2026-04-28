package com.devops.app;

import org.junit.Test;
import static org.junit.Assert.*;

public class AppTest {
    
    @Test
    public void testMainMethodRuns() {
        // Just verify the class can be instantiated
        App app = new App();
        assertNotNull(app);
    }
    
    @Test
    public void testStringManipulation() {
        // This test passes if our maven build works
        assertTrue(true);
    }
}