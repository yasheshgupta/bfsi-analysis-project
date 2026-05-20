# ===== 1. PATH CONFIGURATION =====
project_path <- "C:/Users/sis/Desktop/bfsi-analysis-project"
trades_path  <- file.path(project_path, "data", "trades.csv")
clients_path <- file.path(project_path, "data", "clients.csv")

# ===== 2. DATA LOADING =====
trades  <- read.csv(trades_path)
clients <- read.csv(clients_path)

# ===== 3. DATA PROCESSING =====
# Merge trade data with client demographics
combined <- merge(trades, clients, by = "client_id")

# ===== 4. DATA AGGREGATION =====
# Calculate total trade quantity per city
city_summary <- aggregate(quantity ~ city, data = combined, sum)

# ===== 5. OUTPUT & REPORTING =====
cat("===== COMBINED ANALYSIS =====\n")

cat("\nCombined Dataset:\n")
print(combined)

cat("\nCity Wise Trade Count:\n")
print(city_summary)