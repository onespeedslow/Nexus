# Release Notes

---

## Version 0.1.0

**Release Date:** July 11, 2026

### Overview

This release establishes the foundation of the Nexus enterprise application platform. The project architecture has been redesigned to support modular development, enterprise best practices, and long-term scalability.

### Added

* Initial application architecture and documentation structure.
* Feature-based package organization.
* Shared `common` package for application-wide components.
* Dashboard module.
* Administration module structure.
* Users module structure.
* Protected JSP architecture using `WEB-INF`.
* Shared JSP components (`common`) for reusable page elements.
* Error page structure.
* Dashboard servlet as the application's entry point.
* Application documentation, roadmap, standards, and setup directories.
* Application version management using `version.properties`.
* Log4j2 logging framework.
* Upgraded the project to JDK 21.
* GitHub SSH workflow documentation.

### Changed

* Refactored Java packages from a layer-first design to a feature-first design.
* Reorganized JSP files into module-specific directories.
* Renamed the shared JSP directory from `includes` to `common`.
* Replaced the previous application entry point with `DashboardServlet`.
* Centralized application version initialization through `ApplicationListener` using `version.properties`.
* Moved `VersionVo` into the application configuration package.
* Reorganized project documentation into dedicated folders for architecture, specifications, standards, setup, roadmap, and releases.

### Removed

* Legacy `index.jsp` entry point.
* Legacy servlet package structure.
* Standalone `version.jsp` page.

### Current Status

Nexus now provides:

* Working enterprise project structure.
* Servlet-based MVC architecture.
* Modular feature organization.
* Shared application components.
* Protected JSP views.
* Bootstrap 5 integration.
* Clean foundation for future development.

### Planned for Version 0.2.0

* MySQL integration.
* Database schema.
* DAO framework.
* Initial data access layer.
* First business module.