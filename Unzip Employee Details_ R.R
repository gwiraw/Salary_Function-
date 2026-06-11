
# employee_profile.R

# Specify the ZIP file path
zip_file <- "C:/Users/wgwir/Desktop/Master of Data Analytics/BAN6420 Programming in R & Python/Assignment 2/Employee_Profile.zip"

# Specify where to extract the files
extract_folder <- "C:/Users/wgwir/Desktop/Master of Data Analytics/BAN6420 Programming in R & Python/Assignment 2/Employee Profile"

# Create the folder if it doesn't exist
if (!dir.exists(extract_folder)) {
  dir.create(extract_folder, recursive = TRUE)
}

# Unzip the Employee Profile ZIP file
unzip(zip_file, exdir = extract_folder)

cat("ZIP file extracted successfully.\n\n")

# Find all CSV files in the extracted folder
csv_files <- list.files(
  path = extract_folder,
  pattern = "\\.csv$",
  full.names = TRUE
)

# Display the contents of each CSV file
if (length(csv_files) == 0) {
  
  cat("No CSV files found in the extracted folder.\n")
  
} else {
  
  for (file in csv_files) {
    
    cat("=====================================\n")
    cat("File:", basename(file), "\n")
    cat("=====================================\n")
    
    employee_data <- read.csv(
      file,
      stringsAsFactors = FALSE
    )
    
    print(employee_data)
    cat("\n")
  }
}


