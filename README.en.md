# Multi-Timeframe Replay Pro · Forex Historical Replay Trainer

<p align="center">
  <a href="README.md">简体中文</a> &nbsp;·&nbsp; <b>English</b>
</p>

<p align="center">
  <a href="https://github.com/chinaliyue/multi-timeframe-replay-pro"><img src="repo-qr.png" width="160" alt="Scan to open the repository"></a>
  <br>
  <sub>Scan with your phone to open the repository — easiest way to share it</sub>
</p>

> A portable Windows desktop app. It replays **real MT4 history bar by bar**, keeps several timeframes in sync,
> and lets you practise entries, adds, break-even, partial exits and exits by hand — **train your skills without risking real money.**

![Main window](screenshots/app.jpg)

## Features

| Module | Description |
|---|---|
| **Bar-by-bar replay** | Built on 1-minute data, advanced in real time: play / pause / step / step 10 / jump to a given time |
| **Multi-timeframe sync** | A higher timeframe on the main chart plus a lower one below, both advancing together (M1–W1); switch to single-chart mode to focus |
| **Indicators** | MA, triple MA, Bollinger Bands, RSI, Alligator, MACD, Volume; all parameters and colours are adjustable and remembered |
| **Chart pending orders** | Right-click any price to place Buy/Sell Limit or Buy/Sell Stop; they fill when the replay price crosses them bar by bar |
| **Simulated trading** | Buy/sell, add, break-even, reverse, close 30% / 50% / in profit, close all; hotkeys `W S D C F Z X A`, so you can practise one-handed |
| **Position management** | Independent stop-loss and take-profit per position, live floating P/L, close a position by double-clicking its row **or its entry line on the chart** |
| **Margin** | 500:1 leverage by default; used margin, free margin and margin level shown live; forced liquidation below 50% |
| **Statistics** | Equity, return, net profit, max drawdown, win rate, profit factor, payoff ratio, trade count, average/largest win & loss… |
| **Trade list** | Per-trade details (side / entry / exit / reason / P/L) with virtual scrolling — tens of thousands of rows stay smooth |
| **Equity curve** | Updates live with every trade; drag to resize |
| **Report export** | One click exports an HTML/PDF replay report (KPI cards, equity curve, trade list) and opens it in your browser |
| **Bilingual UI** | `EN` / `中文` toggle in the top bar; native menus and help windows follow |
| **Dark / light theme** | Dark by default, one-click switch |
| **Help** | `F1` hotkeys, data import guide, About (version) |

![Exported replay report](screenshots/report.jpg)

## Download & install (Windows 10 / 11 · 64-bit)

Portable build — no installer, just unzip:

1. Open [Releases](../../releases/latest) and download the package (about 152 MB): one `MTFR-Pro-x.y.z-win64.zip` file, unzip it
2. You get a `MTFR-Pro` folder
3. Double-click **`多周期复盘.exe`** inside it (nothing to install; you can copy the folder to a USB stick)

### Historical data

- To start right away: download `MTFR-data-XAUUSD-EURUSD.zip` (about 184 MB) from the [sample data Release](../../releases/tag/data-v1),
  unzip it and put `XAUUSD1.hst` and `EURUSD1.hst` into `MTFR-Pro\resources\app\data\`,
  then restart the app — they show up in the built-in data dropdown.
- Using your own data: MT4 **1-minute `.hst`** (or BIN) files can be loaded via "Import 1-minute data"; the first import builds a parse cache, afterwards the same file opens instantly.

## How to use

1. Import 1-minute data (or pick the built-in data from the dropdown)
2. Set the replay start time (default 2010-01-01) and click "Start / Jump to this time"
3. Space to play, `W` to buy, `S` to sell, `D` for break-even, `A` to close all; step bar by bar when you need detail
4. Watch floating P/L, margin, statistics and the trade list on the right
5. When done, click "Export report" to save an HTML/PDF summary

### Hotkeys

`W` buy / `S` sell / `D` break-even / `C` close-in-profit / `F` reverse / `Z` close 30% / `X` close 50% / `A` close all
`Space` play / `←→` step / `↑↓` step 10 / `R` reset replay (double-press to confirm) / `Ctrl+O` import / `F1` help

## Trial & licence

- **Free trial: 10 launches**, full functionality.
- Afterwards the app switches to **read-only mode**: you can still see charts, replay, statistics and the trade list, but **cannot open positions, close them, reset or export reports**. Activating restores everything immediately, no restart needed.
- **Pricing**: **lifetime ¥888** (USDT $128) / **monthly ¥88** (USDT $13) / 12 months ¥1056
- **How to buy**: WeChat / Alipay QR code, or USDT (TRC20). After paying, send the **machine code plus a payment screenshot / transaction hash** to
  **WeChat / Alipay +86 18296025272, email vn18@qq.com**; you will receive a licence key to paste into the app.

| WeChat | Alipay | USDT (TRC20) |
|---|---|---|
| ![WeChat](pay/wechat.jpg) | ![Alipay](pay/alipay.jpg) | ![USDT](pay/usdt-trc20.jpg) |

### Activating

1. In the app click **"Activate / Buy"** on the yellow read-only banner (or menu **Help → Activate / Buy…**)
2. Copy the machine code and send it to the author; you get a key starting with `MTFR1-`
3. Paste it into the licence field and click **Activate** — it takes effect immediately

> A licence is bound to the machine code. Changing computer, reinstalling Windows, renaming the host or replacing a network card changes the machine code and requires a new key.

## FAQ

**Antivirus warning?**
The portable build is an unsigned Electron app; some scanners flag it. Add the folder to your trusted list (the source is not public, but file hashes can be verified).

**Data import is slow?**
The first import of 1-minute data builds a parse cache (hundreds of thousands of bars); the same file opens instantly afterwards. The cache lives in `%APPDATA%\多周期复盘-cache\`.

**Where is my session saved?**
`%APPDATA%\forex-replay-desktop\replay-session.json`. Copy it to a new machine to continue where you left off.

**Can I trade real money with it?**
No, and that is not planned. This is a **replay trainer** — every fill is simulated and nothing here is investment advice.

**Mac / mobile support?**
Windows 64-bit only for now.

## Version history

See [CHANGELOG.md](CHANGELOG.md).

## Licence

**Proprietary software, all rights reserved.**
Copying, modifying, distributing, reselling or commercial use without written permission is prohibited. See [LICENSE](LICENSE).

> Payment codes and contact details are for licence purchase only. This is a historical-market replay trainer, **not investment advice** — trade at your own risk.
