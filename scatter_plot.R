# R script to create a scatter plot and save it with a random filename
# Load required libraries
library(graphics)

# Generate sample data for the scatter plot
set.seed(123)  # For reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)  # Linear relationship with some noise

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot
png(filename = plot_filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot of X vs Y", 
     xlab = "X Values", 
     ylab = "Y Values", 
     pch = 19,  # solid circles
     col = "blue",
     cex = 0.8)  # size of points

# Add a regression line
abline(lm(y ~ x), col = "red", lwd = 2)

# Add grid
grid(col = "lightgray", lty = "dotted")

dev.off()

cat("Scatter plot saved as:", plot_filename, "\n")