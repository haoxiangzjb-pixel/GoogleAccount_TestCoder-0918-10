# Randomly named R script to create a bar chart
# Sample data for the bar chart
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- c(34, 67, 45, 89, 56)

# Create the bar chart
barplot(values, 
        names.arg = categories,
        main = "Sales by Product Category",
        xlab = "Product Categories",
        ylab = "Sales Values",
        col = "steelblue",
        border = "black",
        space = 0.2)

# Optional: Save the plot to a file
# png("sales_chart.png", width = 900, height = 600)
# barplot(values, 
#         names.arg = categories,
#         main = "Sales by Product Category",
#         xlab = "Product Categories",
#         ylab = "Sales Values",
#         col = "steelblue",
#         border = "black",
#         space = 0.2)
# dev.off()

# Print summary of the data
print("Data Summary:")
print(data.frame(Category = categories, Sales = values))