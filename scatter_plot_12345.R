# R script to create a scatter plot and save it with a random filename
# Generate some random data for the scatter plot
set.seed(123)  # for reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- rnorm(100, mean = 60, sd = 10)

# Create a random filename
random_number <- sample(10000:99999, 1)
filename <- paste0("scatter_plot_", random_number, ".png")

# Create the scatter plot
png(filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = rgb(0.2, 0.4, 0.6, 0.6),  # semi-transparent blue points
     cex = 1.2)  # slightly larger points

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Close the graphics device
dev.off()

cat("Scatter plot saved as:", filename, "\n")