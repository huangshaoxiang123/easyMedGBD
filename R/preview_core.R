#' 读取 GBD 原始 CSV / ZIP 并按全球、SDI 与国家层级拆分（社区免费体验版可用）
#'
#' @param path 本地 GBD CSV 文件、ZIP 压缩包或包含多个 CSV 的文件夹路径，也可直接传入数据框。
#' @param split_data 逻辑值，是否按全球/SDI 与国家层级拆分返回列表，默认 `TRUE`。
#' @param quiet 逻辑值，是否静默输出提示，默认 `FALSE`。
#' @return 数据框或包含 `all`、`global_sdi`、`country` 的列表。
#' @export
read_gbd <- function(path, split_data = TRUE, quiet = FALSE) {
  if (is.data.frame(path)) {
    df <- as.data.frame(path, stringsAsFactors = FALSE)
  } else {
    p <- path.expand(trimws(as.character(path[[1L]])))
    if (!file.exists(p)) stop("Path does not exist: ", p, call. = FALSE)
    files <- if (dir.exists(p)) {
      list.files(p, pattern = "\\.csv$", full.names = TRUE, recursive = TRUE, ignore.case = TRUE)
    } else if (grepl("\\.zip$", p, ignore.case = TRUE)) {
      td <- tempfile("emgbd_zip_")
      dir.create(td, recursive = TRUE)
      on.exit(unlink(td, recursive = TRUE, force = TRUE), add = TRUE)
      utils::unzip(p, exdir = td)
      list.files(td, pattern = "\\.csv$", full.names = TRUE, recursive = TRUE, ignore.case = TRUE)
    } else {
      p
    }
    if (length(files) == 0L) stop("No CSV files found under: ", p, call. = FALSE)
    dts <- lapply(files, function(f) data.table::fread(f, data.table = FALSE, showProgress = FALSE))
    df <- data.table::rbindlist(dts, fill = TRUE, use.names = TRUE)
    df <- as.data.frame(df, stringsAsFactors = FALSE)
  }
  if (!isTRUE(split_data)) return(df)
  loc_col <- intersect(c("location_name", "location", "Location"), names(df))
  if (length(loc_col) == 0L) return(list(all = df))
  locs <- as.character(df[[loc_col[[1L]]]])
  is_gs <- locs %in% c("Global", "High SDI", "High-middle SDI", "Middle SDI", "Low-middle SDI", "Low SDI")
  out <- list(
    all = df,
    global_sdi = df[is_gs, , drop = FALSE],
    country = df[!is_gs, , drop = FALSE]
  )
  if (!isTRUE(quiet)) {
    message(sprintf("[easyMedGBD Preview] Loaded %d rows (%d global/SDI, %d other/country).",
                    nrow(df), nrow(out$global_sdi), nrow(out$country)))
  }
  out
}

#' 按指标、性别、年龄、地点与年份筛选 GBD 长表（社区免费体验版可用）
#'
#' @param data GBD 长表数据框。
#' @param measures 可选指标向量（如 `"Incidence"`、`"Deaths"`、`"DALYs"`）。
#' @param metrics 可选度量向量（如 `"Number"`、`"Rate"`）。
#' @param sexes 可选性别向量（如 `"Both"`、`"Male"`、`"Female"`）。
#' @param ages 可选年龄组向量（如 `"Age-standardized"`、`"All ages"`）。
#' @param locations 可选地点向量。
#' @param years 可选年份整数向量。
#' @return 筛选后的数据框。
#' @export
gbd_filter <- function(data, measures = NULL, metrics = NULL, sexes = NULL,
                       ages = NULL, locations = NULL, years = NULL) {
  df <- as.data.frame(data, stringsAsFactors = FALSE)
  pick_col <- function(cands) {
    hit <- intersect(cands, names(df))
    if (length(hit) > 0L) hit[[1L]] else NULL
  }
  if (!is.null(measures)) {
    col <- pick_col(c("measure_name", "measure", "Measure"))
    if (!is.null(col)) df <- df[df[[col]] %in% measures, , drop = FALSE]
  }
  if (!is.null(metrics)) {
    col <- pick_col(c("metric_name", "metric", "Metric"))
    if (!is.null(col)) df <- df[df[[col]] %in% metrics, , drop = FALSE]
  }
  if (!is.null(sexes)) {
    col <- pick_col(c("sex_name", "sex", "Sex"))
    if (!is.null(col)) df <- df[df[[col]] %in% sexes, , drop = FALSE]
  }
  if (!is.null(ages)) {
    col <- pick_col(c("age_name", "age", "Age"))
    if (!is.null(col)) df <- df[df[[col]] %in% ages, , drop = FALSE]
  }
  if (!is.null(locations)) {
    col <- pick_col(c("location_name", "location", "Location"))
    if (!is.null(col)) df <- df[df[[col]] %in% locations, , drop = FALSE]
  }
  if (!is.null(years)) {
    col <- pick_col(c("year", "Year"))
    if (!is.null(col)) df <- df[as.integer(df[[col]]) %in% as.integer(years), , drop = FALSE]
  }
  rownames(df) <- NULL
  df
}
