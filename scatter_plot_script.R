# R script to create a scatter plot and save it with a random filename

# Generate sample data
set.seed(42)  # For reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)  # Linear relationship with some noise

# Create a data frame
data <- data.frame(x = x, y = y)

# Load required library (ggplot2 for better visualization)
if (!require(ggplot2)) {
  install.packages("ggplot2", quiet = TRUE)
  library(ggplot2)
}

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot using ggplot2
p <- ggplot(data, aes(x = x, y = y)) +
  geom_point(color = "blue", size = 2, alpha = 0.7) +
  labs(title = "Scatter Plot",
       x = "X Values",
       y = "Y Values") +
  theme_minimal()

# Save the plot with the random filename
ggsave(random_name, plot = p, width = 8, height = 6, dpi = 300)

# Print confirmation
cat("Scatter plot saved as:", random_name, "\n")

# Also create a basic scatter plot using base R and save it
random_name_base <- paste0("base_scatter_plot_", sample(1000:9999, 1), ".png")
png(random_name_base, width = 800, height = 600)
plot(data$x, data$y, 
     main = "Scatter Plot (Base R)", 
     xlab = "X Values", 
     ylab = "Y Values",
     col = "red",
     pch = 16,
     cex = 0.8)
abline(lm(y ~ x, data = data), col = "blue", lwd = 2)
dev.off()

cat("Base R scatter plot saved as:", random_name_base, "\n")