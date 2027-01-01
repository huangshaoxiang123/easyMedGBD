# easyMedGBD: IHME Global Burden of Disease (GBD 2023 / 2021) Workbench in R

[![R >= 4.1](https://img.shields.io/badge/R-%3E%3D%204.1-276DC3.svg)](https://www.r-project.org/)
[![Version](https://img.shields.io/badge/version-1.0.0-0F766E.svg)](./CHANGELOG.md)
[![Database](https://img.shields.io/badge/IHME%20GBD-2023%20%2F%202021-1D4ED8.svg)](#core-modules)
[![Edition](https://img.shields.io/badge/GitHub-Community%20Preview%20Edition-16A34A.svg)](#editions-and-full-package)

> **中文简介**：`easyMedGBD` 是面向临床医学、护理学与流行病学科研人员开发的 **IHME 全球疾病负担数据库（GBD 2023 / GBD 2021）独立一站式 R 语言统计建模与 SCI 制图工作台**。内置离线 2023/2021 SDI 社会人口指数、标准人口权重、204 国标准地点词典、8 子区域世界地图底图与世界银行 WDI 宏观经济面板，覆盖 GBD 多源清洗与四级地理拆分、任意年龄段 ASR 重算、EAPC 投稿级双层表头 Word 三线表、204 国世界地图、SDI 相关性、DEA 前沿分析、跨国健康不平等（SII/RII/集中指数）、Das Gupta 三因素分解、Joinpoint 分段回归、NCI APC 正交模型、ARIMA 与 BAPC 贝叶斯预测、QCI/GDR 护理质量指数、MPR 与 CFI 性别 Z 检验、联合归因分数 CPAF、风险冲积流图与跨国网络图、去死因寿命表/Arriaga 预期寿命分解以及宏观经济统计生命福利损失（VLW）等 **37 项核心分析能力**。
>
> **English Summary**: `easyMedGBD` is a standalone, offline-ready R package for **IHME Global Burden of Disease (GBD 2023 / 2021)** epidemiological research and publication-grade visualization. Bundled with offline SDI indices, standard population weights, 204-country harmonization dictionaries, 8-subregion world map geometries, and World Bank WDI macroeconomic panels, it covers multi-file GBD ingestion, custom-age ASR recalculation, Word three-line Table 1 with EAPC, 204-country choropleth maps, SDI LOESS correlations, DEA frontier analysis, SII/RII health inequality, Das Gupta three-factor decomposition, segmented Joinpoint & NCI APC models, ARIMA/BAPC forecasts, QCI/MPR/CFI indices, combined PAF (CPAF) alluvial & network plots, cause-deleted life tables / Arriaga decomposition, and Value of Lost Welfare (VLW) economic burden estimation.

本 GitHub 公开仓库提供 **`easyMedGBD` 社区免费体验版（Community Preview Edition）**（内置合成示例数据 `gbd_demo_data` + `read_gbd()` + `gbd_filter()`）、全套实测顶刊成图画廊、脱敏端到端调用代码与 GBD 2023 高频避坑问答（FAQ）。

---

## Real Publication-Grade Gallery / 实测顶刊成图展示

以下全部统计图表均由 `easyMedGBD` 基于真实 GBD 2023 数据直接代码生成（300-600 DPI）：

| 204 国 8 子区域世界地图 (`plot_worldmap`) | 跨国健康不平等 SII 与集中指数 (`plot_gbd_inequality`) |
| :---: | :---: |
| ![GBD 2023 204-Country World Map](assets/fig01_gbd_worldmap_2023.png) | ![Cross-National Health Inequality SII](assets/fig02_gbd_inequality_sii.png) |

| 21 区域 SDI 相关性 LOESS 拟合 (`plot_sdi_correlation`) | 医疗护理质量指数 QCI 全球分布地图 (`plot_gbd_qci`) |
| :---: | :---: |
| ![GBD 2023 SDI Correlation](assets/fig03_gbd_sdi_correlation.png) | ![Quality of Care Index QCI Map](assets/fig04_gbd_qci_map.png) |

| 贝叶斯年龄-时期-队列 BAPC 预测至 2038 (`plot_bapc`) | 分性别 Joinpoint 分段回归趋势 (`plot_gbd_joinpoint`) |
| :---: | :---: |
| ![BAPC Bayesian Forecast to 2038](assets/fig05_gbd_bapc_forecast.png) | ![Segmented Joinpoint Trend by Sex](assets/fig06_gbd_joinpoint_trend.png) |

---

## Core Modules / 四大核心模块与 37 项函数总览

| 模块 | 代表函数与核心能力 |
|---|---|
| **1. 数据读取、地理拆分、ASR 与三线表** | `read_gbd()`（**体验可用**）、`gbd_filter()`（**体验可用**）、`calculate_asr()`、`calculate_asr_multi()`（任意自定义年龄段重算 ASIR/ASMR/ASDR）、`generate_tableone()`（含 EAPC 95% CI 的投稿级双层表头 Word 三线表） |
| **2. 全球地图、SDI 与核心图表** | `plot_worldmap()`（204 国 8 子区域详图拼接）、`plot_trend()`、`plot_line_chart()`、`plot_bilateral()`、`plot_dual_axis()`、`plot_sdi_correlation()`、`plot_gbd_cluster()`、`plot_gbd_cause_bar()`、`plot_gbd_stacked_pyramid()` |
| **3. 流行病学高阶建模与预测** | `plot_gbd_decomposition()`（Das Gupta 三因素分解）、`plot_gbd_inequality()`（SII / RII / 集中指数）、`plot_gbd_frontier()`（DEA 前沿分析）、`prep_gbd_joinpoint()` / `plot_gbd_joinpoint()`、`plot_gbd_apc()`（NCI APC 正交模型）、`plot_gbd_arima()`、`plot_bapc()` |
| **4. 危险因素、QCI/MPR/CFI、寿命表与 VLW** | `plot_gbd_risk()`、`calc_gbd_paf()`（联合归因 CPAF）、`plot_gbd_risk_alluvial()`、`plot_gbd_risk_network()`、`plot_gbd_sdi_heatmap()`、`plot_gbd_waterfall()`、`calc_gbd_qci()` / `plot_gbd_qci()`、`calc_gbd_mpr_cfi()` / `plot_gbd_mpr_map()` / `plot_gbd_cfi_ratio()`、`calc_life_table()` / `plot_arriaga_decomp()`、`calc_economic_vlw()` / `plot_economic_vlw()` |

---

## 30-Second Quick Start / 30 秒安装与免费体验

```r
# 1. 安装 GitHub 社区免费体验版
remotes::install_github("huangshaoxiang123/easyMedGBD")

library(easyMedGBD)

# 2. 使用内置合成 GBD 10 列长表体验读取拆分与多维筛选
data(gbd_demo_data)
split_res <- read_gbd(gbd_demo_data)
sub_df <- gbd_filter(split_res$global_sdi, measures = "Incidence", metrics = "Rate", sexes = "Both")
head(sub_df)

# 3. 速查全部 37 项核心分析函数与授权说明
show_easyMedGBD_functions()
gbd_license_plans()
```

完整脱敏调用流程见：
- [examples/01_gbd_core_tables_and_maps.R](examples/01_gbd_core_tables_and_maps.R) — GBD 2023 数据读取、自定义年龄段 ASR、Word 三线表、204 国世界地图与 SDI 相关性
- [examples/02_gbd_advanced_models_and_vlw.R](examples/02_gbd_advanced_models_and_vlw.R) — Das Gupta 分解、健康不平等、DEA 前沿、BAPC 预测、QCI/MPR/CFI、CPAF 与 VLW 经济损失

---

## Frequently Asked Questions (FAQ) / 高频问答

> 更多深度方法学避坑指南见 [docs/FAQ.md](docs/FAQ.md)。

### Q1: GBD 2023 官网只下载了特定年龄段（如 55+ 或 15-49 岁）怎么算年龄标准化率（ASR）？
IHME 官网对自定义年龄段（如 55+、20-49 岁早发肿瘤）不直接提供现成 ASR。`easyMedGBD` 内置 GBD 2023 与 GBD 2021 官方标准人口权重，调用 `calculate_asr()` 或 `calculate_asr_multi()` 即可自动按 5 岁组加权重算精确 ASR 与 95% UI，并无缝接入 `generate_tableone()` 生成投稿级 Word 三线表。

### Q2: 正式版授权怎么激活？升级 R 或更新包后需要重新激活吗？
`easyMedGBD` 完整正式版采用**统一单档永久授权**（绑定设备数字签名，不拆档位）。通过 `gbd_license_request()` 获取设备申请文件并激活后即永久解锁全部 37 项功能与内置参考底库（2023/2021 SDI、标准人口权重、204 国地点词典、8 子区域世界地图与 WDI 面板），升级 R 或更新包无需重复激活。

---

## Editions and Full Package / 版本与获取方式

| 版本 | 说明 |
|---|---|
| **Community Preview** *(本 GitHub 免费版)* | 开源免费：内置 `gbd_demo_data` + `read_gbd()` + `gbd_filter()` + 全部 37 项函数目录 |
| **easyMedGBD Full Edition** *(统一单档永久全功能)* | **统一单档永久全功能授权**（设备绑定数字签名、不拆档位、一档解锁全部 37 项 GBD 2023/2021 建模与制图功能及内置参考底库） |

- **作者工作微信**：`yuexin554839`（备注：`GitHub easyMedGBD`）
- **问题交流**：欢迎在 [Issues](https://github.com/huangshaoxiang123/easyMedGBD/issues) 留言

> **同系列医学科研 R 包矩阵**：[easycdc](https://github.com/huangshaoxiang123/easycdc)（CDC WONDER + GBD + GCO 三库合集） | [easyMedGCO](https://github.com/huangshaoxiang123/easyMedGCO)（IARC GLOBOCAN / COT / CI5 / WHO） | [easyinspire](https://github.com/huangshaoxiang123/easyinspire)（PhysioNet INSPIRE 围术期数据库） | [easyMedML](https://github.com/huangshaoxiang123/easyMedML)（四轨临床机器学习预测模型）
