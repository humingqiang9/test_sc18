# R script to create a scatter plot and save it with a random filename

# Generate some random data for the scatter plot
set.seed(42)  # For reproducible results
x <- rnorm(100)
y <- rnorm(100)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values", 
     pch = 19, 
     col = "blue")
abline(lm(y ~ x), col = "red")  # Add a regression line
dev.off()

cat("Scatter plot saved as:", random_name, "\n")