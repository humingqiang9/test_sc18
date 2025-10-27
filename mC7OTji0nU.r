# R script to create a bar chart

# Define data for the bar chart
categories <- c("Category 1", "Category 2", "Category 3", "Category 4", "Category 5")
values <- c(15, 30, 45, 25, 40)

# Create the bar chart
barplot(values,
        names.arg = categories,
        main = "Sample Bar Chart",
        xlab = "Categories",
        ylab = "Values",
        col = "steelblue",
        border = "black")

# Optional: Save the plot as an image file
# png("bar_chart.png", width = 800, height = 600)
# barplot(values,
#         names.arg = categories,
#         main = "Sample Bar Chart",
#         xlab = "Categories",
#         ylab = "Values",
#         col = "steelblue",
#         border = "black")
# dev.off()