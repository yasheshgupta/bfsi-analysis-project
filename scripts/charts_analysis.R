# ===== 1. SETUP & CONFIGURATION =====
library(ggplot2)

project_path <- "C:/Users/sis/Desktop/bfsi-analysis-project"
trades_path  <- file.path(project_path, "data", "trades.csv")

# Create an output path for our charts
output_path  <- file.path(project_path, "charts")

# If the output folder doesn't exist, this creates it automatically
if(!dir.exists(output_path)) {
  dir.create(output_path)
}

# ===== 2. DATA LOADING =====
trades <- read.csv(trades_path)

# ===== 3. VISUALIZATION: TRADE VOLUME BY STOCK =====
plot_volume <- ggplot(trades, aes(x = reorder(stock, -quantity), y = quantity)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  theme_minimal() +
  labs(
    title    = "Trade Volume by Stock",
    subtitle = "Total quantity traded per ticker",
    x        = "Stock Ticker",
    y        = "Total Quantity"
  ) +
  theme(plot.title = element_text(face = "bold"))

# Save the plot as an image
ggsave(
  filename = file.path(output_path, "trade_volume.png"), 
  plot     = plot_volume, 
  width    = 8, 
  height   = 5, 
  dpi      = 300
)

# ===== 4. VISUALIZATION: TRADE STATUS DISTRIBUTION =====
plot_status <- ggplot(trades, aes(x = status, fill = status)) +
  geom_bar() +
  scale_fill_brewer(palette = "Set2") + 
  theme_minimal() +
  labs(
    title    = "Trade Status Distribution",
    subtitle = "Count of trades by execution status",
    x        = "Trade Status",
    y        = "Number of Trades"
  ) +
  theme(
    plot.title      = element_text(face = "bold"),
    legend.position = "none"
  )

# Save the plot as an image
ggsave(
  filename = file.path(output_path, "trade_status.png"), 
  plot     = plot_status, 
  width    = 8, 
  height   = 5, 
  dpi      = 300
)

cat("===== PLOTS SAVED SUCCESSFULLY =====\n")
cat("Check the folder:", output_path, "\n")