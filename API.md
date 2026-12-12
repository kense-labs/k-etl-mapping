# 字段转换规则接口草案

建议导入名为 `etl_mapping`。以下为讨论用伪签名，未承诺 K ABI。

```text
map_fields(input, options) -> Result
mapping_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 记录批次及检查点，首个夹具使用「为字段转换规则构造最小有效记录批次及检查点，调用 map_fields。对照组覆盖分两批导入后重复最后一批」 |
| 成功 | 返回转换记录及进度，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。失败时保留最后确认位置 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
