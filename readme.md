# miniconda EZ Manager 

[English](#english) | [繁體中文](#繁體中文) | [日本語](#日本語)

---

## English

A lightning-fast, pure PowerShell CLI tool for managing your Miniconda/Anaconda environments.This lightweight manager provides a simple, interactive menu to safely list, create, rename, and delete your AI environments.

### Features
* **Zero Bloat:** Starts instantly. Pure CLI experience without eating up your RAM.
* **Smart Menu System:** No more typing long environment names and making typos. Select environments by number for renaming and deleting.
* **Bulletproof Safety:** Built-in protection prevents you from accidentally deleting or renaming the core `base` environment.
* **Auto-Locate Conda:** Finds your Conda installation automatically, even if it wasn't added to your Windows `PATH` during setup.
* **Collision Detection:** Prevents creating environments with duplicate names.

### How to Use
1. Download `miniconda_EZ_manager`.
2. Open **PowerShell** (Running as Administrator is recommended for full permissions).
3. Navigate to the `miniconda_EZ_manager` folder.
4. Run: `.\miniconda_EZ_manager.ps1`
5. Follow the interactive on-screen menu (0-4) to manage your environments.

---

## 繁體中文
這是一個極速、輕量化的純 PowerShell 腳本，專為管理 Miniconda/Anaconda 虛擬環境而生。徹底告別肥大且啟動緩慢的 Anaconda Navigator 圖形介面！透過互動式的純文字選單，您可以安全、快速地查表、新增、重新命名與刪除 AI 環境。

### 核心功能
* **極速輕量：** 點開秒進，純 CLI 介面，完全不吃系統記憶體資源。
* **選單式防呆操作：** 刪除與重新命名全面採用「數字選單」設計，告別手動輸入環境名稱造成的拼字錯誤。
* **核心保護機制：** 內建安全鎖，防止使用者誤刪或修改關鍵的 base 主環境。
* **路徑地毯式搜索：** 即使安裝 Conda 時忘記勾選加入 PATH，腳本依然能自動找出 Conda 執行檔並動態掛載。
* **防撞名偵測：** 建立與改名時自動檢查，避免環境名稱重複衝突。

### 使用方式
1. 下載 `miniconda_EZ_manager`
2. 開啟 PowerShell（建議以「系統管理員身分執行」以確保完整權限）
3. 導航至 `miniconda_EZ_manager` 資料夾
4. 執行: `.\miniconda_EZ_manager.ps1`
5. 依畫面上的數字選單 (0-4) 進行互動式操作

---
## 日本語

Miniconda / Anaconda の仮想環境を管理するための、超高速で軽量な PowerShell CLI ツールです。この軽量マネージャーは、対話型のメニューを通じて、AI 環境のリスト表示、作成、名前変更、削除を安全かつ簡単に行うことができます。

### 主な機能
* **超軽量・高速：** RAM を消費しない純粋な CLI ツールで、一瞬で起動します。
* **メニュー駆動の誤入力防止：** 削除や名前変更は番号を選択するだけ。環境名の手入力によるスペルミスを防ぎます。
* **システム保護機能：** 重要な base 環境を誤って削除または名前変更してしまうのを防ぐ安全ロックを内蔵しています。
* **Conda 自動検出：** インストール時に Windows の PATH に追加していなくても、Conda のパスを自動的に探し出します。
* **名前衝突の回避：** 環境の作成・名前変更時に重複をチェックし、エラーを未然に防ぎます。

### 使用方法
1. `miniconda_EZ_manager` をダウンロードします。
2. PowerShell を開きます（完全な権限を得るために「管理者として実行」を推奨します）。
3.  `miniconda_EZ_manager` フォルダに移動します。
4.  実行：`.\miniconda_EZ_manager.ps1`
5. 画面の指示に従い、メニュー番号 (0-4) を入力して操作します。