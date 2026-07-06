/******************************************************************************
 * Project : Nexus
 * Class   : VersionVo
 * Package : com.nexus.vo
 *
 * Purpose :
 * Stores application version information loaded from version.properties.
 *
 * Author  : John Messmer
 *
 * Created :
 * 20260704 2245 ET
 ******************************************************************************/
package com.nexus.common.config;
public class VersionVo {
    private String applicationName = "";
    private String applicationVersion = "";
    private String buildDate = "";
    private String buildTime = "";

    public String getApplicationName() {
        return applicationName;
    }
    public void setApplicationName(String applicationName) {
        this.applicationName = applicationName;
    }
    public String getApplicationVersion() {
        return applicationVersion;
    }
    public void setApplicationVersion(String applicationVersion) {
        this.applicationVersion = applicationVersion;
    }
    public String getBuildDate() {
        return buildDate;
    }
    public void setBuildDate(String buildDate) {
        this.buildDate = buildDate;
    }
    public String getBuildTime() {
        return buildTime;
    }
    public void setBuildTime(String buildTime) {
        this.buildTime = buildTime;
    }
}
