# Robot Framework Automation Testing Assignment

## Overview

This project contains automated UI test cases developed using **Robot Framework** and **SeleniumLibrary**. The test suite automates the core user journey of an e-commerce web application by following a modular and maintainable framework design.

The automated test scenarios include:

- Login
- Select Product
- Review Shopping Cart
- Checkout
- Complete Order
- Logout

The framework is organized to promote code reusability, readability, and long-term maintainability by separating business keywords, reusable functions, and page locators.

---

# Project Structure

```
robot-test
│
├── tests/
│   ├── login.robot
│   ├── select_product.robot
│   ├── review_cart.robot
│   ├── checkout.robot
│   ├── complete_order.robot
│   └── logout.robot
│
├── keywords/
│   ├── features/
│   │   ├── login.resource
│   │   ├── select_product.resource
│   │   ├── shopping_cart.resource
│   │   ├── checkout.resource
│   │   ├── complete_order.resource
│   │   └── logout.resource
│   │
│   ├── functions/
│   │   ├── login_function.resource
│   │   ├── select_product_function.resource
│   │   ├── shopping_cart_function.resource
│   │   ├── checkout_function.resource
│   │   ├── complete_order_function.resource
│   │   ├── logout_function.resource
│   │  
│   │
│   └── locators/
│       └── locators.resource
│
├── results/
│
├── README.md
└── requirements.txt
```

---

# Framework Design

The project follows a layered architecture to improve readability and simplify maintenance.

### tests/

Contains only test scenarios.

Each test suite focuses on a single business flow and calls reusable business keywords.

Example:

- Login
- Select Product
- Checkout

---

### keywords/features/

Contains business-level keywords.

These keywords represent user actions and business processes without exposing Selenium implementation details.

Examples:

- Login
- Add Product To Cart
- Checkout
- Complete Order

This makes the test cases easier to read and understand.

---

### keywords/functions/

Contains reusable low-level implementation keywords.

These keywords perform Selenium operations such as:

- Click Element
- Input Text
- Wait Until Element Is Visible
- Verify Element Text

Separating implementation from business logic makes future maintenance easier.

---

### keywords/locators/

All page locators are centralized in one resource file.

If the application's UI changes, only the locator file needs to be updated without modifying test cases.

This significantly improves maintainability.

---

# Prerequisites

- Python 3.9.6
- Robot Framework 7.4.2
- SeleniumLibrary 6.8.0
- Selenium 4.36.0
- Google Chrome

ChromeDriver installation is not required because Selenium Manager automatically manages the appropriate driver.

# Installation
<!-- 
1. Clone the repository.

```bash
git clone <repository-url>
cd robot-test
``` -->

2. Create and activate a virtual environment.

macOS / Linux

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Windows

```bash
python -m venv .venv
.venv\Scripts\activate
```

3. Install the required dependencies.

```bash
pip install -r requirements.txt
```
---

# Running the Tests

Run all test suites

```bash
robot -d results tests/
```

Run an individual test suite

```bash
robot -d results tests/login.robot
```

Example

```bash
robot -d results tests/select_product.robot
```

---

# Test Reports

After execution, Robot Framework automatically generates the following reports inside the **results** directory.

```
results/

├── log.html
├── report.html
└── output.xml
```

These reports provide detailed execution logs and test summaries.

---
## View Test Reports

After running the tests, Robot Framework generates the following files in the `results` directory:

- `report.html` – Test execution summary
- `log.html` – Detailed execution log
- `output.xml` – XML execution result

To open the reports in **Google Chrome** (macOS):

### Open Report

```bash
open -a "Google Chrome" results/report.html
```

### Open Log

```bash
open -a "Google Chrome" results/log.html
```

### Run the test and open the reports

```bash
robot -d results tests/ && \
open -a "Google Chrome" results/report.html && \
open -a "Google Chrome" results/log.html
```
---

# Assumptions

- The application under test is available during test execution.
- Valid test credentials are used.
- Google Chrome is installed on the test machine.
- Selenium Manager automatically downloads and manages the compatible ChromeDriver.
- The application behaves consistently across test executions.
- Test data used during execution is available and unchanged.

---

# Technologies Used

- Robot Framework 7.4.2
- SeleniumLibrary 6.8.0
- Selenium 4.36.0
- Python 3.9.6

---

# Design Considerations

This framework is designed with maintainability and scalability in mind.

Key design decisions include:

- Separation between test scenarios and implementation.
- Reusable keywords to reduce duplicated code.
- Centralized locator management.
- Business-readable test cases.
- Modular project structure for easier future expansion.

These practices make the automation framework easier to maintain when application changes occur and support long-term growth of the test suite.