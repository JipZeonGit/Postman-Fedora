<h1 align="center">Postman for Fedora (UnOfficial)</h1>

<p align="center">
  Build Fedora RPM packages from the official Postman Linux tarball.<br>
  基于官方 Postman Linux 压缩包构建 Fedora RPM 软件包。
</p>

<p align="center">
  <img src="https://img.shields.io/badge/RPM-Fedora_%7C_RHEL-006699?style=flat&logo=fedora&logoColor=white" alt="Fedora RHEL Support">
  <a href="https://www.postman.com/downloads/" target="_blank">
    <img src="https://img.shields.io/badge/App-Postman_x64-FF6C37?style=flat&logo=postman&logoColor=white" alt="Postman App">
  </a>
  <img src="https://img.shields.io/badge/License-GPL--v3-blue?style=flat" alt="License GPL-v3">
</p>

<p align="center">
  <a href="#english">English</a> · <a href="#简体中文">简体中文</a> · <a href="#繁體中文">繁體中文</a>
</p>

---

<a id="english"></a>

## English

Convert the official Postman Linux x64 tarball into RPM format for Fedora.

### Background

Postman only publishes a generic `.tar.gz` package — no native `.rpm` for Fedora. This project provides a Makefile-driven workflow to convert the official tarball into an RPM package that Fedora 44 can use directly.

### Project Structure

```
.
├── Makefile                        # Build entry point
├── contrib/
│   ├── postman.spec.in             # RPM spec template (@@VERSION@@ / @@DATE@@ substituted at build time)
│   └── postman.desktop             # Desktop entry file
├── downloads/
│   └── postman-linux-x64.tar.gz   # Official tarball (you must place this here)
├── build/                          # Generated build directory for temporary files (created at build time)
├── out/                            # Final output RPM package (created at build time)
├── .gitignore
└── LICENSE
```

### Prerequisites

- Fedora 44 x86_64
- Clone this repository:
  ```bash
  git clone https://github.com/JipZeonGit/Postman-Fedora.git
  cd Postman-Fedora
  ```
- Create `downloads` directory: `mkdir downloads`
- Download the official Postman Linux x64 tarball and place it at `downloads/postman-linux-x64.tar.gz`

### Usage

```bash
make deps        # Install dependencies (skip if already installed)
make package     # Build RPM
make install     # Install RPM (requires sudo)
```

After installation:
- App installed at `/opt/Postman/`
- Executable: `/usr/bin/postman`
- Desktop entry: `/usr/share/applications/postman.desktop`
- Icon: `/usr/share/icons/hicolor/512x512/apps/postman.png`

Uninstall: `sudo dnf remove postman`

#### Clean Build Artifacts

```bash
make clean       # Remove intermediate build directory (build/)
make distclean   # Remove both build/ and out/ directories
```

### Subsequent Updates

When a new version of Postman is released, follow these steps to update:
1. Clean previous build files:
   ```bash
   make clean
   ```
2. Download the new official Postman Linux x64 tarball and place it at `downloads/postman-linux-x64.tar.gz` (overwrite the old one).
3. Build the new RPM package:
   ```bash
   make package
   ```
4. Upgrade the installed package:
   ```bash
   make install
   ```
   *(Or run `sudo dnf upgrade out/postman-*.rpm`)*

### Version

Version is auto-extracted from `Postman/app/resources/app/package.json` inside the tarball.

### .gitignore

The following artifacts are excluded from Git:

- `build/` — all temporary build directories and files
- `out/` — final output RPM package
- `downloads/` — official tarball

### License

This project is licensed under GPLv3. Postman itself is proprietary software.

---

<a id="简体中文"></a>

## 简体中文

将 Postman 官方 Linux x64 tarball 打包为 Fedora 可用的 RPM 格式。

### 项目背景

Postman 官方只发布通用的 `.tar.gz` 包，不提供 Fedora 原生的 `.rpm` 包。本项目提供 Makefile 驱动的工作流，将官方 tarball 转换为 Fedora 44 系统可直接使用的 RPM 包。

### 项目结构

```
.
├── Makefile                        # 构建主入口
├── contrib/
│   ├── postman.spec.in             # RPM spec 模板（@@VERSION@@ / @@DATE@@ 构建时替换）
│   └── postman.desktop             # 桌面入口文件
├── downloads/
│   └── postman-linux-x64.tar.gz   # 官方 tarball（需自行放入）
├── build/                          # 构建生成的临时文件目录（构建时创建）
├── out/                            # 最终生成的 RPM 包（构建时创建）
├── .gitignore
└── LICENSE
```

### 前置要求

- Fedora 44 x86_64
- 克隆本项目：
  ```bash
  git clone https://github.com/JipZeonGit/Postman-Fedora.git
  cd Postman-Fedora
  ```
