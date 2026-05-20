# ===== 1. PATH CONFIGURATION =====
project_path <- "C:/Users/sis/Desktop/bfsi-analysis-project"

# Construct paths to files safely
trades_path       <- file.path(project_path, "data", "trades.csv")
clients_path      <- file.path(project_path, "data", "clients.csv")
transactions_path <- file.path(project_path, "data", "transactions.csv")

# ===== 2. LOAD DATASETS =====
trades       <- read.csv(trades_path)
clients      <- read.csv(clients_path)
transactions <- read.csv(transactions_path)

# ===== 3. DATA CLEANING & AUDIT =====
cat("===== DATA CLEANING =====\n")

cat("\nTrades Structure:\n")
str(trades)

cat("\nClients Structure:\n")
str(clients)

cat("\nTransactions Structure:\n")
str(transactions)

cat("\nMissing Values in Trades:\n")
print(colSums(is.na(trades)))

cat("\nMissing Values in Clients:\n")
print(colSums(is.na(clients)))

cat("\nMissing Values in Transactions:\n")
print(colSums(is.na(transactions)))

cat("\nDuplicate Trades:\n")
print(sum(duplicated(trades)))

cat("\nDuplicate Clients:\n")
print(sum(duplicated(clients)))

cat("\nDuplicate Transactions:\n")
print(sum(duplicated(transactions)))