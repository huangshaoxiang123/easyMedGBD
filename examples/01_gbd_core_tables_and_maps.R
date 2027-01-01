# easyMedGBD Example 01: GBD 2023 Ingestion, Custom-Age ASR, Word Table 1 & World Map
library(easyMedGBD)

# 1. Read & split GBD CSV/ZIP directory into Global/SDI, 21 Regions & 204 Countries
gbd_data <- read_gbd(path = "path/to/your_gbd_2023_folder")
global_sdi  <- gbd_data$global_sdi
region_data <- gbd_data$region
country_df  <- gbd_data$country

# 2. Custom age-standardized rate (e.g., adults aged 55+) [Full Edition]
# asr_55plus <- calculate_asr(data = global_sdi, age_range = "55+", gbd_version = "2023")

# 3. Publication-ready double-header Word Table 1 with EAPC [Full Edition]
# tb1 <- generate_tableone(
#   data = global_sdi,
#   measures = c("Incidence", "Deaths", "DALYs"),
#   year_start = 1990, year_end = 2023,
#   docx_path = "output/Table1_GBD_1990_2023.docx"
# )

# 4. 204-country 8-subregion global choropleth map & SDI correlation [Full Edition]
# plot_worldmap(country_df, measure = "Incidence", value_type = "rate", year = 2023,
#               include_subregions = TRUE, save_path = "output/WorldMap_ASIR_2023.pdf")
# plot_sdi_correlation(region_data, measure = "DALYs", save_path = "output/SDI_Correlation.pdf")
