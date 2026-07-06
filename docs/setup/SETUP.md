# Nexus Setup Guide

This document contains the steps required to configure a development environment for the Nexus project and any future Jakarta EE projects created from this template.

Its purpose is to provide a repeatable setup process, document configuration decisions, and record solutions to problems encountered during development.

---

# Table of Contents

1. Development Environment
2. Software Requirements
3. Git & GitHub Setup
4. IntelliJ IDEA Configuration
5. Project Configuration
6. Build & Deployment
7. Verification Checklist
8. Common Problems & Solutions
9. Best Practices
10. Future Documentation

---

# 1. Development Environment

Current development environment:

* IntelliJ IDEA Ultimate
* Git for Windows
* GitHub
* Windows OpenSSH Authentication Agent
* Java Development Kit (JDK)
* Payara Server *(version to be documented)*
* MySQL Workbench *(version to be documented)*

---

# 2. Software Requirements

Document the versions used by the project.

| Software               | Version |
| ---------------------- | ------- |
| Java                   | TBD     |
| IntelliJ IDEA Ultimate | TBD     |
| Payara Server          | TBD     |
| Git                    | TBD     |
| MySQL Workbench        | TBD     |

---

# 3. Git & GitHub Setup

## Install Git

Install the latest version of Git for Windows.

Verify installation:

```bash
git --version
```

---

## Generate an SSH Key

Generate an SSH key and add the public key to GitHub.

Verify authentication:

```bash
ssh -T git@github.com
```

Expected output:

```text
Hi <GitHub Username>! You've successfully authenticated, but GitHub does not provide shell access.
```

---

## Configure Git to Use Windows OpenSSH

Configure Git to use the Windows OpenSSH client.

```powershell
git config --global core.sshCommand "C:/Windows/System32/OpenSSH/ssh.exe"
```

Verify:

```powershell
git config --global --get core.sshCommand
```

Expected:

```text
C:/Windows/System32/OpenSSH/ssh.exe
```

---

# 4. IntelliJ IDEA Configuration

## Git Executable

Settings → Version Control → Git

Use:

```text
C:\Program Files\Git\cmd\git.exe
```

---

## Terminal

Settings → Tools → Terminal

Configure Git Bash as the default terminal.

---

## Resources Folder

Project resources should be stored in:

```text
src/main/resources
```

Mark the directory as:

```text
Resources Root
```

Right-click:

```text
src/main/resources
```

Select:

```text
Mark Directory As → Resources Root
```

This allows IntelliJ to copy resource files into the module output during compilation.

---

# 5. Project Configuration

## Standard Project Structure

```text
src
└── main
    ├── java
    ├── resources
    └── webapp
```

---

## Resource Files

Store application configuration files here:

* version.properties
* application.properties
* database.properties
* mail.properties
* notification.properties

---

## Compiler Output

Project compiler output:

```text
<Project>/out
```

Module output:

```text
<Project>/out/production/<ModuleName>
```

These are IntelliJ defaults and should normally not be modified.

---

# 6. Build & Deployment

## Resource Verification

After building the project, verify resources exist in:

```text
out/production/<ModuleName>
```

After deployment, verify resources exist in:

```text
WEB-INF/classes
```

---

## Deployment

Deploy the exploded WAR to the configured Payara server.

Deployment instructions will be expanded as the project evolves.

---

# 7. Verification Checklist

Before troubleshooting application code, verify:

* Java compiles successfully.
* Server starts successfully.
* Application deploys successfully.
* Git Push succeeds.
* Resource files are copied to module output.
* Resource files exist in `WEB-INF/classes`.
* Version information loads successfully.
* Home page loads successfully.

---

# 8. Common Problems & Solutions

## IntelliJ Push Fails

### Symptoms

* Git Bash pushes successfully.
* IntelliJ Push fails with:

```text
git@github.com: Permission denied (publickey)
fatal: Could not read from remote repository.
```

### Cause

Git was using an SSH client that was not communicate with the Windows OpenSSH Authentication Agent.

### Solution

Configure Git to use Windows OpenSSH.

```powershell
git config --global core.sshCommand "C:/Windows/System32/OpenSSH/ssh.exe"
```

---

## Resource File Cannot Be Found

### Symptoms

Example:

```text
version.properties could not be found
```

### Checklist

* Verify the file exists in `src/main/resources`.
* Verify `src/main/resources` is marked as a Resources Root.
* Rebuild the project.
* Verify the resource is copied into `out/production/<ModuleName>`.
* Verify the deployed application contains the resource in `WEB-INF/classes`.

---

# 9. Best Practices

* Keep environment configuration under source control whenever possible.
* Document every significant environment issue after it has been solved.
* Verify one assumption at a time when debugging.
* Avoid changing multiple configuration settings simultaneously.
* Rebuild the project after changing project structure or resource configuration.

---

# 10. Future Documentation

Items to document as Nexus evolves:

* Payara installation
* MySQL configuration
* Logging framework (SLF4J / Logback)
* Maven migration
* IntelliJ plugins
* Deployment workflow
* Database initialization
* CI/CD pipeline
* Release/versioning process
* Security configuration
* Application properties
* Notification configuration
