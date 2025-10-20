# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- read.csv("your_data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(csv_file))

# Additional statistics
print("Dimensions of the dataset:")
print(dim(csv_file))

print("Column names:")
print(names(csv_file))

print("Structure of the dataset:")
print(str(csv_file))

# If you want to see the first few rows
print("First 6 rows:")
print(head(csv_file))