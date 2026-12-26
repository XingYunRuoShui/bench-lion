# 需要改画的时候

成品可以直接运行。此处另留绘图过程，便于调整某一只怪的耳朵、凳面花纹或标题笔画。

制作环境为 Windows，Node.js，@napi-rs/canvas 1.2.1，使用本机已有的 simkai、msyhbd、simhei、consolab。未分发字体文件。仅在自己有可用字体和制图环境时才需运行这一组。没有对应字体可以改 `ink.cjs` 里的字体注册表。不同字体的字宽会改变字牌排布，请把重新生成的字牌图和索引表配套使用。

在本目录依次执行 `node toys.cjs`、`node palace.cjs`、`node slips.cjs`。作品另写到 my_prints，不会覆盖任何一个 Godot 工程。第一次是 8 列 × 5 行的分件图，第二次读取分件图画门脸与地宫的边框，最后一次画固定文字与索引。预览 PNG 不供运行时读取。替换项目里的 `tiles.webp`、`fair.webp`、`hall.webp` 或成对替换 `names.png` 与 `names.gd` 后重新导入即可。
