# ---------------------------------------------------------------------------- #
# Cruncher and Quality Report (QR)                 -----------------------
# ---------------------------------------------------------------------------- #

## Loading packages ---------------------------------------------------------

library("rjwsacruncher")
library("rjd3qr")
library("rjd3workspace")


## Cruncher : options to set  -------------------------------------------------------

# path to cruncher executable file
cruncher_bin_path <- normalizePath(
    "C:/INSEE/LogicielsPortables/jwsacruncher-standalone-3.9.0-windows-x86_64/jwsacruncher-3.9.0/bin"
)

cruncher_bin_path
options(
    is_cruncher_v3 = TRUE,
    cruncher_bin_directory = cruncher_bin_path,
    default_matrix_item = c(
        # FOR JVS:
        "span.start",
        "span.end",
        "log",
        "span.n",
        "regression.nout",
        "regression.ntd",
        "m-statistics.m7",
        "decomposition.seasonal-filters",
        "decomposition.trend-filter",
        "decomposition.d7-trend-filter",
        "quality.summary",
        "regression.lp",
        "regression.leaster",
        "diagnostics.seas-sa-ac1:3",
        "diagnostics.seas-sa-ac1",
        "diagnostics.seas-lin-combined",
        "regression.out(*)",
        "regression.td-ftest:3",
        "residuals.lb:3",
        "diagnostics.td-sa-last:2",
        "diagnostics.seas-sa-f:2",
        "arima.p", "arima.d", "arima.q", "arima.bp", "arima.bd", "arima.bq",
        "m-statistics.q", "m-statistics.q-m2",
        # FOR QR:
        "residuals.lb2:3",
        "residuals.skewness:3",
        "residuals.kurtosis:3",
        "residuals.dh:3",
        "residuals.doornikhansen:3",
        "diagnostics.seas-sa-qs:2",
        "diagnostics.seas-sa-qs",
        "diagnostics.seas-i-qs:2",
        "diagnostics.seas-i-qs",
        "diagnostics.seas-i-f:2",
        "diagnostics.seas-i-f",
        "diagnostics.td-i-last:2",
        "diagnostics.td-i-last",
        "diagnostics.out-of-sample.mean:2",
        "diagnostics.fcast-outsample-mean:2",
        "diagnostics.out-of-sample.mse:2",
        "diagnostics.fcast-outsample-variance:2"

    ),
    default_tsmatrix_series = c(
        "y", "sa", "s", "t", "s_f","ylin"
    )
)

getOption("default_matrix_item")
getOption("default_tsmatrix_series")

# attention: save a copy of Workspace before crunching

# cruncher : updating the workspace 
getwd()
cruncher_and_param(
    # Path to workspace 
    workspace = "workspaces/day3_cruncher.xml",
    rename_multi_documents = TRUE,
    delete_existing_file = TRUE,
    policy = "lastoutliers",
    csv_layout = "vtable",
    short_column_headers = FALSE,
    log_file = "workspaces/ws_2.log"
)




## Generation QR ---------------------------------------------------------------

demetra_path <- "workspaces/day2_cruncher/Output/X13/demetra_m.csv"

QR_X13 <- extract_QR(demetra_path)

QR_X13

str(QR_X13)

# using tramo seats 

# demetra_path_2 <- "workspaces/day2_cruncher/Output/TS/demetra_m.csv"
# 
# QR_TS <- extract_QR(demetra_path_2)
# 
# QR_TS



## QR with score ---------------------------------------------------------------

# Score Fomrmula

score_pond = c(
    qs_residual_s_on_sa = 30L,
    f_residual_s_on_sa = 30L,
    qs_residual_sa_on_i = 20L,
    f_residual_sa_on_i = 20L,
    f_residual_td_on_sa = 30L,
    f_residual_td_on_i = 20L,
    oos_mean = 15L,
    oos_mse = 10L,
    residuals_independency = 15L,
    residuals_homoskedasticity = 5L,
    residuals_skewness = 5L,
    m7 = 5L,
    q_m2 = 5L
)


QR_example <- demetra_path |>
    extract_QR()|>
    compute_score(n_contrib_score = 3L) # score_pond = formule


class(QR_example)
str(QR_example)

head(QR_example$values)

# export 

write(
  x = QR_example,
  file = "QR/QR_example_X13.xlsx"
)

## weigths can be added if needed 

## Export ----------------------------------------------------------------------


write(
  x = QR_example,
  file = "V:/Formations-Stats/CVS-CJO/BQ/QR_example2.xlsx"
)




# Update path to be used first if necessary -------------------------------------------------------


data <- normalizePath("data/IPI_nace4.csv")
data

# Workspace with Path to update 
file <- normalizePath("WS/example_1.xml")
ws_example <- jws_open(file)

# txt_update_path(
#     jws = ws_example,
#     new_path = data,
#     idx_sap = 1
# )

spreadsheet_update_path(
  jws = ws_example,
  new_path = data,
  idx_sap = 1
)
save_workspace(jws = ws_example, file = file, replace = TRUE)

