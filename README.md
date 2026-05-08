# 🚀 Online Job Portal

Welcome to the **Online Job Portal**! This is a beginner-friendly Java web application built using JSP and Servlets. 
This guide will walk you through exactly how to set up the project on your own computer, even if you are totally new to Java web development!

---

## 🌟 What is this project?
The Online Job Portal allows:
- **Administrators** to post new job listings, edit them, and manage the platform.
- **Users (Job Seekers)** to create an account, view all available jobs, and manage their profiles.

It uses:
- **Frontend:** HTML, CSS, Bootstrap, and JSP (JavaServer Pages)
- **Backend:** Java Servlets
- **Database:** MySQL

---

## 🛠️ What do you need to run this? (Requirements)
Don't worry if you don't have these yet. Here is what you need installed:

1. **XAMPP**: This will provide us with the MySQL Database. ([Download here](https://www.apachefriends.org/index.html))
2. **Java JDK 8 or higher**: The core programming language. ([Download here](https://www.oracle.com/java/technologies/downloads/))
3. **Apache Tomcat Server (Version 8.5 or 9.0)**: This is the server that runs our Java website. ([Download here](https://tomcat.apache.org/download-90.cgi))
4. **An IDE (Optional but Helpful)**: VS Code, Eclipse, or IntelliJ IDEA.
5. **Maven**: Tool used to download required Java packages. ([Download here](https://maven.apache.org/download.cgi))

---

## 📝 Step-by-Step Setup Guide

### Step 1: Start XAMPP & Create the Database
The project needs a database to save user accounts and job postings. 

1. Open your **XAMPP Control Panel**.
2. Click the **"Start"** button next to **Apache** and **MySQL**. (Wait for them to turn green).
3. Click the **"Admin"** button next to **MySQL**. This will open **phpMyAdmin** in your web browser (usually at `http://localhost/phpmyadmin/`).
4. On the left sidebar, click **"New"** to create a new database.
5. In the Database name field, type exactly: `job_portal` and click **Create**.

### Step 2: Create the Database Tables
Now we need to create the tables to hold our data inside `job_portal`.

1. Click on your newly created `job_portal` database on the left sidebar.
2. Click the **"SQL"** tab at the top of the screen.
3. **Copy and paste the following SQL code** into the text box and click the **"Go"** button at the bottom right:

```sql
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `qualification` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `role` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE `jobs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `category` varchar(100) NOT NULL,
  `status` varchar(45) NOT NULL,
  `location` varchar(100) NOT NULL,
  `pdate` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
);
```

### Step 3: Check your Database Password
If you are using XAMPP, the default database username is `root` and the password is *blank* (empty). 
But, if your code expects a password, we must update it!

1. Go to your project files and open: `src/main/java/com/DB/DBConnect.java`
2. Check the `DriverManager.getConnection` line.
3. Make sure the username and password match your XAMPP setup:
   - For standard XAMPP, it should look like this:
     ```java
     conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/job_portal", "root", "");
     ```

### Step 4: Build the Project
We need to download tools like the MySQL connector. Maven does this for us!

1. Open your **Terminal** or **Command Prompt**.
2. Navigate to your project folder (where the `pom.xml` file is).
3. Type the following command and hit Enter:
   ```bash
   mvn clean package
   ```
4. Wait for it to finish. You should see a **"BUILD SUCCESS"** message. This creates a `job.war` file inside the `target/` folder.

### Step 5: Run the Project on Tomcat!
Finally, let's start the application.

**If you are doing it manually (No IDE):**
1. Copy the `job.war` file from your project's `target/` folder.
2. Go to where you installed **Apache Tomcat**. Find the `webapps/` folder and paste the `job.war` file inside.
3. Go back to Tomcat's `bin/` folder.
4. Double-click `startup.bat` (if on Windows) or run `startup.sh` (if on Mac/Linux).
5. Open your web browser and go to: **[http://localhost:8080/job](http://localhost:8080/job)**

**If you are using an IDE (Like Eclipse / VS Code):**
1. Simply add your Tomcat Server to the IDE.
2. Right-click the project folder and select **"Run on Server"**.

🎉 **You are done! The Online Job Portal should now be running on your screen.**
