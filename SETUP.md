# Nexus Setup Guide

This document contains the steps required to configure a development environment for the Nexus project and any future Jakarta EE projects created from this template.

As new tools, libraries, and troubleshooting steps are discovered, this document should be updated.

---

# 1. Development Environment

Current development environment:

* IntelliJ IDEA Ultimate
* Git for Windows
* GitHub
* Windows OpenSSH Authentication Agent
* Java Development Kit (JDK)
* Payara Server (to be documented)
* MySQL Workbench (to be documented)

---

# 2. Git & GitHub Setup

## Install Git

Install the latest version of Git for Windows.

Verify installation:

```bash
git --version
```

---

## Generate an SSH Key

Generate a GitHub SSH key and add the public key to your GitHub account.

Verify authentication:

```bash
ssh -T git@github.com
```

Expected result:

```
Hi <GitHub Username>! You've successfully authenticated, but GitHub does not provide shell access.
```

---

## Configure Git to Use Windows OpenSSH

To ensure IntelliJ and Git use the Windows OpenSSH client instead of the Git Bash SSH client:

```powershell
git config --global core.sshCommand "C:/Windows/System32/OpenSSH/ssh.exe"
```

Verify:

```powershell
git config --global --get core.sshCommand
```

Expected output:

```
C:/Windows/System32/OpenSSH/ssh.exe
```

---

# 3. IntelliJ IDEA Setup

## Git Executable

Settings → Version Control → Git

Use:

```
C:\Program Files\Git\cmd\git.exe
```

---

## Terminal

Settings → Tools → Terminal

Configure the terminal to use Git Bash instead of PowerShell for Git-related work.

---

# 4. Common Problems & Solutions

## IntelliJ Push Fails

### Symptoms

* Git Bash can push successfully.
* IntelliJ Push fails with:

```
git@github.com: Permission denied (publickey)
fatal: Could not read from remote repository.
```

### Cause

Git was using an SSH client that was not communicating with the correct SSH agent containing the GitHub private key.

### Solution

Configure Git to use Windows OpenSSH:

```powershell
git config --global core.sshCommand "C:/Windows/System32/OpenSSH/ssh.exe"
```

Verify:

```bash
ssh -T git@github.com
git push
```

Then verify that IntelliJ's **Push** action succeeds.

---

# 5. Future Documentation

Add documentation for:

* Java installation and version
* Payara installation
* MySQL configuration
* Maven setup
* IntelliJ plugins
* Project creation workflow
* Deployment process
* Database initialization
* Known issues and troubleshooting
