# 创建示例数据
data <- data.frame(
  category = c("A", "B", "C", "D"),
  values = c(10, 15, 7, 12)
)

# 绘制柱状图
barplot(data$values, 
        names.arg = data$category,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue")

# 保存图形到文件
png("barplot.png")
barplot(data$values, 
        names.arg = data$category,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue")
dev.off()