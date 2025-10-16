# R script to create a scatter plot using base R (no additional packages needed)
# and save it with a random filename

# Generate sample data
set.seed(42)  # For reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)  # Linear relationship with some noise

# Create a data frame
data <- data.frame(x = x, y = y)

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create and save the scatter plot using base R
png(random_name, width = 800, height = 600)
plot(data$x, data$y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     col = "blue",
     pch = 16,  # solid circle
     cex = 0.8)  # size of points
# Add a trend line
abline(lm(y ~ x, data = data), col = "red", lwd = 2)
dev.off()

# Print confirmation
cat("Scatter plot saved as:", random_name, "\n")

# Also create a second plot with different random name
random_name2 <- paste0("plot_", sample(1000:9999, 1), ".png")
pdf(random_name2)
plot(data$x, data$y, 
     main = "Scatter Plot (PDF)", 
     xlab = "X Values", 
     ylab = "Y Values",
     col = "red",
     pch = 17,  # triangle
     cex = 0.9)
abline(lm(y ~ x, data = data), col = "blue", lwd = 2)
dev.off()

cat("Second plot saved as:", random_name2, "\n")