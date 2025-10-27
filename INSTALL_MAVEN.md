# Install Maven on Windows

## Option 1: Using Chocolatey (Recommended)
1. Open PowerShell as Administrator
2. Install Chocolatey if not installed:
   ```
   Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
   ```
3. Install Maven:
   ```
   choco install maven
   ```
4. Restart your command prompt

## Option 2: Manual Installation
1. Download Maven from: https://maven.apache.org/download.cgi
2. Extract to `C:\Program Files\Apache\maven`
3. Add to System PATH:
   - Open System Properties → Environment Variables
   - Add `C:\Program Files\Apache\maven\bin` to PATH
   - Add `MAVEN_HOME` = `C:\Program Files\Apache\maven`
4. Restart command prompt

## Option 3: Use Maven Wrapper (No Installation Required)
Run the backend using the Maven wrapper instead:

```bash
cd backend
./mvnw spring-boot:run
```

## Verify Installation
```bash
mvn --version
```