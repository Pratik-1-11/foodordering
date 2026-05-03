package com.foodorder;

import org.eclipse.jetty.server.Server;
import org.eclipse.jetty.servlet.ServletContextHandler;
import org.eclipse.jetty.servlet.ServletHolder;
import org.eclipse.jetty.webapp.WebAppContext;
import org.eclipse.jetty.server.nio.SelectChannelConnector;

import jakarta.servlet.http.HttpServlet;

/**
 * Main class to start the embedded Jetty server
 * for the Online Food Ordering System
 */
public class Main {
    
    private static final int DEFAULT_PORT = Integer.parseInt(System.getenv().getOrDefault("PORT", "8080"));
    private static final String CONTEXT_PATH = System.getenv().getOrDefault("CONTEXT_PATH", "/");
    
    private Server server;
    
    public static void main(String[] args) throws Exception {
        Main main = new Main();
        main.start();
    }
    
    public void start() throws Exception {
        System.out.println("═══════════════════════════════════════════════════");
        System.out.println("   🍕 Online Food Ordering System Starting...");
        System.out.println("═══════════════════════════════════════════════════");
        
        // Create Jetty server
        server = new Server(DEFAULT_PORT);
        
        // Configure connector for better performance
        SelectChannelConnector connector = new SelectChannelConnector();
        connector.setPort(DEFAULT_PORT);
        connector.setMaxConnections(256);
        server.addConnector(connector);
        
        // Create webapp context
        WebAppContext webapp = new WebAppContext();
        
        // Set the webapp root directory
        String webappRoot = System.getProperty("webapp.root", 
            getClass().getResource("/webapp").toExternalForm());
        
        // For development, use current directory structure
        webapp.setResourceBase("src/main/webapp");
        webapp.setContextPath(CONTEXT_PATH);
        
        // Set descriptor locations
        webapp.setDescriptor("src/main/webapp/WEB-INF/web.xml");
        
        // Set JSP servlet
        ServletHolder jspServlet = new ServletHolder("jsp", org.apache.jasper.servlet.JspServlet.class);
        jspServlet.setInitParameter("fork", "false");
        jspServlet.setInitParameter("xpoweredBy", "false");
        webapp.addServlet(jspServlet, "*.jsp");
        webapp.addServlet(jspServlet, "*.jspf");
        
        // Add default servlet for static content
        ServletHolder defaultServlet = new ServletHolder("default", 
            org.eclipse.jetty.servlet.DefaultServlet.class);
        defaultServlet.setInitParameter("useFileMappedView", "true");
        defaultServlet.setInitParameter("dirAllowed", "true");
        webapp.addServlet(defaultServlet, "/");
        
        server.setHandler(webapp);
        
        // Add shutdown hook
        Runtime.getRuntime().addShutdownHook(new Thread(() -> {
            System.out.println("\n🛑 Shutting down server...");
            try {
                server.stop();
                server.join();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }));
        
        // Start server
        server.start();
        
        System.out.println("✅ Server started successfully!");
        System.out.println("🌐 Visit: http://localhost:" + DEFAULT_PORT + CONTEXT_PATH);
        System.out.println("📋 Press Ctrl+C to stop the server");
        System.out.println("═══════════════════════════════════════════════════");
        
        server.join();
    }
    
    public void stop() throws Exception {
        if (server != null && server.isRunning()) {
            server.stop();
        }
    }
}