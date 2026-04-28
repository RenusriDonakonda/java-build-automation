# Create README.md
@"
# DevOps Project 3: Maven Build Automation

## Project Overview
Automated Java application build using Apache Maven with dependency management.

## Technologies Used
- Java 11
- Apache Maven 3.6+
- Dependencies: Commons Lang3, Gson, JUnit

## How to Build
\`\`\`bash
mvn clean package
\`\`\`

## How to Run
\`\`\`bash
java -jar target/*-jar-with-dependencies.jar
\`\`\`

## Build Pipeline
1. Clean → Compile → Test → Package → Run

## Sample Output
\`\`\`
=== DevOps Build Automation Project ===
StringUtils: Hello, devops engineer!
Gson JSON Output: {"status":"success",...}
\`\`\`

## Author
DevOps Intern - Maven Automation Project
"@ | Out-File -FilePath README.md -Encoding UTF8