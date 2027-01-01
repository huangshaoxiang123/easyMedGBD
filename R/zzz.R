.onAttach <- function(libname, pkgname) {
  ver <- tryCatch(as.character(utils::packageVersion(pkgname)), error = function(e) "1.0.0")
  packageStartupMessage(
    "easyMedGBD v", ver, " (Community Preview Edition) | IHME GBD 2023 / 2021 Modeling & SCI Visualization\n",
    "Free preview ready: data(gbd_demo_data) + read_gbd() + gbd_filter()\n",
    "Explore all 37 functions: show_easyMedGBD_functions() | Full Edition: gbd_license_plans()\n",
    "Full Edition (Single-Tier Perpetual Offline License) -> WeChat: yuexin554839"
  )
}

#' 查看 easyMedGBD 社区体验版与完整正式版授权说明
#'
#' @return 不可见地返回版本信息列表。
#' @export
gbd_license_plans <- function() {
  info <- list(
    product = "easyMedGBD",
    version = "1.0.0",
    wechat = "yuexin554839",
    mode = "offline-ed25519-perpetual-single-tier",
    github = "https://github.com/huangshaoxiang123/easyMedGBD"
  )
  message(
    "\n================ easyMedGBD 版本与授权说明 ================\n",
    "1. Community Preview (GitHub 免费体验版)：\n",
    "   内置合成示例数据 gbd_demo_data + read_gbd() 读取拆分 + gbd_filter() 筛选 + 37 项函数目录速查。\n",
    "2. easyMedGBD 完整正式版（统一单档永久全功能，纯本地离线 Ed25519 验签，无需联网）：\n",
    "   内置 2023/2021 SDI、标准人口权重、204 国地点词典、8 子区域世界地图底图与离线 WDI GDP 面板，\n",
    "   一档解锁全部 37 项建模、Word 三线表、世界地图、前沿分析、健康不平等、Das Gupta 分解、\n",
    "   APC/BAPC/ARIMA 预测、QCI/MPR/CFI、CPAF 风险网络、去死因寿命表与 VLW 经济损失功能。\n",
    "-----------------------------------------------------------\n",
    "获取完整版与配套教程 -> 工作微信：yuexin554839\n",
    "项目主页：https://github.com/huangshaoxiang123/easyMedGBD\n"
  )
  invisible(info)
}

