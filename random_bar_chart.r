# R script for creating a bar chart with random data

# Generate random data for the bar chart
set.seed(123)  # for reproducible random results
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- sample(10:100, 5)  # random values between 10 and 100

# Create a bar chart
barplot(values,
        names.arg = categories,
        main = "Random Data Bar Chart",
        xlab = "Products",
        ylab = "Sales",
        col = rainbow(length(categories)),  # different colors for each bar
        border = "black")

# Print the data used for the chart
print("Bar Chart Data:")
data.frame(Product = categories, Sales = values)