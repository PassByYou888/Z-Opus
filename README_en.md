# Z-Opus

> **Z-series open-source navigation**: this project is part of the Z-series open-source ecosystem. Project entry [zpascal.net/capabilities.html?cat=media](https://zpascal.net/capabilities.html?cat=media) · Capability and download overview [zpascal.net](https://zpascal.net/) · Desktop workbench [Z-Studio](https://zpascal.net/zstudio.html) · GitHub [@PassByYou888](https://github.com/PassByYou888) · Feedback [Issues](https://github.com/PassByYou888/Z-Opus/issues)

> Chinese version: [README.md](README.md) | English version: [README_en.md](README_en.md)

> **Development philosophy: human-centered, AI-assisted.** All of Lao Zhang's projects follow this principle: without AI, people can still competently take over and continue the existing development. For example, you can take a repository's code and carry on development completely independently of AI, relying on the source code, documentation and standard engineering workflows; AI is a force that accelerates development, not a barrier to taking over a project.

**A standalone pure-Pascal Opus (CELT-only) and Ogg Opus codec library that depends only on the standard RTL, works with FPC 3.2.2 and Delphi 13 (verified on Windows x64), and is released under MIT + BSD-3-Clause.**

---

## What is this repository for?

- **Pure-Pascal CELT-only encoding and decoding**: implements the RFC 6716 CELT subset (configs 16–31, fixed 48 kHz, mono/stereo, 2.5/5/10/20 ms) and exposes `TOpusEncoder` / `TOpusDecoder` for encoding and decoding Opus packets directly.
- **Ogg Opus container and stream API**: implements RFC 7845 `.opus` reading/writing (`OpusHead` / `OpusTags`, pages, CRC-32, pre-skip, EOS trimming, `OpusHead.OutputGain`), with `TStream` as the core interface plus WAV and raw PCM helpers.
- **No framework dependencies, copy and use**: uses only standard RTL units such as `System`, `SysUtils`, `Classes` and `Math`; it depends on neither the Z ecosystem nor external C libraries. Copy the whole `src\` directory together with its `.inc` data tables into a project.
- **Two compilers, one source tree**: the same source compiles with FPC 3.2.2 / Lazarus 4.8 and Delphi 13; on Windows x64 both compilers pass 1369 tests with 0 failures. A proper Lazarus form-designer demo is included.
- **Lower integration cost and token overhead**: this is a complete extracted component with ready interfaces, verification results and a demo; integrating it into a new project or letting AI modify it does not require reading the original large ecosystem.

### When to use it

- Desktop tools, server components, command-line tools or cross-platform projects that only need Opus encoding/decoding or `.opus` reading/writing.
- Small projects that do not want a large framework, Z-ecosystem infrastructure, external DLLs or C libraries.
- Projects sensitive to deployment size, source control, auditability and FPC / Delphi two-compiler compatibility.
- Reference implementations for learning Opus CELT bitstreams, Ogg encapsulation or pure-Pascal codec design.

If you also need container handling, playback, capture, streaming, multiple codecs or richer business features, this repository does not cover them. Choose a fuller stack such as **Z-MediaKit** (<https://github.com/PassByYou888/Z-MediaKit>), the **MiniAudio Pascal port** (<https://github.com/PassByYou888/MiniAudioPortPascal>) or **FFmpeg** (<https://ffmpeg.org/>). Z-Opus can also serve as a lightweight Opus building block underneath those stacks.

---

## Standalone component

Z-Opus was originally the `Z.Opus.*` component in the Z ecosystem, tightly bound to base-library infrastructure such as `Z.Define.inc`, `Z.Core` and `TCore_Stream`. After Pascal Unit Rewrite renaming and source-level extraction, it is now a small independent project that can be freely copied, modified, distributed and integrated into any FPC / Delphi project without depending on or introducing any Z-ecosystem unit.

---

## Algorithm, copyright and patent notice

> This section is not legal advice. Consult a qualified lawyer for your jurisdiction before commercial use.

- **Copyright and licensing**: the original wrapper, Ogg container implementation, demo and documentation in this repository were written by the author and are released under the **MIT** licence in [`LICENSE`](LICENSE) (Copyright (c) 2026 Lao Zhang); you may use, modify, distribute and sell them provided the copyright and licence notices are retained. The CELT units in `src\` whose headers explicitly identify them as **ports of libopus 1.5.2**, and the data tables generated from libopus 1.5.2, are derivative works of libopus and cannot be relicensed under MIT alone; they are also subject to **BSD-3-Clause**. The full terms, copyright notice and patent links are in [`LICENSE.libopus`](LICENSE.libopus). BSD-3-Clause requires source and binary redistributions to retain the copyright notice, conditions and disclaimer, and forbids using the names of Internet Society, IETF, IETF Trust or specific contributors to endorse a derivative.
- **Format and implementation**: the targets are the public standards **RFC 6716** (Opus codec) and **RFC 7845** (Ogg Opus encapsulation). This repository implements only a CELT-only subset, has no SILK / hybrid modes, provides no C API/ABI and links no libopus or other C library; however, the CELT code and data tables in `src\` are Pascal ports/generated derivatives of libopus 1.5.2 and must follow the BSD-3-Clause terms above.
- **Algorithms**: the mathematical and engineering methods used by Opus are public. Copyright generally protects concrete code expression, static tables and generated data, not abstract algorithms, formulas or format ideas; the exact line varies by jurisdiction. The ported code and tables in this repository are not public domain.
- **Patents**: Opus is designed as a royalty-free open standard. The official licence page states that the patents required for Opus are made available by Xiph.Org, Microsoft, Broadcom and others on open-source-compatible, royalty-free terms; the grants are automatic and include defensive termination (suing users of Opus may terminate the relevant patent licence). See <https://opus-codec.org/license/> and the IETF IPR links in [`LICENSE.libopus`](LICENSE.libopus). Patents are territorial and time-limited, so the author cannot guarantee the patent situation in any country or region; for large-scale commercial distribution, hardware embedding or patent-active markets, perform your own patent search or seek legal advice.
- **Names and marks**: `Z-Opus` identifies this independent implementation and does not imply official certification, sponsorship or endorsement by Xiph.Org, IETF, Mozilla, libopus or any standards body. Do not promote it as an official implementation.
- **No warranty**: this project is provided "as is", without express or implied warranties; use it at your own risk. See [`LICENSE`](LICENSE).

---

## Repository layout and usage

```text
src/                 core source: Opus.Types.pas, Opus.pas, Opus.Ogg.pas, internal CELT units and .inc data tables
demo/                Pascal Make script and Lazarus demo
  pmmake.pms         project-generation script (discover; manages .lpi / .dproj)
  OpusDemoCommon.pas shared demo helpers
  OpusStudio/        proper LCL form project (.lpr + .pas + .lfm + .lpi)
  screenshots/       1 quality-50 JPG UI screenshot (shown at the end of the root README)
README.md            Chinese documentation
README_en.md         English documentation
LICENSE              MIT licence (original wrapper, demo and documentation)
LICENSE.libopus      libopus 1.5.2 BSD-3-Clause notice and patent links
.gitignore           build outputs and intermediate files
```

**Minimal usage**: add the entire `src\` directory to the search path (do not separate `.pas` files from the `.inc` data tables). In Lazarus, put a relative path in Other Unit Files (the demo uses `..\..\src`), or pass `-Fusrc` on the command line; in Delphi, the author's convention is to add `src\` to the IDE global Library Path rather than writing it into `.dproj`. The public entry points are `Opus.Types.pas`, `Opus.pas` and `Opus.Ogg.pas`:

```pascal
uses
  Opus.Types, Opus, Opus.Ogg;

Enc := TOpusEncoder.Create(48000, 2, 64000); // 48 kHz, stereo, 64 kbps
Enc.FrameSamples := 960;                     // 20 ms; also 120 / 240 / 480
PacketLen := Enc.Encode(InPcm, Packet);
Got := Dec.Decode(@Packet[0], PacketLen, OutPcm);
```

`TOpusEncoder.Create` / `TOpusDecoder.Create` accept only 48 kHz and one or two channels; invalid arguments raise `EOpusException`. Use `SaveOggOpusFile` / `LoadOggOpusFile` for files, `OggOpusEncodeStream` / `TOpusOggReader.DecodeAll` for streams, and the WAV/raw PCM helpers (both `TStream` and `TFileStream` wrappers) for PCM import/export.

**Build and demo**: the repository includes the `demo\OpusStudio` demo, whose UI is defined in `OpusStudio_Frm.lfm` with no controls created in code; its button and log memo use anchors to follow window resizing. Project files are managed by **pascal make (pmmake; tool repository <https://github.com/PassByYou888/Z-PasMake>)**. `demo\pmmake.pms` uses `discover` to find `.lpr` / `.dpr` files and writes or corrects the adjacent `.lpi` / `.dproj`; every path is relative, and `emitpaths = off` keeps `DCC_UnitSearchPath` out of Delphi projects so library paths come from global settings. The repository currently contains only the Lazarus `.lpr`, so only `OpusStudio.lpi` is generated; adding a `.dpr` later will automatically generate its `.dproj`. Common commands (run from the repository root with relative paths only):

```text
pmmake demo\pmmake.pms                        # generate/correct project files
pmmake demo\pmmake.pms --build --mode=Release # generate and build Release with lazbuild
pmmake demo\pmmake.pms --build --mode=Debug --rebuild
lazbuild demo\OpusStudio\OpusStudio.lpi       # build the demo directly with lazbuild
```

The executable goes to `demo\Binary\OpusStudio.exe`; intermediates go to `demo\Temp\dcu\OpusStudio`. The demo supports `--selftest` (single-configuration round trip), `--sweep` (40-case scan), `--shot --dumpui` and `--resizecheck --dumpui` (layout and anchor verification).

---

## Project status and boundaries

- **Core capabilities**: ✅ CELT-only encode/decode, Ogg Opus file/stream I/O, and WAV/raw PCM helpers are complete and tested.
- **Compiler verification**: ✅ FPC 3.2.2 Win64 and Delphi 13 `dcc64` Win64 both pass **1369 tests, 0 failed**; Delphi 13 `dcc32` compiles the library units cleanly.
- **Demo project**: ✅ one Lazarus demo, `demo\OpusStudio`, managed by `demo\pmmake.pms`; Release and Debug builds pass, `--selftest` exits 0 in both modes, `--sweep` reports 38 passed / 0 failed / 2 skipped, and `--resizecheck --dumpui` passes the layout check.
- **Cross-platform**: ⚠️ only Windows x64 has been measured with FPC and Delphi; Win32, Linux, FreeBSD, macOS and ARM64 targets need your own verification. Little-endian targets only; FPC big-endian targets are rejected at compile time.
- **Limitations**: not full libopus — no SILK / hybrid, no 8/12/16/24 kHz modes, no VBR/CVBR/DTX, and the simplified fixed-long-block encoder policies are not bit-exact with libopus; Ogg supports mapping family 0 (mono/stereo) and sequential reading only, with no random seek, chained streams or multiplexing; no player, audio device, resampling, network streaming protocol, C ABI/FFI or prebuilt DLL. The repository has no `.dpr` yet, so no `.dproj` has been generated.

---

## Licence

- Original wrapper, demo and documentation: **MIT** — free to use, modify, distribute and sell; retain the copyright and licence notices. See [`LICENSE`](LICENSE).
- libopus 1.5.2 derivative code and data tables: **BSD-3-Clause** — retain the copyright notice, conditions and disclaimer, and do not imply official endorsement. See [`LICENSE.libopus`](LICENSE.libopus).

---

## Related projects: the Z audio/video technology family

The Z audio/video family consists of **audio/video application frameworks**, **basic video support libraries** and **basic audio support libraries**. The repositories have **no mandatory code dependency** on each other and each can be used standalone, yet they belong to one technical whole: the upper-layer application frameworks gather the codec libraries into a complete pure-Pascal media stack.

- **Audio/video application frameworks (upper layer, gathering the codec libraries)**
  - **[Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit)** — pure-Pascal audio/video container, playback and streaming framework: natively muxes and demuxes MP4 / MKV / FLAC, drives the H.264 / H.265 video codecs and the MP3 / AAC / FLAC / Opus audio codecs (shipped in its `dep/` under their original `Z.*` names), and provides RTSP/RTMP push and pull plus an audio-master A/V-synchronised native player.
  - **[MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal)** — application-level Pascal audio framework: gathers the four basic audio codec libraries (as `MA.MP3.*` / `MA.AAC.*` / `MA.FLAC.*` / `MA.Opus.*`) with the MiniAudio engine, playback/capture, mixing and spatial audio into one unified `MA.*` audio stack.
- **Basic video support libraries (video codecs, standalone repositories)**
  - **[Z-H264](https://github.com/PassByYou888/Z-H264)** — pure-Pascal H.264 Baseline codec library: Annex-B stream Reader/Writer facade, slice-parallel multithreaded encoder, multithreaded decoder, Win64 x64 SIMD, GPL-3.0-or-later.
  - **[Z-H265](https://github.com/PassByYou888/Z-H265)** — pure-Pascal H.265/HEVC intra-IRAP codec library: Annex-B stream Reader/Writer facade, 16x16-CTB intra encoder and decoder, slice-parallel multithreading and frame-batch decoding, Win64 x64 SIMD, GPL-3.0-or-later.
  - **[Z-GIF](https://gitee.com/passbyyou888/Z-GIF)** — pure-Pascal GIF87a/GIF89a codec library: full LZW, exact/median-cut 256-colour quantisation, Floyd-Steinberg dithering, transparency, interlacing, delta-optimised animation, frame compositing, TMRaster facade, GPL-3.0-or-later.
- **Basic audio support libraries (audio codecs, mutually independent)**
  - **[Z-MP3](https://github.com/PassByYou888/Z-MP3)** — standalone pure-Pascal MP3 codec library (MPEG-1 Layer III encoder + decoder with WAV / ID3 / Xing-LAME support).
  - **[Z-AAC](https://github.com/PassByYou888/Z-AAC)** — standalone pure-Pascal AAC-LC codec library (ADTS / M4A / WAV I/O).
  - **[Z-Flac](https://github.com/PassByYou888/Z-Flac)** — standalone pure-Pascal native FLAC codec library.
  - **[Z-Opus](https://github.com/PassByYou888/Z-Opus)** — standalone pure-Pascal Opus (CELT-only) and Ogg Opus codec library.
- **Build tool**: **[Z-PasMake / pmmake](https://github.com/PassByYou888/Z-PasMake)** — generates and builds the demo projects of these repositories.

**Where this repository fits**: this repository (Z-Opus) is a **basic audio support library** covering a single audio format; the four basic audio libraries do not depend on each other. [MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal) is the application-level audio framework that gathers them; [Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit) joins the audio codecs with video ([Z-H264](https://github.com/PassByYou888/Z-H264), [Z-H265](https://github.com/PassByYou888/Z-H265)), MP4 / MKV / FLAC container muxing, playback and RTSP/RTMP streaming (its `dep/` carries these audio codec units under the `Z.MP3.*` / `Z.AAC.*` / `Z.FLAC.*` / `Z.Opus.*` names).

---

## Technology Systems

Classified by source files:

- Audio Codec & Speech (S16)

---

## Code Statistics

- Code lines (non-empty, non-comment): 7,969
- Physical lines: 9,148
- Code files: 25
- Language breakdown: Pascal 7,969 (100.0%)
- Counting rules: code lines are non-empty, non-comment lines; binaries and form/project descriptor files are excluded.

---

## Hypothetical AI Regeneration Cost Estimate

> Note: This repository was not necessarily written entirely by AI; much of the code may be human-written. The figures below are only a hypothetical budget for regenerating the entire codebase with AI from scratch, not actual expenses. Based on December 2026 API list prices (1 USD ≈ 7.1 CNY), assuming daytime work (no DeepSeek off-peak discount) and, based on statistical estimates, an average of 3 or more failed attempts per project; here we conservatively assume 3 failures (1 success + 3 failed retries = 4 attempts in total), with 5x source tokens for input and 2x for output per attempt, excluding caching and Batch discounts.
>
> No project is conjured out of thin air: every project is built through repeated failures, setbacks, and retries, which is the normal way an AI agent develops software. Before agents and the AI era became mainstream, the author also frequently overturned his own designs and architectures; each overturn was a step forward, and each overturn meant starting over from scratch. Traces of this evolution can be seen in projects such as ZServer4D and in the path from ZNet to ZNetV2.

- Source size: about 93,264 tokens (estimated at 3.34 characters/token)
- Estimated token consumption: about 1,865,280 input tokens, about 746,112 output tokens
- DeepSeek (deepseek-v4-pro daytime): about ¥36.93 ($5.20)
- Claude (Claude Sonnet 5.5/5.6): about ¥79.46 ($11.19)
- GPT (GPT-6.2 Sol): about ¥79.46 ($11.19)

---

## All demo screenshots

This screenshot comes from the bundled Lazarus demo `demo\OpusStudio`. It was converted to quality-50 JPG with the MemoryRaster library and stored under `demo\screenshots\`.

**_990_Opus_Studio**: Opus CELT Codec Studio; choose channels, frame size and bitrate, run an encode-to-decode round trip, save packets and inspect the measured result.

![](demo/screenshots/_990_Opus_Studio.jpg)

---

## About the author

Lao Zhang (GitHub: PassByYou888)

Author of the Z base libraries and toolchain. This project exists so that people who only need Opus encoding do not have to carry the whole Z ecosystem.

Issues, PRs and direct integration are welcome. Please compile and verify it against your actual use case before adopting it.

2026, maintained on a personal as-needed basis; no product-grade SLA is promised.
