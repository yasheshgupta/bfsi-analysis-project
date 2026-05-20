# ===== 1. PATH CONFIGURATION =====
project_path <- "C:/Users/sis/Desktop/bfsi-analysis-project"
clients_path <- file.path(project_path, "data", "clients.csv")

# ===== 2. LOAD DATASET =====
clients <- read.csv(clients_path)

# ===== 3. CLIENT ANALYSIS REPORT =====
cat("==================================================\n")
cat("               ===== CLIENT ANALYSIS =====        \n")
cat("==================================================\n")

cat("\n[1] SEGMENTATION: ACCOUNT TYPE DISTRIBUTION\n")
cat("--------------------------------------------------\n")
# Convert table to data frame for a cleaner, modern look
account_df <- as.data.frame(table(clients$account_type))
colnames(account_df) <- c("Account Type", "Client Count")
print(account_df, row.names = FALSE)

cat("\n[2] RISK ANALYSIS: RISK PROFILE DISTRIBUTION\n")
cat("--------------------------------------------------\n")
risk_df <- as.data.frame(table(clients$risk_profile))
colnames(risk_df) <- c("Risk Tier", "Client Count")
print(risk_df, row.names = FALSE)

cat("\n[3] GEOGRAPHY: CLIENT CITY DISTRIBUTION\n")
cat("--------------------------------------------------\n")
city_df <- as.data.frame(table(clients$city))
colnames(city_df) <- c("City Location", "Client Count")
print(city_df, row.names = FALSE)

cat("==================================================\n")
cat("             END OF DEMOGRAPHICS REPORT           \n")
cat("==================================================\n")