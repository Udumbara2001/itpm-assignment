# Assignment 1 — Transliteration Accuracy Testing (Option 1)

**Course:** IT3040 — IT Project Management
**Application under test:** https://tmrtools.com/
**Function tested:** Singlish → Sinhala transliteration

This repository contains 50 automated negative test cases that demonstrate where
the Chat Sinhala transliteration function on the application above fails to
correctly convert chat-style Singlish into Sinhala. Each case targets one or
more of the 24 Singlish input types defined in Appendix 1 of the assignment
brief, with at least two cases per type plus two additional free-choice cases.

## Repository contents

| File | Purpose |
|---|---|
| `test_automation.py` | Playwright automation script. Reads inputs from the Excel, drives the chat-translator UI, captures actual outputs, and writes Pass/Fail status back to the Excel. |
| `Assignment 1 - Test cases.xlsx` | The 50 test cases. Sheet name: `' Test cases'`. Columns: `Test Case ID`, `Input length type`, `Input`, `Expected output`, `Actual output`, `Status`, `Singlish input types covered`, `Evidence or rationale for the input type covered`. |
| `README.md` | This file. |

## Prerequisites

- Windows 10 or 11
- Python 3.11 or 3.12
- Google Chrome (recommended) or let Playwright install Chromium automatically

## One-time setup

1. Clone or download this repository.
2. Open Command Prompt or PowerShell and `cd` into the project folder, e.g.:
   ```
   cd /d D:\test_automation
   ```
3. Install Python dependencies:
   ```
   pip install playwright openpyxl
   ```
4. Install the Playwright browsers:
   ```
   python -m playwright install
   ```

## Running the tests

From the project folder, run the following command on a single line:

```
python test_automation.py --excel "Assignment 1 - Test cases.xlsx" --url "https://tmrtools.com/" --wait-ms 10000 --type-delay-ms 80 --slow-mo-ms 200 --save-every 1 --keep-open --input-col "Input" --expected-col "Expected output"
```

What happens:

1. A Chrome window opens and navigates to the chat-translator page.
2. For every row in the Excel, the script types the `Input` value into the
   English textarea, waits for the Sinhala output, reads it, and writes the
   result into the `Actual output` column.
3. The script compares `Actual output` against `Expected output` and writes
   `PASS` or `FAIL` into the `Status` column.
4. Progress is saved after every row (`--save-every 1`).
5. When all 50 rows are processed, the browser stays open
   (`--keep-open`); press `Ctrl+C` in the terminal to close it.

### Useful flags

| Flag | Purpose | Default |
|---|---|---|
| `--excel` | Path to the Excel workbook | `Assignment 1 - Test cases.xlsx` |
| `--url` | Application URL | `https://www.pixelssuite.com/chat-translator` (override with `--url "https://tmrtools.com/"`) |
| `--wait-ms` | Milliseconds to wait after typing each input before reading the output | `5000` |
| `--type-delay-ms` | Per-character typing delay in milliseconds | `30` |
| `--slow-mo-ms` | Slow-motion delay applied to all Playwright actions | `0` |
| `--save-every N` | Save the workbook after every N processed rows | `0` (only at end) |
| `--keep-open` | Keep the browser open after the run finishes | off |
| `--headless` | Run without showing the browser window | off |

If the page is slow to respond, increase `--wait-ms` (10000 works reliably for
most inputs).

## Excel format

- **Sheet name:** `' Test cases'` (note the leading space).
- **Header row:** row 1.
- **TC IDs:** all 50 begin with `Neg_` because every case is a negative case
  (a scenario where the transliteration function fails).
- **Input length type:** `S` (≤30 characters), `M` (31–299), or `L` (300–450).
- **Singlish input types covered / Evidence or rationale:** for cases that
  cover multiple Singlish input types, columns A–F are merged across multiple
  rows and each sub-row in columns G–H records one type with its
  evidence/rationale, following the Appendix 2 template.

## Notes

- The script auto-detects the input/output textareas on the chat-translator
  page using their placeholder attributes (`English` / `Sinhala`).
- The expected outputs in the Excel reflect the correct Sinhala
  transliteration the application *should* have produced for each input.
- All 50 cases produce `FAIL` results, demonstrating the application's
  inability to correctly handle a wide range of informal Singlish input.
