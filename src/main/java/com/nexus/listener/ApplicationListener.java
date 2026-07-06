package com.nexus.listener;

import com.nexus.common.config.ApplicationConfig;
import com.nexus.common.config.VersionVo;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class ApplicationListener implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        VersionVo version = ApplicationConfig.getVersion();
        sce.getServletContext().setAttribute("version", version);
    }
}
