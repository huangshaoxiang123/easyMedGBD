# easyMedGBD Example 02: Decomposition, Inequality, Frontier, BAPC, QCI & VLW
library(easyMedGBD)

# All advanced models below require easyMedGBD Full Edition (WeChat: yuexin554839)
# 1. Das Gupta three-factor decomposition
# plot_gbd_decomposition(data = global_sdi, measure = "DALYs", year_start = 1990, year_end = 2023)

# 2. Cross-national health inequality (SII & Concentration Index) & DEA Frontier
# plot_gbd_inequality(data = country_df, measure = "DALYs", years = c(1990, 2023))
# plot_gbd_frontier(data = country_df, measure = "DALYs", year_start = 1990, year_end = 2023)

# 3. Joinpoint, NCI APC & Bayesian BAPC forecast
# plot_gbd_joinpoint(data = global_sdi, location = "Global", measure = "Incidence")
# plot_gbd_apc(data = global_sdi, location = "Global", measure = "Incidence", age_range = "20+")
# plot_bapc(data = global_sdi, location = "Global", measure = "DALYs", forecast_end = 2038)

# 4. Quality of Care Index (QCI), Combined PAF (CPAF), Life Table & VLW Welfare Loss
# qci_res <- calc_gbd_qci(data = country_df, year = 2023)
# plot_gbd_qci(qci_res, style = "map")
# vlw_res <- calc_economic_vlw(data = country_df, year = 2023)
# plot_economic_vlw(vlw_res, style = "map")
