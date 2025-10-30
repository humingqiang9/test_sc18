# R Scatter Plot Script

The file `scatter_plot.R` contains an R script that creates a scatter plot and saves it as a PNG file with a random name.

## Requirements

To run this script, you need to have R installed on your system with the base packages.

## How to run

Execute the following command in your terminal:

```bash
Rscript scatter_plot.R
```

## What the script does

1. Generates random data for x and y coordinates
2. Creates a scatter plot with these data points
3. Adds a regression line to the plot
4. Saves the plot as a PNG file with a random name in the format `scatter_plot_xxxx.png` where xxxx is a random 4-digit number
5. Prints the name of the saved file to the console