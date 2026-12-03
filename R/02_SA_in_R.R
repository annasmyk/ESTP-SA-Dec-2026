# Seasonal Adjustment -----------------------------------

## Packages -----------------------------------------------------

library("openxlsx")
library("rjd3x13")
library("rjd3tramoseats")



## Data Import  ----------------------------------------------------------

# CSV
ipi <- read.csv2(file.path("Data", "IPI_nace4.csv"))
str(ipi)
ipi$date <- as.Date(ipi$date, format = "%d/%m/%Y")
ipi[, -1] <- sapply(ipi[, -1], as.numeric)
# View(ipi)

# Excel
ipi_nace4_ind <- read.xlsx(
    file.path("Data", "IPI_nace4.xlsx"),
    # file.path("Data", "IPI_nace4_ind.xlsx"), ???
    detectDates = TRUE
)
ipi_nace4_ind$date <- as.Date(ipi_nace4_ind$date)
# View(ipi_nace4_ind)

# Visualisation de la série
ipi[1, "RF3030"]


## Data Manipulation ----------------------------------------------------

# TS object in R
y_raw <- ts(
    ipi[, "RF3030"],
    frequency = 12,
    start = c(1990, 1),
    end = c(2024, 1)
)
y_raw[1]


## SA -------------------------------------------------------------------------

# rjd3x13
sa_x13 <- rjd3x13::x13(y_raw, spec = "RSA3")
sa_ts <- rjd3tramoseats::tramoseats(y_raw, spec = "RSAfull")
summary(sa_ts)

## Pre-adjustment only ------------------------------------------------

# Pre-adjustment REG-ARIMA with rjd3x13
sa_regarima <- rjd3x13::regarima(y_raw, spec = "RG3")
summary(sa_regarima)

# Pre-adjustment Tramo with rjd3tramoseats
sa_tramo <- rjd3tramoseats::tramo(y_raw, spec = "TRfull")


# Decomposition only  ---------------------------------------------

# X11 Decomposition with rjd3x13
x11 <- rjd3x13::x11(y_raw)

# no "final" series as...

# Seats ?
