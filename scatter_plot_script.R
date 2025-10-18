# R script to create a scatter plot and save it with a random filename
# Generate random data for the scatter plot
set.seed(Sys.time())  # Set seed based on current time for more randomness
x <- runif(50, min = 1, max = 100)  # 50 random x values between 1 and 100
y <- runif(50, min = 1, max = 100)  # 50 random y values between 1 and 100

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot of Random Data", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = rgb(0.2, 0.4, 0.6, 0.6),  # semi-transparent blue points
     cex = 1.2)  # point size

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Generate a random filename
random_number <- round(runif(1, min = 1000, max = 9999))
filename <- paste0("scatter_plot_", random_number, ".png")

# Save the plot to a file with the random name
png(filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot of Random Data", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,
     col = rgb(0.2, 0.4, 0.6, 0.6),
     cex = 1.2)
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

# Print the filename to the console
cat("Scatter plot saved as:", filename, "\n")