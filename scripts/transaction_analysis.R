# ===== 1. PATH CONFIGURATION =====
project_path      <- "C:/Users/sis/Desktop/bfsi-analysis-project"
transactions_path <- file.path(project_path, "data", "transactions.csv")

# ===== 2. LOAD DATASET =====
transactions <- read.csv(transactions_path)

# ===== 3. TRANSACTION ANALYSIS REPORT =====
cat("==================================================\n")
cat("            ===== TRANSACTION ANALYSIS =====      \n")
cat("==================================================\n")

cat("\n[1] METRIC: TRANSACTION TYPE BREAKDOWN\n")
cat("--------------------------------------------------\n")
type_df <- as.data.frame(table(transactions$transaction_type))
colnames(type_df) <- c("Transaction Type", "Count")
print(type_df, row.names = FALSE)

cat("\n[2] METRIC: SETTLEMENT STATUS COUNTS\n")
cat("--------------------------------------------------\n")
status_df <- as.data.frame(table(transactions$status))
colnames(status_df) <- c("Settlement Status", "Count")
print(status_df, row.names = FALSE)

cat("\n[3] METRIC: CUMULATIVE VOLUME VALUE (INR)\n")
cat("--------------------------------------------------\n")
total_amount <- sum(transactions$amount)
cat("Total Ledger Processed Value: ₹", format(total_amount, big.mark=","), "\n")

cat("==================================================\n")
cat("             END OF TRANSACTION REPORT            \n")
cat("==================================================\n")