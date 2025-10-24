# R script to create a bar chart

# Sample data
categories <- c("Product A", "Product B", "Product C", "Product D")
values <- c(120, 150, 100, 180)

# Create the bar chart
barplot(values, 
        names.arg = categories,
        main = "Sales by Product",
        xlab = "Products",
        ylab = "Sales",
        col = "steelblue",
        border = "darkblue")

# Optional: Save the plot to a file
# png("sales_chart.png")
# barplot(values, 
#         names.arg = categories,
#         main = "Sales by Product",
#         xlab = "Products",
#         ylab = "Sales",
#         col = "steelblue",
#         border = "darkblue")
# dev.off()