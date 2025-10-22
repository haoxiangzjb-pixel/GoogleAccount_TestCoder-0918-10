# R script to load CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- "data.csv"  # Change this to your actual CSV file path
data <- read.csv(csv_file)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print additional statistics if the dataset has numeric columns
print("Structure of the dataset:")
str(data)

print("Dimensions of the dataset:")
print(dim(data))

# If you want more detailed statistics, you can use additional functions:
# print("Mean of numeric columns:")
# print(sapply(data[sapply(data, is.numeric)], mean, na.rm=TRUE))

# print("Standard deviation of numeric columns:")
# print(sapply(data[sapply(data, is.numeric)], sd, na.rm=TRUE))
