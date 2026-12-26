# 板凳侠

![板凳侠的庙口。石狮子扛着长凳，身后是三层地宫。](proof/front.jpg)

[试六招](https://xingyunruoshui.github.io/tidepost-arcade/bench/#one)　·　[网页看完整一局](https://xingyunruoshui.github.io/tidepost-arcade/bench/preview.mp4)　·　[对照题面逐项验收](review/requirements.md)

## 拿到这一题后

| 要核对的内容 | 打开哪里 | 能看到什么 |
|---|---|---|
| 1　完整开发题 | [原始需求](brief/下凳.txt)、[起始工程](starter/project.godot)、[参考成品](reference/project.godot) | 用下文的 Godot 4.5.1 分别导入。起始版展示 40 格分件，参考版进庙口 |
| 2　能运行、能玩、能通关 | 在参考版的庙口按 B 试凳，再按 Esc 和 F 重放。回车可以接手 | [第 14 回合](proof/step14.jpg)画面中的竖凳已能挡箭。[结算](proof/step90.jpg)时走完三层，带出三枚铃 |
| 3　可执行测试与 Agent 试玩评分 | [八项行为检查](reference/verify/checks.gd) 和 [百分制试玩单](review/score.md) | 可自动复算规则和示范局。人机交互另按试玩单记录 |
| 4　原始需求对应的达标条件 | [R1–R8 对照表](review/requirements.md)、[六种对照局面](review/trials.md) | 逐项查起始状态、操作、预期与记录。第 15 回合还可做[三路复算](proof/fork.txt) |
| 5　工程、素材、许可 | [来源与授权](SOURCES.md)、[绘图源文件](linework/)、[开发改动与试玩反馈](review/notes.md) | 查阅原创范围、AI 训练及评测许可、工具与字体边界。Godot 许可和组件版权在根目录 |

发给答题人时只取题面、起始工程、运行办法和相应的素材许可。评测方保留参考答案、通关输入、检查程序与评分表。

庙口的弓手已经拉满弦。你有一条三格长的红漆板凳。转九十度，还是等一拍？

[看一局通关](proof/run.mp4)　·　[同一支箭，原地等](proof/hold.mp4)　·　[换成转凳](proof/turn.mp4)　·　[分件台](proof/starter.jpg)

这是一道中等难度的 Godot roguelike 地牢开发题。答题人可以按题面设计自己的界面与关卡。

## 运行环境

使用 [Godot 4.5.1 stable 标准版](https://godotengine.org/download/archive/4.5.1-stable/) 和 GDScript。实测 Windows x64、Compatibility、OpenGL 3.3。推荐横屏，逻辑画布 1440 × 900，默认窗口 1152 × 720。直接打开工程无需下载额外素材、插件、.NET、字体、导出模板或地图。默认静音，M 切换短促的木头与铜铃拟音。

解压到可写目录。在 Godot 项目管理器里导入 `reference/project.godot`，等待首次资源导入，按 F5。若只想查看起始条件，导入 `starter/project.godot`，左右选中分件，空格试横凳与竖凳。分件台不带关卡或战斗逻辑。

以下命令在本包根目录执行。将 `godot` 换成本机的 Godot 可执行程序路径，Windows 下可以使用同版 `_console.exe`。

```sh
godot --headless --path starter --import
godot --path starter
godot --headless --path reference --import
godot --path reference
```

## 最快看到结果的走法

1. 在庙口按 **B**，或点“试凳挡箭”。先按句号等一拍。七点体力掉成六点。按 R 回到同一局面，再按空格转凳，箭先撞上凳头。体力保留七点，挡箭一次。
2. 按 Esc 回到庙口。按 **F** 观看 002718 局。从记录中的首个动作开始，仍由普通游戏逻辑逐回合处理。可切换快放、停下或用回车接手。当场作出不同选择，余下的示范操作不再自动执行。
3. 自己玩时按回车开锣，WASD 或方向键移动，空格转凳，C 收放，句号等一拍。看见红色格子，下一次有效操作才会落招。先拿铃，再走进门。前两层在门口用 1 或 2 挑本领，第三层打掉守钟王，站到掉落的铃上再离开。
4. H 翻说明，方向键或空格翻页。P 暂停，暂停页按 R 原种重开，退格回庙口。结束后 V 重看本局，R 原种重来，N 换种。手机横屏或鼠标可以直接点界面。回放只留在当前运行进程里。

## 如何复核

```sh
godot --headless --path reference --script res://verify/checks.gd
godot --headless --path reference --script res://verify/log.gd
```

第一行是对参考版预设操作的 8 项判定。失败时程序返回非零。第二行输出示范的输入与逐步状态。可对照 [实际输出](proof/checks.txt) 与 [90 步记录](proof/route.csv)。有两步选本领不扣回合。88 回合，击退 14，挡箭 6，转凳横扫 9 次，铜铃 3，剩 7 点体力，彩头 759。这里给出的是本版示范记录，其他符合题面的实现不必走出同一分数。

要重做六处局面的单步比较，在首次导入完参考工程后执行下面这行。需要图形窗口。导出的 18 张 WebP 及 compare.json 放到 `proof/my_trials`，再次运行会覆盖这个目录的同名结果。

```sh
godot --path reference --resolution 1440x900 --script res://verify/trials.gd
```

[六种局面及判定](review/trials.md)　[试玩评分单](review/score.md)　[开发轨迹与改动](review/notes.md)　[来源与授权](SOURCES.md)

## 第 15 回合怎样复算

```sh
godot --headless --path reference --script res://verify/fork.gd
```

局号 002718，重复同样的前十四步，竖凳已经迎着箭道。下移一步和原地等都会保留 7 点体力。若转回横凳，站位虽没变，体力却降到 6。见[三行实测](proof/fork.txt)。