#' 按模块速查 easyMedGBD 全部 37 项核心分析函数
#'
#' @param module 字符串，可选 `"all"`、`"data"`、`"core"`、`"model"`、`"advanced"`。
#' @param keyword 可选关键词模糊搜索。
#' @param quiet 逻辑值，是否仅返回数据框，默认 `FALSE`。
#' @return 不可见地返回函数目录数据框。
#' @export
show_easyMedGBD_functions <- function(
  module = c("all", "data", "core", "model", "advanced"),
  keyword = NULL,
  quiet = FALSE
) {
  module <- match.arg(tolower(trimws(module)), c("all", "data", "core", "model", "advanced"))
  rows <- list(
    c("data", "1. GBD 数据读取、地理拆分与基线三线表", "read_gbd", "体验可用", "读取 GBD CSV/ZIP 并按地理层级拆分"),
    c("data", "1. GBD 数据读取、地理拆分与基线三线表", "gbd_filter", "体验可用", "按指标/性别/年龄/地点/年份筛选 GBD 长表"),
    c("data", "1. GBD 数据读取、地理拆分与基线三线表", "calculate_asr", "正式版", "自定义任意年龄段（如 55+ / 15-49）重算 ASR"),
    c("data", "1. GBD 数据读取、地理拆分与基线三线表", "calculate_asr_multi", "正式版", "多指标批量重算自定义年龄段 ASR"),
    c("data", "1. GBD 数据读取、地理拆分与基线三线表", "generate_tableone", "正式版", "一键输出含 EAPC (95% CI) 的投稿级 Word 三线表"),
    c("core", "2. 全球地理分布与核心趋势图表", "plot_worldmap", "正式版", "204 国 8 子区域世界地图（ASIR/ASMR/ASDR/EAPC）"),
    c("core", "2. 全球地理分布与核心趋势图表", "plot_trend", "正式版", "全球/五 SDI/多区域长期负担趋势图"),
    c("core", "2. 全球地理分布与核心趋势图表", "plot_line_chart", "正式版", "多分层折线对比图"),
    c("core", "2. 全球地理分布与核心趋势图表", "plot_bilateral", "正式版", "性别/时期双侧对比金字塔图"),
    c("core", "2. 全球地理分布与核心趋势图表", "plot_dual_axis", "正式版", "绝对人数柱图与标化率折线双轴图"),
    c("core", "2. 全球地理分布与核心趋势图表", "plot_sdi_correlation", "正式版", "21 区域或 204 国负担与 SDI 相关性 LOESS 拟合图"),
    c("core", "2. 全球地理分布与核心趋势图表", "plot_gbd_cluster", "正式版", "全球区域/国家 EAPC 层次聚类图"),
    c("core", "2. 全球地理分布与核心趋势图表", "plot_gbd_cause_bar", "正式版", "多病因负担排序条形图"),
    c("core", "2. 全球地理分布与核心趋势图表", "plot_gbd_stacked_pyramid", "正式版", "年龄-性别-病因堆叠金字塔图"),
    c("model", "3. 流行病学高阶建模与预测", "plot_gbd_decomposition", "正式版", "Das Gupta 三因素分解（老龄化/人口/流行病学）"),
    c("model", "3. 流行病学高阶建模与预测", "plot_gbd_inequality", "正式版", "跨国健康不平等（SII 回归与 Lorenz 集中指数 CI）"),
    c("model", "3. 流行病学高阶建模与预测", "plot_gbd_frontier", "正式版", "DEA 效率前沿分析与可改善空间评估"),
    c("model", "3. 流行病学高阶建模与预测", "prep_gbd_joinpoint", "正式版", "导出 Joinpoint 软件输入表"),
    c("model", "3. 流行病学高阶建模与预测", "plot_gbd_joinpoint", "正式版", "GBD 分段回归（Segmented Joinpoint）APC/AAPC 图"),
    c("model", "3. 流行病学高阶建模与预测", "plot_gbd_apc", "正式版", "NCI 年龄-时期-队列（APC）正交模型"),
    c("model", "3. 流行病学高阶建模与预测", "plot_gbd_arima", "正式版", "GBD 自动 ARIMA 时间序列未来预测"),
    c("model", "3. 流行病学高阶建模与预测", "plot_bapc", "正式版", "贝叶斯年龄-时期-队列（BAPC/INLA）未来预测"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_gbd_risk", "正式版", "GBD 归因危险因素排名与趋势图"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "calc_gbd_paf", "正式版", "多危险因素联合人群归因分数（CPAF）"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_gbd_risk_alluvial", "正式版", "免重依赖危险因素冲积流图（Alluvial/Sankey）"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_gbd_risk_network", "正式版", "危险因素与宏观卫生指标跨国相关性网络图"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_gbd_sdi_heatmap", "正式版", "五 SDI 分区与多危险因素热图"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_gbd_waterfall", "正式版", "危险因素归因变化瀑布拆解图"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "calc_gbd_qci", "正式版", "PCA 医疗护理质量指数（QCI）与性别公平比（GDR）"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_gbd_qci", "正式版", "QCI 与 GDR 全球地图及 SDI 分布图"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "calc_gbd_mpr_cfi", "正式版", "MPR 与致死比 CFI 性别差异 Z 检验"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_gbd_mpr_map", "正式版", "MPR 全球空间分布地图"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_gbd_cfi_ratio", "正式版", "CFI 性别比森林/棒棒糖对比图"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "calc_life_table", "正式版", "简略寿命表、去死因预期寿命增益与 Sullivan HALE"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_arriaga_decomp", "正式版", "Arriaga 预期寿命差异按年龄/病因分解图"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "calc_economic_vlw", "正式版", "基于离线 WDI GDP 的统计生命福利损失（VLW）"),
    c("advanced", "4. 危险因素、QCI/MPR/CFI、寿命表与 VLW", "plot_economic_vlw", "正式版", "VLW 占 GDP 比重全球地图与 7 情景敏感性图表")
  )
  df <- as.data.frame(do.call(rbind, rows), stringsAsFactors = FALSE)
  names(df) <- c("module", "category", "func", "tier", "description")
  if (!identical(module, "all")) df <- df[df$module == module, , drop = FALSE]
  if (!is.null(keyword) && nzchar(trimws(keyword))) {
    kw <- tolower(trimws(keyword))
    df <- df[grepl(kw, tolower(df$func), fixed = TRUE) | grepl(kw, tolower(df$description), fixed = TRUE), , drop = FALSE]
  }
  if (!isTRUE(quiet)) {
    cat("\n================ easyMedGBD v1.0.0 函数速查（共", nrow(df), "项） ================\n")
    for (cn in unique(df$category)) {
      cat("\n", cn, "\n", strrep("-", 68), "\n", sep = "")
      sub <- df[df$category == cn, , drop = FALSE]
      for (i in seq_len(nrow(sub))) {
        cat(sprintf("  %-26s [%-6s] %s\n", paste0(sub$func[i], "()"), sub$tier[i], sub$description[i]))
      }
    }
    cat("\n获取完整版（纯本地离线永久授权）-> 工作微信：yuexin554839\n\n")
  }
  invisible(df)
}
