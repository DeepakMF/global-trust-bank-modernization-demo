# Global Trust Bank - Customer Balance Enquiry

A simple enterprise modernization demonstration showing how a modern web application can access customer account information stored in PostgreSQL through a REST API.

This project was developed as part of the **"PostgreSQL for Mainframe Developers"** LinkedIn article series to demonstrate how traditional enterprise applications can evolve using modern technologies while preserving business functionality.

---

## Project Overview

The application allows users to search for customer account information by entering an account number.

The request flows through a modern architecture:

Customer → HTML Web Application → Flask REST API → PostgreSQL Database

The application demonstrates a common modernization pattern where business data is exposed through REST APIs instead of being accessed directly by legacy applications.

---

## Architecture

```
+--------------------+
|  HTML Web Page     |
+--------------------+
          |
          | HTTP Request
          v
+--------------------+
| Flask REST API     |
+--------------------+
          |
          |
          v
+--------------------+
| PostgreSQL         |
| CUSTOMER_ACCOUNT   |
+--------------------+
```

---

## Features

- Customer Balance Enquiry
- REST API using Flask
- PostgreSQL Database
- Responsive HTML User Interface
- JavaScript Fetch API
- Error handling for invalid account numbers

---

## Technology Stack

| Technology | Purpose |
|------------|---------|
| Python | Backend Programming |
| Flask | REST API |
| PostgreSQL | Database |
| HTML5 | User Interface |
| CSS3 | Styling |
| JavaScript | Client-side Logic |

---

## Project Structure

```
GlobalTrustBank/
│
├── app.py              # Flask REST API
├── index.html          # User Interface
├── style.css           # Styling
├── script.js           # Client-side JavaScript
├── requirements.txt    # Python Dependencies
├── database.sql        # Database Script
└── README.md
```

---

## Prerequisites

- Python 3.11 or later
- PostgreSQL
- pgAdmin (optional)
- pip

---

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/<your-username>/GlobalTrustBank.git
```

---

### 2. Install Python dependencies

```bash
pip install -r requirements.txt
```

---

### 3. Create the PostgreSQL database

Create a database named:

```
globaltrustbank
```

Execute the SQL script:

```
database.sql
```

This creates the CUSTOMER_ACCOUNT table and inserts sample customer records.

---

### 4. Configure Database Connection

Update the PostgreSQL connection details in **app.py**.

Example:

```python
host="localhost"
database="globaltrustbank"
user="postgres"
password="your_password"
```

---

### 5. Run the Flask Server

```bash
python app.py
```

The server starts on

```
http://localhost:5000
```

---

### 6. Launch the Application

Open

```
index.html
```

in your browser.

Enter an account number and click **Search**.

---

## Sample Account Numbers

| Account Number | Expected Result |
|----------------|-----------------|
| 100001 | Customer Found |
| 100002 | Customer Found |
| 999999 | Customer Not Found |

---

## Screenshots

Add screenshots of the application here.

Suggested screenshots:

- Home Page
- Successful Customer Search
- Customer Not Found
- PostgreSQL Database
- Architecture Diagram

---

## Demo Video

A short demonstration video accompanies this project and shows the complete request flow from the web application to PostgreSQL.

---

## Learning Objectives

This project demonstrates:

- Building REST APIs using Flask
- Connecting Python to PostgreSQL
- Retrieving data using SQL
- Returning JSON responses
- Consuming REST APIs with JavaScript
- Building a simple enterprise web application
- Understanding a common enterprise modernization architecture

---

## Future Enhancements

- Deposit
- Withdrawal
- Transaction History
- Authentication
- Account Validation
- Logging
- Docker Support
- COBOL Business Logic Integration
- API Documentation using Swagger

---

## About this Project

This repository accompanies the LinkedIn article series:

**PostgreSQL for Mainframe Developers**

The goal of the series is to help mainframe professionals understand PostgreSQL from a modernization perspective through practical examples and hands-on demonstrations.

---

## Author

**Deepak Kumar**

Technical Lead | Mainframe Modernization | PostgreSQL | AI for Legacy Systems

LinkedIn:
https://www.linkedin.com/in/<your-profile>

---

## License

This project is provided for learning and educational purposes.