- 创建 `downloads` 文件夹：`mkdir downloads`
- 下载 Postman 官方 Linux x64 tarball 放入 `downloads/postman-linux-x64.tar.gz`

### 使用方法

```bash
make deps        # 安装依赖（已存在则跳过）
make package     # 构建 RPM 包
make install     # 安装 RPM（需要 sudo）
```

安装后：
- 应用安装在 `/opt/Postman/`
- 可执行文件：`/usr/bin/postman`
- 桌面入口：`/usr/share/applications/postman.desktop`
- 图标：`/usr/share/icons/hicolor/512x512/apps/postman.png`

卸载：`sudo dnf remove postman`

#### 清理构建产物

```bash
make clean       # 清理临时构建目录 (build/)
make distclean   # 清理 build/ 和 out/ 目录
```

### 后续更新

当 Postman 发布新版本时，您可以通过以下步骤进行更新：
1. 清理旧的构建产物：
   ```bash
   make clean
   ```
2. 下载最新的官方 Postman Linux x64 tarball，并将其放入 `downloads/` 目录中（覆盖旧文件）。
3. 构建新版本的 RPM 包：
   ```bash
   make package
   ```
4. 升级安装：
   ```bash
   make install
   ```
   *(或者运行 `sudo dnf upgrade out/postman-*.rpm`)*

### 版本号

版本号从 tarball 内的 `Postman/app/resources/app/package.json` 自动提取，无需手动指定。

### .gitignore

以下产物不会被 Git 跟踪：

- `build/` — 所有构建临时文件和目录
- `out/` — 最终生成的 RPM 安装包
- `downloads/` — 官方 tarball

### 许可证

本项目使用 GPLv3 许可证。Postman 本身为闭源商业软件。

---

<a id="繁體中文"></a>

## 繁體中文

將 Postman 官方 Linux x64 tarball 打包為 Fedora 可用的 RPM 格式。

### 專案背景

Postman 官方只發布通用的 `.tar.gz` 包，不提供 Fedora 原生的 `.rpm` 包。本專案提供 Makefile 驅動的工作流，將官方 tarball 轉換為 Fedora 44 系統可直接使用的 RPM 包。

### 專案結構

```
.
├── Makefile                        # 構建主入口
├── contrib/
│   ├── postman.spec.in             # RPM spec 模板（@@VERSION@@ / @@DATE@@ 構建時替換）
│   └── postman.desktop             # 桌面入口檔案
├── downloads/
│   └── postman-linux-x64.tar.gz   # 官方 tarball（需自行放入）
├── build/                          # 構建生成的臨時檔案目錄（構建時建立）
├── out/                            # 最終生成的 RPM 安裝包（構建時建立）
├── .gitignore
└── LICENSE
```

### 前置要求

- Fedora 44 x86_64
- 克隆本專案：
  ```bash
  git clone https://github.com/JipZeonGit/Postman-Fedora.git
  cd Postman-Fedora
  ```
- 建立 `downloads` 資料夾：`mkdir downloads`
- 下載 Postman 官方 Linux x64 tarball 放入 `downloads/postman-linux-x64.tar.gz`

### 使用方法

```bash
make deps        # 安裝依賴（已存在則跳過）
make package     # 構建 RPM 包
make install     # 安裝 RPM（需要 sudo）
```

安裝後：
- 應用安裝在 `/opt/Postman/`
- 可执行檔案：`/usr/bin/postman`
- 桌面入口：`/usr/share/applications/postman.desktop`
- 圖示：`/usr/share/icons/hicolor/512x512/apps/postman.png`

解除安裝：`sudo dnf remove postman`

#### 清理構建產物

```bash
make clean       # 清理臨時構建目錄 (build/)
make distclean   # 清理 build/ 和 out/ 目錄
```

### 後續更新

當 Postman 發布新版本時，您可以透過以下步驟進行更新：
1. 清理舊的構建產物：
   ```bash
   make clean
   ```
2. 下載最新的官方 Postman Linux x64 tarball，並將其放入 `downloads/` 目錄中（覆蓋舊檔案）。
3. 構建新版本的 RPM 包：
   ```bash
   make package
   ```
4. 升級安裝：
   ```bash
   make install
   ```
   *(或者執行 `sudo dnf upgrade out/postman-*.rpm`)*

### 版本號

版本號從 tarball 內的 `Postman/app/resources/app/package.json` 自動提取，無需手動指定。

### .gitignore

以下產物不會被 Git 追蹤：

- `build/` — 所有構建臨時檔案與目錄
- `out/` — 最終生成的 RPM 安裝包
- `downloads/` — 官方 tarball

### 授權條款

本專案使用 GPLv3 授權條款。Postman 本身為閉源商業軟體。
