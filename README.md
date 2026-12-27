# Tom Shaders X | KK · Unity 5.6 Beta 1

**Koikatu / CharaStudio, Windows D3D11, Unity 5.6.2f1.** For Koikatsu Sunshine, use [the KKS branch](https://github.com/tomTom1010-IEE/TomshadersX/tree/main). Do not mix KK and KKS files.

[Download Tom Shaders X for KK](https://github.com/tomTom1010-IEE/TomshadersX/releases/tag/unity-5.6-beta.1) · [中文说明](https://github.com/tomTom1010-IEE/TomRenderInfrastructure/blob/unity-5.6-beta.1/Source/TomKK56/INSTALL.zh-CN.md) · [Setup guide](https://github.com/tomTom1010-IEE/TomRenderInfrastructure/blob/unity-5.6-beta.1/Source/TomKK56/INSTALL.md)

Matching Beta 1 releases: [Infrastructure](https://github.com/tomTom1010-IEE/TomRenderInfrastructure/releases/tag/unity-5.6-beta.1) · [TomBSDF](https://github.com/tomTom1010-IEE/TomBSDF/releases/tag/unity-5.6-beta.1) · [TomX](https://github.com/tomTom1010-IEE/TomshadersX/releases/tag/unity-5.6-beta.1). Choose the named release ZIP, not GitHub's source code archive. The `-lab` suffix on the zipmods is intentional; these are the tested files.

Fourteen character material entries for KK. Covers clothing, opaque and transparent surfaces, skin, hair, liquid, eye layers and tessellation.

## Use in CharaStudio

1. Install the matching **Infrastructure** ZIP for shared resources, skin controls, head alignment, hair Feather and tessellation bounds. Copy `mods` from this release ZIP to the KK root. This archive contains one character zipmod, no runtime DLLs.
2. Test on a copy. Assign `tom/HairX` to front hair, `tom/SkinX` to a face material, and `tom/EyeX` to the iris slots. Check each material's original textures. Front hair detail and gloss inputs may not have matching names. No automatic card conversion is performed.
3. SkinX still exposes the original inputs. The KK runtime packs seven control channels into two private textures. Keep the original maps in ME. Resampling can differ from KKS when mixing texture sizes and filtering modes.

TomX characters can appear in reflections. For four-tier **receivers**, use TomBSDF on the reflecting surface. Hair in a mirror can fall back to hard edges. Color-only transparent details cannot supply a separate SSR depth hit.

A clothed character with HairX, SkinX and EyeX rendered in a KK Studio screenshot and appeared on a wet road with planar and SSR both enabled. This is a still-image smoke test, not separate verification of each reflection path, soft Feather, layered eyes or animation.

## Source

- [Shader and MaterialEditor definitions](Assets/Mods/TomX/)
- [KK build instructions](https://github.com/tomTom1010-IEE/TomRenderInfrastructure/blob/unity-5.6-beta.1/BUILD.md) and [runtime sources](https://github.com/tomTom1010-IEE/TomRenderInfrastructure/tree/unity-5.6-beta.1/Source/TomKK56/Runtime/TomX/)

[AGPL-3.0](LICENSE) with [upstream MIT notice](LICENSES/TomShadersX-MIT-Upstream.txt).
