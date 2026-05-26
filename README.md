# FunFit Pro: A Premium Gym Management Ecosystem

FunFit Pro is a high-fidelity, full-stack enterprise web application designed to streamline the operations of modern fitness centers. Developed as an upgrade from a basic Java EE prototype, the platform delivers an optimal combination of operational utility—such as dynamic training batch scheduling and real-time member roster management—and a high-performance visual experience. 

---

## 🌟 Key Features

- **High-Performance UI/UX**: Features a custom dark-themed dashboard incorporating a high-contrast palette of Deep Navy (`#051424`) and Electric Orange (`#FF6B2B`) for a sleek, modern aesthetic.
- **Roster & Batch Scheduling**: Enables gym administrators to assign participants to specific workout slots and monitor daily capacities.
- **Dynamic Servlets & JSPs**: Connects client-side actions to a robust Jakarta EE backend, rendering updated data dynamically from a database rather than serving static templates.
- **Quick Action Panels**: Integrated form overlays on the lists allow administrators to add new batches or register participants in seconds.
- **Fully Responsive**: Built with clean, modern layout structures to ensure compatibility across desktop, tablet, and mobile screens.

---

## 🛠️ Technology Stack

- **Backend**: Jakarta EE Servlets (Servlet API 5.0, JSP API 3.0)
- **Database**: MySQL 8.0 Database
- **Web Server**: Apache Tomcat 10.1.x
- **Build Automation**: Apache Maven
- **Frontend Styling**: Modern CSS with utility integrations (Tailwind via CDN), custom fonts (Inter, Lexend), and micro-animations.

---

## 📂 Project Architecture

```text
Funfit/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/funfit/
│   │   │       ├── dao/          # Database Access Objects (BatchDAO, ParticipantDAO)
│   │   │       ├── model/        # Entities (Batch, Participant)
│   │   │       ├── servlet/      # Web Controllers (BatchServlet, ParticipantServlet)
│   │   │       └── util/         # Helper classes (DBConnection)
│   │   └── webapp/               # Web resources, JSPs (add-participant, list-batches, index.html)
├── database/                     # SQL schema definition files
├── pom.xml                       # Maven dependency manager config
└── README.md                     # Project documentation
```

---

## 💾 Database Configuration

The application persists data using a MySQL schema named `funfit_db`. 

### Schema Initialization
```sql
CREATE DATABASE IF NOT EXISTS funfit_db;
USE funfit_db;

CREATE TABLE IF NOT EXISTS batches (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    time VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS participants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    batch_id INT,
    FOREIGN KEY (batch_id) REFERENCES batches(id) ON DELETE SET NULL
);
```

To initialize your database, feed the `database/schema.sql` file into your local MySQL CLI client:
```bash
mysql -u root -p < database/schema.sql
```

---

## 🚀 Setup & Installation

### Prerequisites
1. **Java JDK 11 or higher** (JDK 17/21/24 recommended)
2. **Apache Maven**
3. **MySQL Server 8.0**
4. **Apache Tomcat 10.1.x**

### Step-by-Step Run Guide

1. **Database Connection Setup**:
   Configure the database credentials in `src/main/java/com/funfit/util/DBConnection.java`:
   ```java
   private static final String URL = "jdbc:mysql://localhost:3306/funfit_db";
   private static final String USER = "root";
   private static final String PASSWORD = "YOUR_PASSWORD"; // Update this with your local MySQL password
   ```

2. **Build the WAR package**:
   Compile the source code and generate the web archive using Maven:
   ```bash
   mvn clean package
   ```

3. **Deploy to Apache Tomcat**:
   - Copy the generated `Funfit.war` file from the `target/` directory to the `webapps/` folder of your Tomcat installation.
   - Alternatively, copy the contents of `src/main/webapp/` and the compiled classes from `target/classes/` into Tomcat's `webapps/ROOT/` folder.

4. **Start Apache Tomcat**:
   Execute Tomcat's startup script:
   - **Windows**: `bin\startup.bat`
   - **Linux/macOS**: `bin/startup.sh`

5. **Access the Dashboard**:
   Open your browser and navigate to:
   `http://localhost:8080/index.html`

---

## 📝 Remarks
For security and best practices, transition hardcoded database credentials in `DBConnection.java` to environment variables or define a JNDI DataSource within Tomcat's `context.xml`. If any issues occur, consult `logs/catalina.out` for detailed application stack traces.
