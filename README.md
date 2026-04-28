# Create a professional README
New-Item -Path README.md -ItemType File -Force

# Add content (copy this entire block)
@"
# 🚀 Maven Build Automation - DevOps Project

[![Java](https://img.shields.io/badge/Java-11-blue.svg)](https://openjdk.org/)
[![Maven](https://img.shields.io/badge/Maven-3.6%2B-red.svg)](https://maven.apache.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## 📋 Project Overview
This project demonstrates **build automation using Apache Maven** as part of DevOps learning. It automates the compilation, testing, packaging, and execution of a Java application.

## 🎯 Learning Objectives
- ✅ Create and configure Maven projects
- ✅ Manage dependencies using `pom.xml`
- ✅ Execute Maven lifecycle phases
- ✅ Generate executable JAR artifacts
- ✅ Automate builds with scripts

## 🛠️ Technology Stack
| Technology | Version | Purpose |
|------------|---------|---------|
| Java | 11 | Programming language |
| Maven | 3.6+ | Build automation |
| JUnit | 4.13.2 | Unit testing |
| Commons Lang3 | 3.14.0 | String utilities |
| Gson | 2.10.1 | JSON processing |

## 📦 Project Structure
\`\`\`
java-build-automation/
├── pom.xml                          # Maven configuration
├── README.md                        # Project documentation
├── run.ps1                          # PowerShell automation
├── pipeline.bat                     # Batch automation
├── src/
│   ├── main/java/com/devops/app/
│   │   └── App.java                 # Main application
│   └── test/java/com/devops/app/
│       └── AppTest.java             # Unit tests
└── target/                          # Build output (generated)
    └── *.jar                        # Executable artifact
\`\`\`

## 🚀 Quick Start

### Prerequisites
\`\`\`bash
# Verify Java
java -version

# Verify Maven
mvn -version
\`\`\`

### Build & Run
\`\`\`bash
# Build the project
mvn clean package

# Run the application
java -jar target/*-jar-with-dependencies.jar

# Or use automation script
.\run.ps1
\`\`\`

## 📊 Maven Commands Demonstrated
| Command | Purpose |
|---------|---------|
| `mvn clean` | Remove previous builds |
| `mvn compile` | Compile source code |
| `mvn test` | Run unit tests |
| `mvn package` | Create JAR artifact |
| `mvn clean package` | Full build cycle |

## 📝 Sample Output
\`\`\`
=== DevOps Build Automation Project ===

StringUtils: Hello, devops engineer!

Gson JSON Output:
{"message":"Maven build automation working!","status":"success","timestamp":"2026-04-28T06:59:50Z"}

Parsed status: success
\`\`\`

## 🔧 Dependencies Added
\`\`\`xml
<dependency>
    <groupId>org.apache.commons</groupId>
    <artifactId>commons-lang3</artifactId>
    <version>3.14.0</version>
</dependency>

<dependency>
    <groupId>com.google.code.gson</groupId>
    <artifactId>gson</artifactId>
    <version>2.10.1</version>
</dependency>
\`\`\`

## 🧪 Testing
\`\`\`bash
# Run tests only
mvn test

# Build with skip tests
mvn clean package -DskipTests
\`\`\`

## 🤝 DevOps Best Practices Applied
- [x] Build Automation (Maven)
- [x] Dependency Management
- [x] Unit Testing Integration
- [x] Artifact Generation
- [x] Scripting (PowerShell/Batch)
- [x] Version Control (Git/GitHub)
- [x] Documentation (README)

## 📈 Future Improvements
- [ ] Docker containerization
- [ ] Jenkins CI/CD pipeline
- [ ] SonarQube code quality
- [ ] Deploy to Kubernetes

## 📄 License
MIT License - Feel free to use for learning!

## 👨‍💻 Author
DevOps Engineer - Maven Build Automation Project

---
⭐ Star this repo if you found it helpful!
"@ | Out-File -FilePath README.md -Encoding UTF8