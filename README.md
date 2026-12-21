# Super Mario Galaxy macOS Build

![Platform](https://img.shields.io/badge/Platform-macOS-black)
![Architecture](https://img.shields.io/badge/Architecture-ARM64-blue)
![Graphics](https://img.shields.io/badge/Graphics-Metal-purple)
![Hardware](https://img.shields.io/badge/Hardware-Apple_M4-red)
![Status](https://img.shields.io/badge/Status-Locally_Tested-success)
[![Engineering Validation](https://github.com/SantiaG090/Galaxy-macOS-Build/actions/workflows/validate.yml/badge.svg)](https://github.com/SantiaG090/Galaxy-macOS-Build/actions/workflows/validate.yml)

## Overview

An independent engineering project focused on native
runtime integration, automation, performance validation
and macOS application packaging for Super Mario Galaxy.

Part of the Apple Silicon Gaming Lab initiative.

## Upstream Project

- Runtime: NXNative
- Developer: seedds
- Repository: https://github.com/seedds/nxnative
- License: MIT
- Copyright (c) 2026 seedds

The underlying native execution technology belongs
to the original upstream developers.

## Engineering Contributions

- Apple Silicon compatibility testing.
- Local build workflow validation.
- Vulkan host integration.
- Shader preparation and performance analysis.
- Native ARM64 executable verification.
- macOS application packaging.
- Ad-hoc code signing.
- Audio performance validation.
- Technical documentation.

## Testing Environment

| Component | Specification |
|---|---|
| Computer | MacBook Pro |
| Processor | Apple M4 |
| CPU | 10 cores |
| Unified memory | 16 GB |
| Architecture | ARM64 |
| Game version | 1.3.1 |
| Runtime | NXNative |
| Graphics | Vulkan host layer on Metal |

## Technical Results

| Metric | Local result |
|---|---|
| Native executable | Mach-O ARM64 |
| Vulkan shader count | 3,089 |
| Shader capture time | 2 seconds |
| Shader translation time | 1 minute 57 seconds |
| Host compilation time | 7 seconds |
| Audio callbacks sampled | 14,000 |
| Audio underruns in reported intervals | 0 |
| macOS application packaging | Completed |
| Ad-hoc signing | Completed |

These measurements come from local build and runtime
logs collected on December 21, 2026.

Build timings exclude previously extracted or cached
resources.

## Technical Architecture

The upstream NXNative Vulkan host layer translates
graphics operations for execution on the Apple GPU.

Our integration focuses on local configuration,
validation and application packaging.

## Known Limitations

- Full gameplay completion has not been validated.
- Cross-device compatibility remains unverified.
- Formal FPS benchmarks are pending.
- Exact original upstream build revision is unconfirmed.
- Clean-install reproduction testing is pending.

## Reproducibility Reference

The shared NXNative development environment, toolchain
versions and known limitations are documented here:

[Apple Silicon Gaming Lab — NXNative Environment](https://github.com/SantiaG090/Apple-Silicon-Gaming-Lab/blob/main/docs/nxnative-environment.md)

Independent clean-environment reproduction remains pending.

## Getting Started

[![Development Environment Validation](https://github.com/SantiaG090/Galaxy-macOS-Build/actions/workflows/environment.yml/badge.svg)](https://github.com/SantiaG090/Galaxy-macOS-Build/actions/workflows/environment.yml)

### Clone the repository

```bash
git clone https://github.com/SantiaG090/Galaxy-macOS-Build.git
cd Galaxy-macOS-Build
```

### Validate your development environment

```bash
bash scripts/check-environment.sh
```

This diagnostic checks native ARM64 architecture,
development tools, Xcode and Metal compiler availability.

No dependencies are installed automatically.

Consult the authorized upstream documentation for
runtime preparation and build requirements.

## Reproducibility Status

- [x] Development environment documented
- [x] Automated environment validation passed
- [x] ARM64 verification tool available
- [ ] Independent end-to-end reproduction
- [ ] Extended hardware compatibility testing

## Legal Disclaimer

This repository does not distribute game ROMs, XCI
or NSP files, encryption keys, firmware, proprietary
assets, generated game executables or playable applications.

Users must obtain their own game files lawfully and
comply with applicable laws and licensing requirements.

This project is independent and unofficial.
It is not affiliated with or endorsed by Nintendo.

All trademarks and intellectual property belong
to their respective owners.

## Credits

Original native execution technology:
seedds — NXNative.

macOS integration and documentation:
Santiago (SantiaG090) — Mechatronics Engineer.

AI-assisted engineering and documentation using ChatGPT.

## Related Projects

- [Apple Silicon Gaming Lab](https://github.com/SantiaG090/Apple-Silicon-Gaming-Lab)
- [Wonder macOS Build](https://github.com/SantiaG090/Wonder-macOS-Build)
- [Pokemon BDSP macOS Build](https://github.com/SantiaG090/Pokemon-BDSP-macOS-Build)

---

*Exploring the limits of Apple Silicon, one project at a time.*
