# R script to load a CSV file and print summary statistics

# Load CSV file (assuming it's in the current working directory)
# Replace 'data.csv' with the actual file name you want to load
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Structure of the dataset:")
str(data)

print("Dimensions of the dataset:")
print(dim(data))

print("Column names:")
print(names(data))