# Tesla apviz 车模 Model Y 适配合集

Model 3（Intel Atom / MCU2）apviz 自车模型适配到 Model Y（Intel Atom / MCU2）的订阅仓库，
供 MCU2 车模管理器添加自定义订阅使用：

https://github.com/eli1ovegan-ctrl/tesla-apviz-models-u9

适配方法：资产逐字节不变，只把场景 `Ego/3/Model_3.tscn` 改名
`Ego/Y/Model_Y_High.tscn`、根脚本换 `Model_Y.gd`（参考 torobucks 的 F1 Model Y 版）。
基线原厂包 sha256 `de19bdb307f9d75a5684745602d7da0356d2a789592e6d827d0462460f74bcce`
（2026.26.300.12）。**全部未装车验证**，管理器有出帧检查与失败自动回原厂，建议 P 挡操作。

## 模型（8 款）

| id | 模型 | 来源 |
|---|---|---|
| cybertruck-pj | Cybertruck | pjaxcn/tesla-apviz-models v1.3 |
| ae86-pj | Toyota AE86 Trueno (Initial D) | pjaxcn/tesla-apviz-models v1.5 |
| harrier-pj | Harrier GR7 鹞式战斗机 | pjaxcn/tesla-apviz-models v1.7 |
| roadster2-y | Roadster 2 白色 | pjaxcn/tesla-apviz-models v5.1 |
| roadster2hd-y | Roadster 2 白色 高清 | pjaxcn/tesla-apviz-models v1.0 |
| 911ts-y | Porsche 911 Turbo S | wzy910121/tesla-apviz-models v1.0 |
| gt3r-y | Porsche 911 GT3 R | wzy910121/tesla-apviz-models v1.0 |
| labubu-y | Labubu 涂装（实验） | dajinjina/my-apviz-models v1.0 |

**labubu-y 为实验包**：换肤贴图原按 Model 3 车身 UV2 绘制，贴到 Model Y 可能错位，
离线无法验证对齐效果，装车后请自行确认。

资产版权归各源作者（清单 author 字段保留署名），个人非商业使用。

注：本仓库原有的仰望 U9 两款（u9red / u9redblack）因问题较多已移除，
仓库现只保留以上 8 款 Model Y 适配模型，订阅地址不变。
