package com.nexus.common.config;
import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public final class ApplicationConfig {
    private static final String FILE_NAME = "version.properties";
    private static final String APPLICATION_NAME = "application.name";
    private static final String APPLICATION_VERSION = "application.version";
    private static final String BUILD_DATE = "application.build.date";
    private static final String BUILD_TIME = "application.build.time";
    private static VersionVo version;

    private ApplicationConfig() {
    }
    // return version data
    public static VersionVo getVersion() {
        if (version == null) {
            version = loadVersion();
        }
        return version;
    }
    private static VersionVo loadVersion() {
        Properties properties = new Properties();
        VersionVo version = new VersionVo();
        try (InputStream inputStream = ApplicationConfig.class
                .getClassLoader()
                .getResourceAsStream(FILE_NAME)) {
            if (inputStream == null) {
                throw new IllegalStateException(FILE_NAME + " could not be found.");
            }
            properties.load(inputStream);
            version.setApplicationName(properties.getProperty(APPLICATION_NAME));
            version.setApplicationVersion(properties.getProperty(APPLICATION_VERSION));
            version.setBuildDate(properties.getProperty(BUILD_DATE));
            version.setBuildTime(properties.getProperty(BUILD_TIME));
        } catch (IOException e) {
            throw new RuntimeException("Unable to load version information.", e);
        }
        return version;
    }
}