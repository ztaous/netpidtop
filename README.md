# netpidtop ![CI](https://github.com/ztaous/netpidtop/workflows/CI/badge.svg) ![License](https://img.shields.io/badge/license-Apache%20License%202.0-blue)
netpidtop is a terminal-based network monitoring tool for Linux. It is used to display real-time network connections per process. 

For each active TCP connection, netpidtop displays the process name along with the local address, the remote address and the connection state (ESTABLISHED, LISTEN, etc.)

<img width="1010" height="599" alt="image" src="https://github.com/user-attachments/assets/b8026e96-aebe-493d-a70c-34f2dd7cd323" />

## How it works
netpidtop makes use of the `/proc/` directory in the Linux filesystem to gather network information about each process without using kernel modules or eBPF.

The general logic of the program can be summarized with the following steps: 

1. **Process Discovery**: Scan `/proc/[PID]/fd/` for socket file descriptors
2. **Network Parsing**: Read `/proc/net/tcp` for TCP connection data
3. **Inode Mapping**: Match socket inodes to processes
4. **Display**: Poll and update terminal UI in real-time

## Scope / Limitations
- Currently, the program only displays processes that have active TCP connections, meaning that network information is only pulled from `/proc/net/tcp`.
- Root access is also required for full visibility of all processes.

However, UDP connections are planned along with eBPF to track actual bandwith for each process. 

## Installation and Usage

### 1. Install Dependencies

Building requires CMake 3.25 or later, Ninja, ncurses, and GCC 11 or Clang 14 (or later).

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install build-essential cmake ninja-build libncurses-dev
```

**Fedora/RHEL:**
```bash
sudo dnf install gcc cmake ninja-build ncurses-devel
```

**Arch Linux:**
```bash
sudo pacman -S base-devel cmake ninja ncurses
```

### 2. Clone and Build
```bash
git clone https://github.com/ztaous/netpidtop.git
cd netpidtop
cmake --preset release
cmake --build --preset release
```

### 3. Run
```bash
sudo ./build/release/netpidtop
```

To install it to `/usr/local/bin`:
```bash
sudo cmake --install build/release
```

> **Note:** Root privileges are required to read information from `/proc` for all processes.

## Development
This repo uses CMake presets and a small CI pipeline (tests, sanitizers, formatting) to keep changes safe and reviewable. GitHub Actions runs it on each pull request and each push to `main`.

### Presets
Each preset builds in its own directory, `build/<preset>`:

| Preset | Description |
|---|---|
| `dev` | Debug build with the default compiler |
| `dev-clang` | Debug build with Clang |
| `asan` | Debug build with AddressSanitizer and UndefinedBehaviorSanitizer |
| `coverage` | Debug build instrumented for code coverage |
| `release` | Optimized and hardened build |

CI runs all of them except `coverage`. They all treat compiler warnings as errors.

### Tests
Unit tests use the Unity framework and are run by CTest. To configure, build and test in one command :
```bash
cmake --workflow --preset dev
```
To run only the tests of an existing build :
```bash
ctest --preset dev
```
### Sanitizers
To catch memory bugs and undefined behaviour during test runs :
```bash
cmake --workflow --preset asan
```
### Formatting
Formatting is done with clang-format, on a configured `dev` build.
To check the formatting :
```bash
cmake --build --preset dev --target format-check
```
To apply formatting fixes :
```bash
cmake --build --preset dev --target format
```

### Project layout
| Path | Content |
|---|---|
| `include/`, `src/` | Headers and sources: `core`, `ui` draws the terminal interface |
| `tests/` | Unit tests |
| `cmake/Modules/` | CMake modules; the files to compile are listed in `NetpidtopSources.cmake` |
| `third_party/` | Bundled Unity test framework |

## Acknowledgments

- Inspired by htop and nethogs
- Built as a learning project for systems programming in C
- Thanks to the Linux kernel documentation for `/proc` filesystem details and TCP states



