# Navigate the output  ---------------------------------------------------

# X13 : Naviguer avec $

# sa_x13_v3$result$preadjust
# sa_x13_v3$result$decomposition
sa_x13_v3$result$final$d11final
sa_x13_v3$result$mstats
sa_x13_v3$result$diagnostics

plot(y_raw, col = "red")
lines(sa_x13_v3$result$final$d11final, col = "blue")

sa_x13_v3$estimation_spec$x11
sa_x13_v3$estimation_spec$benchmarking

sa_x13_v3$result_spec
sa_x13_v3$user_defined

# Tramo-Seats
print(sa_ts_v3)
summary(sa_ts_v3)

sa_ts_v3$result

sa_ts_v3$result$preprocessing
sa_ts_v3$result$decomposition
sa_ts_v3$result$final
sa_ts_v3$result$diagnostics

sa_ts_v3$estimation_spec

sa_ts_v3$estimation_spec$tramo
sa_ts_v3$estimation_spec$seats
sa_ts_v3$estimation_spec$benchmarking

sa_ts_v3$result_spec

sa_ts_v3$user_defined


# Display of Main Results table (from GUI)
sa_x13_v3$result
sa_x13_v3$estimation_spec
sa_x13_v3$result_spec
sa_x13_v3$user_defined

# final seasonally adjusted series
sa_x13_v3$result$final$d11final

### Pre adjustment series

#forecast accessible only via user defined output (cf below)

# "X11 names" : preadjustement effects as stored in the A table
# see doc chap X11 for names

sa_x13_v3$result$preadjust

# Decomposition (no preadjustment effect)
sa_x13_v3$result$decomposition$d5 #tables from D1 to D13

sa_x13_v3$result$diagnostics$td.ftest.i

# User defined output

# functions :
tramoseats_full_dictionary()
x13_full_dictionary()


ud <- x13_full_dictionary()[15:17, "name"] #b series
ud <- x13_dictionary()[15:17]
# 197 -> 210 ?

ud
sa_x13_v3_UD <- rjd3x13::x13(y_raw, "RSA5c", userdefined = ud)
sa_x13_v3_UD$user_defined #names

# retrieve the object
sa_x13_v3_UD$user_defined$likelihood.bic2


## Plots
#
# library("ggdemetra3")
#
# # Plot of the final decomposition
# plot(sa_x13_v3)
# # avec le format autoplot
# autoplot(sa_x13_v3)
#
# # Plot SI ratios
# siratioplot(sa_x13_v3)
# # avec le format autoplot
# ggsiratioplot(sa_x13_v3)
