# 万能青年旅店 · 冀西南林路行

八首歌的非官方乐队扒谱，按专辑顺序整理。每首都有可编辑的 **Logic Pro 工程**、**Guitar Pro 5 总谱**和 **Type 1 多轨 MIDI**。从《早》的六重奏到《郊眠寺》的弦乐尾声，谱面合计 100 条演奏轨、42,899 个起音。

[下载整张专辑的工程与谱子](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/heads/main.zip) · [只看 GP5](GP5/) · [只看 MIDI](MID/) · [打开工程的方法](#打开-logic-工程)

**[下载八首乐谱（GP5 修订版和 GP 备选版，ZIP）](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/guitarpro-20261225.zip)**

2026-12-25 更新了八首谱的 MIDI 主通道和效果通道。请解压到新文件夹，先打开 `GP5` 内的谱。如果 Guitar Pro 8 打开或切换音轨时仍退出，可用乐谱包内 `GP` 文件夹的同名 `.gp` 看谱。备选版简化了复杂弯音和摇把曲线，未保留音量及声像自动化。Windows 版 Guitar Pro 8.1.5 b31 尚待实机复测。

## 曲目

单曲 ZIP 包含该曲工程、乐器采样、GP5、MIDI 和使用说明。下表的演奏轨数按 MIDI 统计，不计全局速度轨和 Logic 中的静音占位轨。

| 曲目 | 时长 | 演奏轨 | Logic 工程与谱子 | 单独下载 |
|---|---:|---:|---|---|
| 01 早 | 1:26 | 6 | [单曲 ZIP](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/track-01-v2.zip) | [GP5](GP5/01%20%E6%97%A9.gp5?raw=1) · [MIDI](MID/01%20%E6%97%A9.mid?raw=1) |
| 02 泥河 | 5:50 | 16 | [单曲 ZIP](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/track-02-v2.zip) | [GP5](GP5/02%20%E6%B3%A5%E6%B2%B3.gp5?raw=1) · [MIDI](MID/02%20%E6%B3%A5%E6%B2%B3.mid?raw=1) |
| 03 平等云雾 | 1:26 | 7 | [单曲 ZIP](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/track-03-v2.zip) | [GP5](GP5/03%20%E5%B9%B3%E7%AD%89%E4%BA%91%E9%9B%BE.gp5?raw=1) · [MIDI](MID/03%20%E5%B9%B3%E7%AD%89%E4%BA%91%E9%9B%BE.mid?raw=1) |
| 04 采石 | 8:55 | 17 | [单曲 ZIP](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/track-04-v6.zip) | [GP5](GP5/04%20%E9%87%87%E7%9F%B3.gp5?raw=1) · [MIDI](MID/04%20%E9%87%87%E7%9F%B3.mid?raw=1) |
| 05 山雀 | 3:19 | 13 | [单曲 ZIP](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/track-05-v3.zip) | [GP5](GP5/05%20%E5%B1%B1%E9%9B%80.gp5?raw=1) · [MIDI](MID/05%20%E5%B1%B1%E9%9B%80.mid?raw=1) |
| 06 绕越 | 2:45 | 11 | [单曲 ZIP](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/track-06-v3.zip) | [GP5](GP5/06%20%E7%BB%95%E8%B6%8A.gp5?raw=1) · [MIDI](MID/06%20%E7%BB%95%E8%B6%8A.mid?raw=1) |
| 07 河北墨麒麟 | 11:29 | 17 | [单曲 ZIP](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/track-07-v7.zip) | [GP5](GP5/07%20%E6%B2%B3%E5%8C%97%E5%A2%A8%E9%BA%92%E9%BA%9F.gp5?raw=1) · [MIDI](MID/07%20%E6%B2%B3%E5%8C%97%E5%A2%A8%E9%BA%92%E9%BA%9F.mid?raw=1) |
| 08 郊眠寺 | 9:41 | 13 | [单曲 ZIP](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/track-08-v2.zip) | [GP5](GP5/08%20%E9%83%8A%E7%9C%A0%E5%AF%BA.gp5?raw=1) · [MIDI](MID/08%20%E9%83%8A%E7%9C%A0%E5%AF%BA.mid?raw=1) |

## 打开 Logic 工程

1. 在 Mac 上下载整包或单曲 ZIP，解压到准备用来工作的目录。保留 `.logicx` 包的内部结构。网页版点击工程目录只能看到包内文件。
2. 进入 `Logic` 文件夹。如果希望预先定位所有打包的采样，请先查看 `Prepare.command`，然后在这个目录打开终端并运行下面的命令。

   ```sh
   /usr/bin/perl ./Prepare.command
   ```

3. 打开新生成的 `Ready` 目录中的 `.logicx`。脚本只读原包，制作工作副本并按当前目录重写 Sampler 的采样路径。无需联网或管理员权限。已有 `Ready` 目录时会退出，以保护编辑成果。
4. 也可以直接打开原包。若 Logic 提示寻找自制采样，在 Finder 中右键工程，选“显示包内容”，定位到 `Media/Samples`。若缺少 SoCal 鼓组、Steinway 钢琴、管弦乐音色或 Space Designer 脉冲响应，请在 Logic 声音资源库中安装相应内容。

工程制作环境为 Logic Pro X 10.5.1。发布包保留原速、变拍和弯音数据。已检查工程结构、轨道事件和采样引用，尚未在另一台 Mac 上逐曲试听。首次打开建议先另存副本。

### 人声与音色

《泥河》《采石》《山雀》《河北墨麒麟》《郊眠寺》的 `Original Vocal` 轨保留触发位置，关联的 `Mute_*.wav` 是全零静音文件。公开包没有原唱录音、分离的人声或混音母带。可自行录唱，或参考 MIDI 的人声旋律。工程中的 `Guide Off` 和 `Harmony Off` 默认关闭，使用时需同时检查推子和 MIDI CC7 音量。

《采石》的尾奏可以分别独听第 14 轨 Feedback 和第 15 轨 Noise。前者用吉他音色叠加泛音，后者用滤波噪声配合力度和声像变化。《河北墨麒麟》采用 Solo 2 精修版，快速连音可从第 314 小节查看。

### 谱面与工程

- 排练和看指法可用 GP5。连音、滑音和谱面节奏按可读性整理，具体指法供参考。
- MIDI 使用 960 PPQ。导入 DAW 时一并读取速度图。更换软音源后请确认弯音范围，尤其是滑棒吉他声部。
- Logic 工程保留音色、插件、混音和控制数据。不同的音色库安装情况会影响回放。可用 [SHA-256 清单](SHA256SUMS) 核对下载。

## 署名与许可

原作与演奏归万能青年旅店及相应权利人。本项目由 [HViktorTsoi](https://github.com/HViktorTsoi) 整理和发布，与乐队及唱片公司无官方关联。《采石》以发布者原先制作的 MIDI 为基础。扒谱、音色制作和工程整理使用了 Codex 辅助。

对发布者有权许可的新增扒谱、编配、工程编辑及原创音色，采用 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.zh-hans)。复用时请注明项目名称、作者和链接，说明改动，并以相同许可分享改编成果。该许可不授予原作品、录音或其他第三方素材的权利。详见 [许可全文](LICENSE) 和 [音色与第三方说明](ThirdParty/README.md)。

如发现错音、节拍问题或音色缺失，欢迎在 Issues 中写明曲目、小节、轨名、使用的软件版本和复现步骤。
