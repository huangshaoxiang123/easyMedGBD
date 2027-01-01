# easyMedGBD 常见问题与 GBD 2023 避坑指南 (FAQ)

## 1. GBD 2023 与 GBD 2021 国家名称拼写不一致导致世界地图大面积变灰怎么办？
GBD 不同版本中部分国家名称存在细微差异（如 Turkey / Türkiye、Czechia / Czech Republic、United States / United States of America）。`easyMedGBD` 正式版内置完整 204 国标准地点词典，在 `read_gbd()` 与 `plot_worldmap()` 中自动对齐地名，确保 204 国与 8 个子区域详图完整填色不漏国。

## 2. 如何做“早发（15-49 岁）”或“老年（65+ / 55+）”亚群的 GBD 标化率与 EAPC 三线表？
在 GBD Results Tool 下载对应 5 岁年龄段分层的 Rate 与 Number 数据后，使用 `calculate_asr()` 按官方 GBD 2023/2021 标准人口权重重算该年龄段的 Age-Standardized Rate，再传给 `generate_tableone()` 即可一键生成含 1990 与 2023 病例数、标化率及 EAPC（95% CI）的投稿级双层表头 Word 三线表。

## 3. 没有全球协作者资格，用 GBD 发区域或国家级分析论文怎么做？
`easyMedGBD` 的全部核心与高阶函数（含 `generate_tableone`、`plot_trend`、`plot_dual_axis`、`plot_gbd_decomposition`、`plot_gbd_joinpoint`、`plot_gbd_apc`、`plot_bapc`、`calc_life_table`、`plot_arriaga_decomp`）均原生支持筛选单一国家（如 China、USA）或单一地理大区（如 East Asia、High-income North America、EU27）进行深度专题分析。

## 4. 正式版授权怎么激活？是否依赖云端？
`easyMedGBD` 采用纯本地离线 Ed25519 单档永久授权（不连接任何云端服务器，医院内网/校园网零障碍）。激活只需 3 步：`gbd_license_request()` 生成 `MG1-` 申请文件 -> 发送给作者工作微信 **`yuexin554839`** -> 收到 `.easyMedGBD-license` 后运行 `gbd_activate()` 即可永久解锁全部 37 项功能。
