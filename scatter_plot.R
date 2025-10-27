# R script to create a scatter plot and save it with a random filename

# Generate sample data
set.seed(123)  # for reproducible random results
x <- rnorm(100, mean = 50, sd = 15)
y <- rnorm(100, mean = 60, sd = 20)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Variable", 
     ylab = "Y Variable",
     pch = 19,  # solid circles
     col = rgb(0, 0, 1, 0.6),  # semi-transparent blue
     cex = 1.2)  # size of points

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Close the graphics device
dev.off()

cat("Scatter plot saved as:", random_name, "\n")