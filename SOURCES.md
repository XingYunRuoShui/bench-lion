# 本件材料及可用范围

《板凳侠》由 TidepostLab 使用 AI 辅助原创制作。一道 Godot 中等难度 roguelike 地牢开发题。庙门、石狮、长凳和年节花纹取意于常见生活器物与民俗，不照搬已有游戏、影视角色、标志或客户内部材料。

| 交付内容 | 来源与依赖 |
|---|---|
| brief、review、README | 本作自拟委托、评分单、规则解释、开发与试玩记录 |
| starter、reference 的 TSCN、GDScript、图集及材质 | 本次编写。两份项目共享素材与基础画图方法，起始版不含地宫逻辑、通关指令或试场结果 |
| linework | 本件的原创绘制脚本。长凳、地砖、铜铃、主角、四种怪、出生画面和标题字形按路径与几何独立绘制。固定说明文字由本机已安装的 Windows 中文及拉丁系统字体渲染为图，未提供字体文件。游戏不读取这些本地字体 |
| 音响 | `reference/code/knock.gd` 运行时合成短促的碰撞、扫风、木头和金属声。没有音乐、第三方录音、角色对白或网购素材 |
| proof | 本次 Godot 执行产生的游戏画面、局面、动作和结果，FFmpeg 封装静音 H.264。没有虚构真人测试、项目资历或第三方评价 |
| Godot 4.5.1 stable 标准版 | [版本来源](https://godotengine.org/download/archive/4.5.1-stable/)、[使用说明](https://docs.godotengine.org/en/4.5/about/complying_with_licenses.html)。附 [Godot MIT 许可](GODOT-LICENSE.txt) 和 [组件版权与许可](GODOT-COPYRIGHT.txt)，取自同版上游。工程包不分发 Godot 可执行文件 |
| 制图与编码工具 | [Node.js](https://nodejs.org/)、[@napi-rs/canvas 1.2.1](https://www.npmjs.com/package/@napi-rs/canvas)、[FFmpeg](https://ffmpeg.org/legal.html)。仅生产时调用，工具和依赖库不随包分发 |

本件未嵌入网络账号、公司生产数据、有效凭证、真实玩家隐私或第三方游戏素材。客户可就制作方有权许可的本题原创内容，包括题面、程序、美术、动作、音响生成代码、示范输入、录制画面、记录与验收文件，保存、复制、运行、修改、改编和加工，用于 AI 模型训练、评测、测试与衍生题目制作。这里的作品为二维图形游戏。第三方工具及系统字体依各自许可使用，本说明不转授工具本身的权利。
