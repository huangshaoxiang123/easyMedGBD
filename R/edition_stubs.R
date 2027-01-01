# Upgrade notice stubs for easyMedGBD Community Preview Edition (zero proprietary code)
.emgbd_preview_notice <- function(fn_name, desc) {
  stop(
    fn_name, "() [", desc, "] 属于 easyMedGBD 完整正式版功能。\n",
    "当前安装的是 GitHub 免费社区体验版（支持 data(gbd_demo_data)、read_gbd() 与 gbd_filter()）。\n",
    "easyMedGBD 正式版采用统一单档纯本地离线 Ed25519 永久授权（无需联网，内置全部 2023/2021 SDI 与世界地图底图）。\n",
    "获取完整正式版请联系工作微信：yuexin554839 | 查看全部 37 项函数：show_easyMedGBD_functions()",
    call. = FALSE
  )
}

#' 自定义年龄段年龄标准化率重算（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
calculate_asr <- function(...) .emgbd_preview_notice("calculate_asr", "自定义年龄段年龄标准化率重算")

#' 多指标批量重算年龄标准化率（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
calculate_asr_multi <- function(...) .emgbd_preview_notice("calculate_asr_multi", "多指标批量重算年龄标准化率")

#' EAPC 投稿级双层表头 Word 三线表（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
generate_tableone <- function(...) .emgbd_preview_notice("generate_tableone", "EAPC 投稿级双层表头 Word 三线表")

#' 204 国 8 子区域详图世界地图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_worldmap <- function(...) .emgbd_preview_notice("plot_worldmap", "204 国 8 子区域详图世界地图")

#' 全球与五 SDI 长期负担趋势图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_trend <- function(...) .emgbd_preview_notice("plot_trend", "全球与五 SDI 长期负担趋势图")

#' 多分层折线对比图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_line_chart <- function(...) .emgbd_preview_notice("plot_line_chart", "多分层折线对比图")

#' 性别或时期双侧对比金字塔图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_bilateral <- function(...) .emgbd_preview_notice("plot_bilateral", "性别或时期双侧对比金字塔图")

#' 绝对人数柱图与标化率双轴图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_dual_axis <- function(...) .emgbd_preview_notice("plot_dual_axis", "绝对人数柱图与标化率双轴图")

#' SDI 相关性 LOESS 拟合图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_sdi_correlation <- function(...) .emgbd_preview_notice("plot_sdi_correlation", "SDI 相关性 LOESS 拟合图")

#' 贝叶斯年龄-时期-队列（BAPC）未来预测（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_bapc <- function(...) .emgbd_preview_notice("plot_bapc", "贝叶斯年龄-时期-队列（BAPC）未来预测")

#' 导出 Joinpoint 软件输入表（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
prep_gbd_joinpoint <- function(...) .emgbd_preview_notice("prep_gbd_joinpoint", "导出 Joinpoint 软件输入表")

#' GBD 分段回归 Joinpoint 趋势图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_joinpoint <- function(...) .emgbd_preview_notice("plot_gbd_joinpoint", "GBD 分段回归 Joinpoint 趋势图")

#' NCI 年龄-时期-队列（APC）正交模型（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_apc <- function(...) .emgbd_preview_notice("plot_gbd_apc", "NCI 年龄-时期-队列（APC）正交模型")

#' GBD 自动 ARIMA 时间序列预测（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_arima <- function(...) .emgbd_preview_notice("plot_gbd_arima", "GBD 自动 ARIMA 时间序列预测")

#' Das Gupta 三因素分解分析（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_decomposition <- function(...) .emgbd_preview_notice("plot_gbd_decomposition", "Das Gupta 三因素分解分析")

#' 跨国健康不平等 SII 与集中指数 CI（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_inequality <- function(...) .emgbd_preview_notice("plot_gbd_inequality", "跨国健康不平等 SII 与集中指数 CI")

#' DEA 效率前沿分析（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_frontier <- function(...) .emgbd_preview_notice("plot_gbd_frontier", "DEA 效率前沿分析")

#' GBD 归因危险因素分析图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_risk <- function(...) .emgbd_preview_notice("plot_gbd_risk", "GBD 归因危险因素分析图")

#' 多危险因素联合人群归因分数 CPAF（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
calc_gbd_paf <- function(...) .emgbd_preview_notice("calc_gbd_paf", "多危险因素联合人群归因分数 CPAF")

#' 危险因素冲积流图 Alluvial（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_risk_alluvial <- function(...) .emgbd_preview_notice("plot_gbd_risk_alluvial", "危险因素冲积流图 Alluvial")

#' 危险因素跨国相关性网络图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_risk_network <- function(...) .emgbd_preview_notice("plot_gbd_risk_network", "危险因素跨国相关性网络图")

#' SDI 与危险因素归因热图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_sdi_heatmap <- function(...) .emgbd_preview_notice("plot_gbd_sdi_heatmap", "SDI 与危险因素归因热图")

#' 危险因素变化瀑布拆解图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_waterfall <- function(...) .emgbd_preview_notice("plot_gbd_waterfall", "危险因素变化瀑布拆解图")

#' PCA 医疗护理质量指数 QCI 与 GDR（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
calc_gbd_qci <- function(...) .emgbd_preview_notice("calc_gbd_qci", "PCA 医疗护理质量指数 QCI 与 GDR")

#' QCI 与 GDR 全球地图及分布图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_qci <- function(...) .emgbd_preview_notice("plot_gbd_qci", "QCI 与 GDR 全球地图及分布图")

#' MPR 与 CFI 性别差异 Z 检验（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
calc_gbd_mpr_cfi <- function(...) .emgbd_preview_notice("calc_gbd_mpr_cfi", "MPR 与 CFI 性别差异 Z 检验")

#' MPR 全球空间分布地图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_mpr_map <- function(...) .emgbd_preview_notice("plot_gbd_mpr_map", "MPR 全球空间分布地图")

#' CFI 性别比对比图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_cfi_ratio <- function(...) .emgbd_preview_notice("plot_gbd_cfi_ratio", "CFI 性别比对比图")

#' 全球区域/国家 EAPC 层次聚类图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_cluster <- function(...) .emgbd_preview_notice("plot_gbd_cluster", "全球区域/国家 EAPC 层次聚类图")

#' 多病因负担排序条形图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_cause_bar <- function(...) .emgbd_preview_notice("plot_gbd_cause_bar", "多病因负担排序条形图")

#' 年龄-性别-病因堆叠金字塔图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_gbd_stacked_pyramid <- function(...) .emgbd_preview_notice("plot_gbd_stacked_pyramid", "年龄-性别-病因堆叠金字塔图")

#' 简略寿命表与去死因预期寿命增益（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
calc_life_table <- function(...) .emgbd_preview_notice("calc_life_table", "简略寿命表与去死因预期寿命增益")

#' Arriaga 预期寿命差异分解图（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_arriaga_decomp <- function(...) .emgbd_preview_notice("plot_arriaga_decomp", "Arriaga 预期寿命差异分解图")

#' 宏观经济统计生命福利损失 VLW 计算（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
calc_economic_vlw <- function(...) .emgbd_preview_notice("calc_economic_vlw", "宏观经济统计生命福利损失 VLW 计算")

#' VLW 占 GDP 比重地图与敏感性图表（easyMedGBD 正式版完整功能）
#' @param ... 函数参数（完整文档见正式版 easyMedGBD）。
#' @return 提示获取完整正式版。
#' @export
plot_economic_vlw <- function(...) .emgbd_preview_notice("plot_economic_vlw", "VLW 占 GDP 比重地图与敏感性图表")
