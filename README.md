# 万能青年旅店 · 07 河北墨麒麟

[《冀西南林路行》全专辑及其他七首](https://github.com/HViktorTsoi/Jixinan-Linluxing)

本包包含本曲的 Logic Pro 工程、Guitar Pro 总谱与多轨 MIDI。打开前请完整解压。

## 打开乐谱

本包中的 GP5 已修订 MIDI 通道。请解压到新文件夹，先打开 `GP5` 内的谱。如果 Guitar Pro 8 打开或切换音轨时仍退出，可用[八首乐谱包](https://github.com/HViktorTsoi/Jixinan-Linluxing/archive/refs/tags/guitarpro-20261225.zip)内 `GP` 文件夹的同名 `.gp` 看谱。备选版简化了复杂弯音和摇把曲线，未保留音量及声像自动化。Windows 版 Guitar Pro 8.1.5 b31 尚待实机复测。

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
