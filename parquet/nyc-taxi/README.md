# NYC TLC Trip Record Data

纽约市出租车与礼车委员会（TLC）发布的行程记录，按月拆分为多个 parquet 文件，是最经典的多文件 parquet 数据集。

- 官方页面: https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page
- 数据字典: https://www.nyc.gov/assets/tlc/downloads/pdf/data_dictionary_trip_records_green.pdf
- 下载地址模板: `https://d37ci6vzurychx.cloudfront.net/trip-data/{type}_tripdata_{YYYY}-{MM}.parquet`

## 数据目录

`green/` 目录存放 Green Taxi 月度文件（约 1.3 MB/月）。数据文件不纳入版本控制，目录内的 `.gitignore` 同时声明了文件名规则 `green_tripdata_YYYY-MM.parquet`，需要时用下载脚本拉取。

## 下载脚本

```bash
./download.sh [类型] [年份] [起始月] [结束月]
```

| 类型 | 说明 | 单月大小 |
| --- | --- | --- |
| `green`（默认） | Green Taxi | 约 1.3 MB |
| `yellow` | Yellow Taxi | 约 50 MB |
| `fhv` | For-Hire Vehicle | 约 15 MB |
| `fhvhv` | High Volume FHV（Uber/Lyft 等） | 约 470 MB |

```bash
./download.sh                    # green 2024 全年
./download.sh yellow 2024 1 3    # yellow 2024 年 1–3 月
```

文件保存到脚本所在目录的 `<类型>/` 下；已存在的文件会跳过。

## 查询示例

```bash
uv run --with duckdb python -c "
import duckdb
print(duckdb.sql(\"select count(*) from 'green/*.parquet'\").fetchall())
"
```
