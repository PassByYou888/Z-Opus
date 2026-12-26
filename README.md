# Z-Opus

> **Z 系开源项目导航**：本项目属于 Z 系开源生态。项目入口 [zpascal.net/capabilities.html?cat=media](https://zpascal.net/capabilities.html?cat=media) · 能力与下载总览 [zpascal.net](https://zpascal.net/) · 桌面工作台 [Z-Studio](https://zpascal.net/zstudio.html) · 开源主页 [GitHub @PassByYou888](https://github.com/PassByYou888) · 问题反馈 [Issues](https://github.com/PassByYou888/Z-Opus/issues)

> 中文版：[README.md](README.md) | English version: [README_en.md](README_en.md)

> **开发理念：以人类为中心，借助 AI 的力量。** 老张的所有项目都坚持这一原则：离开 AI 之后，人类仍然可以胜任并接手现有的开发。例如，你现在使用一个仓库的代码继续开发，可以完全脱离 AI，依靠源码、文档和常规工程流程独立完成；AI 只是加速开发的力量，不是接手项目的门槛。

**一个独立的纯 Pascal Opus（CELT-only）与 Ogg Opus 编解码库，只依赖标准 RTL，兼容 FPC 3.2.2 与 Delphi 13（Windows x64 已验证），采用 MIT + BSD-3-Clause 许可。**

---

## 这个仓库有什么用

- **纯 Pascal 的 CELT-only 编解码**：实现 RFC 6716 的 CELT 子集（config 16–31、固定 48 kHz、mono/stereo、2.5/5/10/20 ms），提供 `TOpusEncoder` / `TOpusDecoder`，可直接编码、解码 Opus 数据包。
- **Ogg Opus 封装与流式接口**：实现 RFC 7845 的 `.opus` 读写（`OpusHead` / `OpusTags`、分页、CRC-32、pre-skip、EOS 裁剪、`OpusHead.OutputGain`），核心接口基于 `TStream`；另提供 WAV 与 raw PCM 辅助函数。
- **零框架依赖，复制即用**：只使用 `System`、`SysUtils`、`Classes`、`Math` 等标准 RTL，不依赖 Z 体系或外部 C 库；把 `src\` 连同 `.inc` 数据表整目录复制进工程即可。
- **双编译器、同一份源码**：FPC 3.2.2 / Lazarus 4.8 与 Delphi 13 共用同一套源码；Windows x64 下两个编译器的库测试均为 1369 passed / 0 failed，并附带正规 Lazarus 设计器演示台。
- **降低集成成本与 token 开销**：这是一个剥离后的完善组件，源码、接口、验证结论与演示都已就绪；接入新项目或让 AI 继续修改时，不需要重新阅读原有大体系。

### 适用场景

- 只需要 Opus 编码、解码或 `.opus` 读写能力的桌面工具、服务端组件、命令行工具或跨平台项目。
- 不想引入大型框架、Z 体系基础设施或外部 DLL / C 库的小型工程。
- 对部署体积、源码可控性、可审计性和 FPC / Delphi 双编译器兼容性敏感的项目。
- 作为学习 Opus CELT 位流、Ogg 封装或纯 Pascal 编解码实现的参考工程。

如果还需要容器封装、播放、采集、推流、多编解码器或业务能力，本仓库不承担这些职责，应选择更完整的体系，例如 **Z 系 MediaKit**（<https://github.com/PassByYou888/Z-MediaKit>）、**MiniAudio 的 Pascal 移植**（<https://github.com/PassByYou888/MiniAudioPortPascal>）或 **FFmpeg**（<https://ffmpeg.org/>）。Z-Opus 也可以作为这些体系底层的轻量 Opus 基础组件使用。

---

## 独立组件说明

Z-Opus 原本是 Z 系中深度绑定基础库的 `Z.Opus.*` 组件，使用 `Z.Define.inc`、`Z.Core`、`TCore_Stream` 等框架基础设施。经过 Pascal Unit Rewrite 改名与源码级剥离后，它成为一个独立小项目，可以直接复制、修改、分发并集成到任意 FPC / Delphi 工程中，不依赖也不再引入 Z 体系的任何单元。

---

## 算法、著作权与专利说明

> 本节不是法律意见。商业使用请结合所在法域咨询专业律师。

- **著作权与许可**：本仓库的原有封装、Ogg 容器实现、Demo 与文档由作者编写，按根目录 [`LICENSE`](LICENSE) 中的 **MIT** 协议发布（Copyright (c) 2026 老张），允许自由使用、修改、分发与商用，但须保留版权与许可声明。`src\` 中明确标注为 **libopus 1.5.2 移植**的 CELT 单元及由其生成的数据表属于 libopus 衍生作品，不能只按 MIT 重新授权，同时受 **BSD-3-Clause** 约束；完整条款、版权声明与专利链接见 [`LICENSE.libopus`](LICENSE.libopus)。BSD-3-Clause 要求源码与二进制再分发均保留版权声明、条件列表和免责声明，且不得以 Internet Society、IETF、IETF Trust 或具体贡献者名义为衍生品背书。
- **格式与实现**：实现对象是公开标准 **RFC 6716**（Opus 编解码）与 **RFC 7845**（Ogg Opus 封装）。本仓库只实现 CELT-only 子集，不实现 SILK / hybrid 模式，不提供 C API/ABI，也不链接 libopus 或其他 C 库；但 `src\` 的 CELT 代码与数据表是 libopus 1.5.2 的 Pascal 移植/生成衍生内容，须遵守前述 BSD-3-Clause。
- **算法**：Opus 涉及的数学与工程方法本身是公开的；著作权通常保护具体代码表达、静态表与生成数据，不延及抽象算法、数学公式或格式思想，不同法域的具体认定不同。本仓库的移植代码与数据表不是公有领域。
- **专利**：Opus 设计为免版税开放标准；官方许可说明指出，覆盖 Opus 所需的相关专利由 Xiph.Org、Microsoft、Broadcom 等以开放源码兼容、免版税的条款提供，许可自动授予，并带有防御性终止条件（对 Opus 使用者发起专利诉讼可能导致相关许可终止），详见 <https://opus-codec.org/license/> 与 [`LICENSE.libopus`](LICENSE.libopus) 中的 IETF IPR 链接。专利具有地域性和时效性，作者无法对任何国家或地区的专利状况作保证；计划大规模商业分发、硬件嵌入或进入专利活跃市场时，请自行检索专利或寻求法律意见。
- **名称与标识**：`Z-Opus` 用于表明这是一个独立实现，不代表 Xiph.Org、IETF、Mozilla、libopus 或任何标准组织的官方认证、赞助或背书，请勿以官方实现的名义宣传。
- **无担保**：本项目按“现状”提供，不提供任何明示或暗示担保，使用风险由使用者自行承担，详见 [`LICENSE`](LICENSE)。

---

## 仓库结构与使用

```text
src/                 核心源码：Opus.Types.pas、Opus.pas、Opus.Ogg.pas、内部 CELT 单元与 .inc 数据表
demo/                Pascal Make 脚本与 Lazarus 演示台
  pmmake.pms         工程生成脚本（discover，自动管理 .lpi / .dproj）
  OpusDemoCommon.pas 演示公共辅助
  OpusStudio/        LCL 正规窗体工程（.lpr + .pas + .lfm + .lpi）
  screenshots/       1 张 q50 JPG 界面截图（首页 README 末尾直接展示）
README.md            中文说明
README_en.md         英文说明
LICENSE              MIT 许可证（原有封装、Demo 与文档）
LICENSE.libopus      libopus 1.5.2 的 BSD-3-Clause 与专利链接
.gitignore           构建产物与中间文件忽略规则
```

**最小使用方式**：把 `src\` 整目录加入搜索路径（不要把 `.pas` 与 `.inc` 数据表拆开）。Lazarus 在工程的 Other Unit Files 中填相对路径（演示工程为 `..\..\src`），或命令行加 `-Fusrc`；Delphi 按作者习惯把 `src\` 的相对路径加入 IDE 全局 Library Path，不写进 `.dproj`。公共入口是 `Opus.Types.pas`、`Opus.pas`、`Opus.Ogg.pas`：

```pascal
uses
  Opus.Types, Opus, Opus.Ogg;

Enc := TOpusEncoder.Create(48000, 2, 64000); // 48 kHz, stereo, 64 kbps
Enc.FrameSamples := 960;                     // 20 ms; 也可为 120 / 240 / 480
PacketLen := Enc.Encode(InPcm, Packet);
Got := Dec.Decode(@Packet[0], PacketLen, OutPcm);
```

`TOpusEncoder.Create` / `TOpusDecoder.Create` 只接受 48 kHz 和单/双声道，非法参数抛出 `EOpusException`。Ogg 文件读写使用 `SaveOggOpusFile` / `LoadOggOpusFile`，流式读写使用 `OggOpusEncodeStream` / `TOpusOggReader.DecodeAll`，WAV 与 raw PCM 辅助函数同时提供 `TStream` 和 `TFileStream` 包装。

**构建与演示**：仓库提供 `demo\OpusStudio` 演示台，UI 定义在 `OpusStudio_Frm.lfm`，代码不创建控件，按钮和日志框使用 anchor 随窗口缩放。工程文件由 **pascal make（pmmake，工具仓库 <https://github.com/PassByYou888/Z-PasMake>）** 管理，`demo\pmmake.pms` 使用 `discover` 自动发现 `.lpr` / `.dpr`，写入或矫正旁边的 `.lpi` / `.dproj`，所有路径都是相对路径；`emitpaths = off` 保证 Delphi 工程不携带 `DCC_UnitSearchPath`，库路径由全局设置提供。当前仓库只有 Lazarus 的 `.lpr`，因此只生成 `OpusStudio.lpi`；以后加入 `.dpr` 会自动生成对应 `.dproj`。常用命令（在仓库根目录执行，只给相对路径）：

```text
pmmake demo\pmmake.pms                        # 生成/矫正工程文件
pmmake demo\pmmake.pms --build --mode=Release # 生成并用 lazbuild 构建 Release
pmmake demo\pmmake.pms --build --mode=Debug --rebuild
lazbuild demo\OpusStudio\OpusStudio.lpi       # 直接用 lazbuild 构建演示台
```

可执行文件输出到 `demo\Binary\OpusStudio.exe`，中间文件输出到 `demo\Temp\dcu\OpusStudio`。演示台支持 `--selftest`（单配置往返）、`--sweep`（40 格扫描）、`--shot --dumpui` 与 `--resizecheck --dumpui`（布局与锚点验证）。

---

## 项目状态与边界

- **核心能力**：✅ CELT-only 编码/解码、Ogg Opus 文件与流读写、WAV/raw PCM 辅助函数均已完成并通过测试。
- **编译器验证**：✅ FPC 3.2.2 Win64 与 Delphi 13 `dcc64` Win64 库测试均为 **1369 passed, 0 failed**；Delphi 13 `dcc32` 库单元编译通过。
- **演示工程**：✅ 1 个 Lazarus 演示台 `demo\OpusStudio`，由 `demo\pmmake.pms` 管理；Release / Debug 均构建通过，`--selftest` 均退出 0，`--sweep` 为 38 passed / 0 failed / 2 skipped，`--resizecheck --dumpui` 布局检查通过。
- **跨平台**：⚠️ 目前只在 Windows x64 上实测了 FPC 与 Delphi；Win32、Linux、FreeBSD、macOS、ARM64 等目标需自行验证。仅支持小端目标，大端目标在 FPC 下会编译期拒绝。
- **能力边界**：不是完整 libopus——没有 SILK / hybrid、没有 8/12/16/24 kHz 模式、不生成 VBR/CVBR/DTX、编码策略为简化固定长块且不与 libopus 位精确一致；Ogg 仅支持 mapping family 0（mono/stereo）与顺序读取，不支持随机 seek、chained stream 或多路复用；不包含播放器、音频设备、重采样、网络流协议、C ABI/FFI 或预编译 DLL。仓库当前没有 `.dpr`，因此尚未生成 `.dproj`。

---

## 许可证

- 原有封装、Demo 与文档：**MIT** —— 可自由使用、修改、分发与商用，保留版权与许可声明即可，详见 [`LICENSE`](LICENSE)。
- libopus 1.5.2 派生代码与数据表：**BSD-3-Clause** —— 须保留版权声明、条款与免责声明，且不得暗示官方背书，详见 [`LICENSE.libopus`](LICENSE.libopus)。

---

## 相关项目：Z 系音视频技术体系

Z 系音视频技术体系由**音视频应用框架**、**基础视频支持库**和**基础音频支持库**组成。各仓库之间**没有强制代码依赖**，都能单独复制使用；但在技术体系上它们同属一个整体，由上层应用框架把编解码库集结成一套完整的纯 Pascal 媒体栈。

- **音视频应用框架（上层，集结编解码库）**
  - **[Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit)** —— 纯 Pascal 音视频容器、播放与流媒体框架：原生完成 MP4 / MKV / FLAC 的封装与解封装，调度 H.264 / H.265 视频编解码与 MP3 / AAC / FLAC / Opus 音频编解码（在 `dep/` 中以 `Z.*` 原名随库提供），支持 RTSP / RTMP 推流拉流和以音频为主时钟的原生播放器。
  - **[MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal)** —— 应用级 Pascal 音频框架：把 MP3 / AAC / FLAC / Opus 四个基础音频编解码库（以 `MA.MP3.*` / `MA.AAC.*` / `MA.FLAC.*` / `MA.Opus.*` 形态）连同 MiniAudio 引擎、播放与采集、混音和空间音效集结为一套统一的 `MA.*` 音频栈。
- **基础视频支持库（视频编解码，独立仓库）**
  - **[Z-H264](https://github.com/PassByYou888/Z-H264)** —— 纯 Pascal H.264 Baseline 编解码库：Annex-B 裸流读写门面、片级并行多线程编码、多线程解码、Win64 x64 SIMD，GPL-3.0-or-later。
  - **[Z-H265](https://github.com/PassByYou888/Z-H265)** —— 纯 Pascal H.265/HEVC 帧内 IRAP 编解码库：Annex-B 裸流读写门面、16x16 CTB 帧内编码与解码、片级并行多线程和帧级批解码、Win64 x64 SIMD，GPL-3.0-or-later。
  - **[Z-GIF](https://gitee.com/passbyyou888/Z-GIF)** —— 纯 Pascal GIF87a/GIF89a 编解码库：完整 LZW、精确/中位切分 256 色量化、Floyd-Steinberg 抖动、透明、隔行、delta 动画优化、逐帧合成、TMRaster 门面，GPL-3.0-or-later。
- **基础音频支持库（音频编解码，四个库互不依赖）**
  - **[Z-MP3](https://github.com/PassByYou888/Z-MP3)** —— 独立的纯 Pascal MP3 编解码库（MPEG-1 Layer III 编码器 + 解码器，支持 WAV / ID3 / Xing-LAME）。
  - **[Z-AAC](https://github.com/PassByYou888/Z-AAC)** —— 独立的纯 Pascal AAC-LC 编解码库（支持 ADTS / M4A / WAV 读写）。
  - **[Z-Flac](https://github.com/PassByYou888/Z-Flac)** —— 独立的纯 Pascal 原生 FLAC 编解码库。
  - **[Z-Opus](https://github.com/PassByYou888/Z-Opus)** —— 独立的纯 Pascal Opus（CELT-only）与 Ogg Opus 编解码库。
- **构建工具**：**[Z-PasMake / pmmake](https://github.com/PassByYou888/Z-PasMake)** —— 上述仓库的演示工程统一由 pmmake 生成与构建。

**本仓库在体系中的位置**：本仓库（Z-Opus）是**基础音频支持库**，只解决一种音频格式的编解码；四个基础音频库之间互不依赖。把它们集结成应用级音频框架的是 [MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal)；把音频编解码与视频（[Z-H264](https://github.com/PassByYou888/Z-H264)、[Z-H265](https://github.com/PassByYou888/Z-H265)）连同 MP4 / MKV / FLAC 容器封装、播放与 RTSP / RTMP 推拉流连成一体的是 [Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit)（其 `dep/` 中以 `Z.MP3.*` / `Z.AAC.*` / `Z.FLAC.*` / `Z.Opus.*` 形态带入这些音频编解码单元）。

---

## 技术体系构成

按项目源码文件归类：

- 音频编解码与语音体系（S16）

---

## 代码量统计

- 代码行（非空、非注释）：7,969 行
- 物理行：9,148 行
- 代码文件：25 个
- 语言构成：Pascal 7,969 行（100.0%）
- 统计口径：代码行为非空且非注释行，不统计二进制、窗体与工程描述文件。

---

## AI 重生成成本假设估算

> 说明：本仓库代码不一定是全部由 AI 生成，很多可能由人工编写；以下仅为“如果本项目全部代码由 AI 从零重新生成”的假设性估算，不代表实际发生费用。价格按 2026 年 12 月 API 标价（1 美元 ≈ 7.1 元人民币）；假设白天工作（不使用 DeepSeek 夜间空闲折扣），按统计学估算，平均每个项目会失败 3 次以上；这里按 3 次失败保守计算（1 次成功 + 3 次失败重试，共 4 次尝试），每轮尝试按源码 token 的输入 5 倍、输出 2 倍计算，不含缓存与 Batch 折扣。
>
> 所有项目都不是凭空造出来的，而是在反反复复的失败、跌倒与重试中不断尝试做出来的，这也是 AI 智能体开发项目的常态。在智能体与 AI 时代普及之前，作者经常推翻自己的设计与架构；每一次推翻都是一次进步，每一次推翻也都是从头再来。大家可以从 ZServer4D，以及从 ZNet 到 ZNetV2 等项目的演进中看到这种蛛丝马迹。

- 源码规模：约 93,264 tokens（按 3.34 字符/token 抽样换算）
- 假设 token 消耗：输入约 1,865,280 tokens、输出约 746,112 tokens
- DeepSeek（deepseek-v4-pro 白天价）：约 ¥36.93（$5.20）
- Claude（Claude Sonnet 5.5/5.6）：约 ¥79.46（$11.19）
- GPT（GPT-6.2 Sol）：约 ¥79.46（$11.19）

---

## 全部 Demo 界面截图

以下截图来自仓库自带的 Lazarus 演示台 `demo\OpusStudio`，已用 MemoryRaster 光栅库转为质量 50 的 JPG，保存在 `demo\screenshots\`。

**_990_Opus_Studio**：Opus CELT Codec Studio，选择声道、帧长与码率后执行编码→解码往返，保存数据包并显示测量结果。

![](demo/screenshots/_990_Opus_Studio.jpg)

---

## 授权与法律风险自评清单

> 本清单为工程自评，不构成法律意见，也不构成权利无瑕疵担保；使用或分发前请阅读根 `LICENSE`、`THIRD_PARTY_NOTICES.md` 与 `LICENSES/`。

- **根许可**：MIT（见根目录 `LICENSE`）；第三方组件（如有）保留其原许可。
- **源码再分发**：保留根 `LICENSE`、版权声明、源文件头归属与第三方许可提示；修改第三方文件须保留原声明并注明修改。
- **二进制与模型分发**：随包附带本仓库的许可与第三方声明；若 Release 附件包含第三方库/模型，按上游要求附带其许可全文与归属。
- **商业/闭源分发**：可保留版权与许可声明后使用原创部分；如包含 GPL/LGPL/专有第三方文件，须先逐项核对其义务并替换或取得授权。
- **专利与标准**：如涉及编解码、算法、模型或行业标准，仓库许可不授予专利许可，商业分发前自行做 FTO/专利评估。
- **无担保**：软件按“现状”提供，不附带适销性、特定用途适用性或不侵权担保，使用风险自担。
- **结论**：如不能接受上述任一残余风险，请先替换相关组件、取得授权或停止使用/分发。

## 关于作者

老张（GitHub：PassByYou888）

Z 系基础库与工具链的作者。做这个项目是为了让只想解决 Opus 编码问题的人，不必拖着整个 Z 体系走。

欢迎提 Issue、PR 或直接拿去集成。采用前请务必自行编译并验证你的实际场景。

2026，按个人需要持续维护；不承诺产品级 SLA。
