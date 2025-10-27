@echo off
cd springapp
echo Downloading Maven wrapper...
powershell -Command "Invoke-WebRequest -Uri 'https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.1.0/maven-wrapper-3.1.0.jar' -OutFile '.mvn/wrapper/maven-wrapper.jar'"
echo Starting Spring Boot application...
java -Dmaven.multiModuleProjectDirectory=%CD% -jar .mvn/wrapper/maven-wrapper.jar org.apache.maven.wrapper.MavenWrapperMain spring-boot:run
pause