# R script to create a scatter plot and save it to a file with a random name

# Generate random data for the scatter plot
set.seed(Sys.time())  # Use current time as seed for randomness
n <- 100  # Number of data points
x <- rnorm(n)
y <- rnorm(n)

# Generate a random filename for the output plot
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
plot(x, y, main="Scatter Plot", xlab="X values", ylab="Y values", pch=19, col="blue")

# Save the plot to the file with the random name
png(random_name, width=800, height=600)
plot(x, y, main="Scatter Plot", xlab="X values", ylab="Y values", pch=19, col="blue")
dev.off()

cat("Scatter plot saved to:", random_name, "\n")