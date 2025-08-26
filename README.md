# Automation Project - Robot Framework

## 📋 Description

This project implements test automation using Robot Framework to demonstrate user management functionalities on the OrangeHRM platform. The project was developed as part of my studies in automation frameworks.

## 🎯 Functionalities

The project includes three main test scenarios:

1. **User Creation**: Performs login on the platform and adds a new user
2. **User Editing**: Performs login on the platform and edits an existing user
3. **User Deletion**: Performs login on the platform and deletes a user

## 🛠️ Technologies Used

- **Robot Framework**: Test automation framework
- **Browser Library**: Web automation library with Playwright
- **FakerLibrary**: Random data generation for tests

## 📁 Project Structure

```
project-robot-framework/
├── script_test.robot          # Main file with test scenarios
└── README.md             # Project documentation
```

## 🚀 How to Execute

### Prerequisites

1. **Python 3.7+** installed
2. **Python configured in environment variables** - Make sure Python is added to your system's PATH
3. **Robot Framework** and its dependencies

### Installing Dependencies

```bash
pip install robotframework
pip install robotframework-browser
pip install robotframework-faker
```

### Verifying Python Environment Variables

Before running the tests, make sure Python is properly configured in your environment variables:

**Windows (OS used for development):**
1. Open Command Prompt or PowerShell
2. Run: `python --version`
3. If you get an error, add Python to your PATH:
   - Go to System Properties > Environment Variables
   - Add Python installation directory to PATH (e.g., `C:\Python39\` and `C:\Python39\Scripts\`)


### Running Tests

To run all tests:

```bash
python -m robot script_test.robot
```

To run a specific test:

```bash
python -m robot -t "Add new user" script_test.robot
python -m robot -t "Edit user" script_test.robot
python -m robot -t "Delete user" script_test.robot
```


## 📊 Reports

After execution, the following reports are generated:

- **log.html**: Detailed report with execution logs
- **report.html**: Summary report of results
- **output.xml**: Detailed results in XML format
- **playwright-log.txt**: Detailed logs from the Playwright automation engine
- **browser/**: Directory containing browser traces and debugging information (may be empty depending on configuration)


## 🔧 Configurations

### Configuration Variables

```robot
${BROWSER}        chromium
${HEADLESS}       false
${SCREEN_WIDTH}   1920
${SCREEN_HEIGHT}  1080
${BASE_URL}       https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
```

### Test Credentials

- **Username**: Admin
- **Password**: admin123

*These are the credentials provided by the platform.*

## 🧪 Test Scenarios

### 1. User Creation
- Perform login on the platform
- Access the Admin/User Management section
- Generate random credentials using Faker
- Add a new user
- Verify if the user was created successfully

### 2. User Editing
- Perform login on the platform
- Create a new user
- Search for the created user
- Edit the username by adding "_edited"
- Verify if the editing was performed successfully

### 3. User Deletion
- Perform login on the platform
- Create a new user
- Search for the created user
- Delete the user
- Verify if the deletion was performed successfully

## 🔍 Main Keywords

- `Open Browser To Login Page`: Opens the browser and navigates to the login page
- `Input Credentials And Submit`: Inserts credentials and submits the form
- `Generate faker credentials`: Generates random credentials for new users
- `Add new user`: Add new user to the system
- `Edit user`: Edit existing user
- `Delete user`: Remove user from the system
- `Check user exists`: Verify if a user exists in the listing
- `Check user deleted`: Verify if a user was removed from the listing

## 📝 Technical Notes

- The project uses **Playwright** as the automation engine
- **FakerLibrary** is used to generate random data
- Implements visibility checks for elements
- Includes handling for dynamic interface elements
- Uses CSS selectors for element location
- Implements proper wait strategies for element states
- Includes validation of success messages after operations
- Includes validation of the performed action by checking the updated user list

## 🤝 Contribution

This project was developed as part of my studies in automation frameworks:

- Knowledge in Robot Framework
- Web test automation
- Ability to learn new technologies and libraries quickly

## 🔧 Areas for Improvement

### 🐛 Known Issues to Investigate

1. **Element State Wait Issues**
   - **Location**: `Add new user` and `Edit user` keywords
   - **Issue**: `Wait For Elements State` sometimes fails to detect elements properly
   - **Current Workaround**: Using `Sleep 2s` (not ideal)
   - **Impact**: May cause test flakiness

2. **Autocomplete Element Handling**
   - **Location**: Employee name selection in user creation
   - **Issue**: Dynamic autocomplete elements are not consistently detected
   - **Current Workaround**: Sleep and click first option
   - **Impact**: Potential test failures

### 🚀 Suggested Improvements

1. **Refactor the code**
   - Create separated files for keywords and variables to improve modularity
   - Refactor the code to avoid repetition and improve reusability
   - Improve CSS selectors for better accuracy and maintainability


## 📚 Learning Resources

This project was developed using various learning resources:
- **Official Robot Framework Documentation**: For understanding the framework structure and best practices
- **Online Videos and Tutorials**: For practical implementation guidance
- **Community Forums**: For troubleshooting and problem-solving
- **AI Assistance**: For CSS selector selection and README file optimization.

---


