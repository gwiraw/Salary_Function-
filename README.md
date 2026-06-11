# Module 2 Assignment: Salary Function
https://github.com/gwiraw/Salary_Function-.git


## Overview

This project demonstrates the use of Python and R for data processing, error handling, file handling, and data export. The assignment uses a salary dataset to retrieve employee information, export employee details to a CSV file, compress the file into a ZIP archive, and then use R to unzip and display the exported data.

---

## Project Objectives

The project fulfills the following assignment requirements:

* Import salary data into a Jupyter Notebook.
* Process the salary data using a Python dictionary.
* Create a function that accepts an employee name and returns employee details.
* Implement error handling for invalid employee names and file-related issues.
* Export employee details to a CSV file.
* Compress the exported CSV file into a ZIP file.
* Use R to unzip the ZIP file and display the employee information.

---

## Project Files

```
Assignment 2/
│
├── Salary function_Python.ipynb
├── Unzip Employee Details_ R.R
├── salary_data.csv
├── Employee_Profile.zip
├── README.md
│
└── Employee Profile/
    └── <EmployeeName>.csv
```

---

## Software Requirements

### Python

* Python 3.x
* Jupyter Notebook

Required libraries:

```python
numpy
pandas
seaborn
matplotlib
os
csv
zipfile
```

### R

* R or RStudio

No additional packages are required since the script uses base R functions.

---

## Python Program Description

### 1. Import Required Libraries

The notebook imports the required Python libraries:

```python
import numpy as np
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as mp
import os
import csv
import zipfile
```

---

### 2. Import Salary Data

The salary dataset is imported using:

```python
pd.read_csv()
```

The program also includes error handling for:

* FileNotFoundError
* Other unexpected exceptions

---

### 3. Process Data Using a Dictionary

The dataset is converted into a Python dictionary named:

```python
employee_dict
```

Each employee name is used as the dictionary key, with values containing:

* Job Title
* Base Pay
* Overtime Pay
* Other Pay
* Benefits
* Total Pay
* Total Pay Benefits

---

### 4. Employee Lookup Function

The function:

```python
get_employee_details(employee_name)
```

accepts an employee name and returns the corresponding employee details.

Example:

```python
get_employee_details("ALBERT PARDINI")
```

If the employee does not exist, an appropriate error message is returned.

---

### 5. Error Handling

The notebook implements error handling using Python's:

```python
try:
    ...
except:
    ...
```

This prevents the program from crashing when:

* Files cannot be found
* Invalid employee names are entered
* Unexpected errors occur

---

### 6. Export Employee Details

The function:

```python
export_employee(employee_name)
```

creates:

* an "Employee Profile" folder (if it does not already exist)
* a CSV file containing the selected employee's details

Example output:

```
Employee Profile/
    ALBERT_PARDINI.csv
```

---

### 7. Create ZIP File

The function:

```python
zip_employee_profile()
```

compresses the exported CSV file into:

```
Employee_Profile.zip
```

The ZIP archive stores the CSV file directly without creating unnecessary nested folders.

---

## R Program Description

The R script:

```
Unzip Employee Details_ R.R
```

performs the following tasks:

1. Specifies the ZIP file location.
2. Creates an extraction folder if it does not exist.
3. Extracts the ZIP archive.
4. Searches for CSV files.
5. Reads the employee CSV file.
6. Displays the employee information in the R console.

The script uses:

```r
unzip()

list.files()

read.csv()

print()
```

No external R packages are required.

---

## How to Run the Python Program

1. Open:

```
Salary function_Python.ipynb
```

2. Ensure that:

```
salary_data.csv
```

is located in the correct directory.

3. Run all notebook cells in sequence.

4. When prompted:

```
Enter employee name to export:
```

enter an employee name exactly as it appears in the dataset.

Example:

```
ALBERT PARDINI
```

5. The program will:

* retrieve employee details
* export them to a CSV file
* create Employee_Profile.zip

---

## How to Run the R Program

1. Open:

```
Unzip Employee Details_ R.R
```

in RStudio.

2. Verify that the ZIP file path matches your local directory.

3. Run the script.

The script will:

* unzip Employee_Profile.zip
* locate the exported CSV file
* display the employee information

---

## Example Workflow

```
salary_data.csv
        │
        ▼

Import into Python

        │
        ▼

Create employee dictionary

        │
        ▼

Search employee by name

        │
        ▼

Export employee details

        │
        ▼

Create Employee_Profile.zip

        │
        ▼

Run R script

        │
        ▼

Unzip CSV

        │
        ▼

Display employee information
```

---

## Gwira Wadzanai

Module 2 Assignment

BAN6420 – Programming in R & Python

Salary Function Assignment
