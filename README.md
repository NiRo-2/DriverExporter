# DriverExporter

A small Windows batch script that exports **all installed drivers** from the current system using [DISM](https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/dism-command-line-options) (`Deployment Image Servicing and Management`).

Exported files (`.inf`, `.sys`, `.cat`, and related packages) are saved to an `ExportedDrivers` folder in the same directory as the script.

## Requirements

- Windows 10 or later (or Windows Server with DISM available)
- **Administrator** privileges — DISM must run elevated

## Usage

1. Download or clone this repository.
2. Right-click `ExportDrivers.bat` and choose **Run as administrator**.
3. Wait for the export to finish. Progress and status are printed in the console.
4. Find the exported drivers in:

   ```
   <script-folder>\ExportedDrivers\
   ```

No command-line arguments are needed. The output path is always relative to the batch file location.

## What it does

The script:

1. Resolves its own directory (`%~dp0`).
2. Creates `ExportedDrivers` if it does not exist.
3. Runs:

   ```bat
   dism /online /export-driver /destination:"<script-folder>\ExportedDrivers"
   ```

   `/export-driver` exports every third-party driver package in the driver store; no `/driver` filter is needed.

## Notes

- Export time depends on the number and size of installed drivers.
- Re-running the script reuses the same `ExportedDrivers` folder; DISM may overwrite or add files as needed.
- This exports drivers from the **online** Windows image (the running OS), not from an offline `.wim` or `.vhd`.
- Use exported drivers for backup, offline installation on another machine, or troubleshooting — always verify licensing and redistribution rights for third-party drivers.

## License

MIT — see [LICENSE](LICENSE).
