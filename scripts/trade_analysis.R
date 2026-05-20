# ===== 1. PATH CONFIGURATION =====
project_path <- "C:/Users/sis/Desktop/bfsi-analysis-project"
trades_path  <- file.path(project_path, "data", "trades.csv")

# ===== 2. LOAD DATASET =====
trades <- read.csv(trades_path)

# ===== 3. DATA PROCESSING =====
# Calculate total transactional value per trade execution
trades$total_value <- trades$quantity * trades$price

# ===== 4. TRADE ANALYSIS REPORT =====
cat("==================================================\n")
cat("               ===== TRADE ANALYSIS =====         \n")
cat("==================================================\n")

cat("\n[1] METRIC: TOTAL TRADES LOGGED\n")
cat("--------------------------------------------------\n")
cat("Total Volume of Executions:", nrow(trades), "\n")

cat("\n[2] METRIC: TRADE STATUS BREAKDOWN\n")
cat("--------------------------------------------------\n")
print(table(trades$status))

cat("\n[3] METRIC: TOTAL RUNNING VALUE OF EXCHANGE (INR)\n")
cat("--------------------------------------------------\n")
total_exchange_val <- sum(trades$total_value)
cat("Cumulative Traded Value: ₹", format(total_exchange_val, big.mark=","), "\n")

cat("\n[4] METRIC: AGGREGATE QUANTITY TRADED PER TICKER\n")
cat("--------------------------------------------------\n")
summary_stock <- aggregate(quantity ~ stock, data=trades, sum)
# Rename columns for presentation clarity
colnames(summary_stock) <- c("Ticker Symbol", "Total Quantity")
print(summary_stock)

cat("==================================================\n")
cat("             END OF TRANSACTION REPORT            \n")
cat("==================================================\n")

cat("\n[5] METRIC: AVERAGE TRADE PRICE\n")
cat("--------------------------------------------------\n")
avg_price <- mean(trades$price)
cat("Average Price per Trade: ₹", round(avg_price, 2), "\n")