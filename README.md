# windows-vim-setup
Commands to install and configure Vim in Windows Terminal

# Setting Up Vim in Windows Terminal

A quick guide to installing Vim, finding its executable, and adding it to the Windows PATH so it runs from any terminal.

## 1. Install Vim (If Not Already Installed)
Run this in PowerShell or Command Prompt using Windows Package Manager:
```powershell
winget install vim.vim
```

## 2. Find Where `vim.exe` Is Located
If Vim is installed but `vim` is not recognized, search the `C:\` drive for the executable:
```powershell
Get-ChildItem -Path C:\ -Filter vim.exe -Recurse -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName
```

## 3. Add Vim to Your User PATH
Replace `C:\Program Files\Vim` with the folder path found in Step 2 (without `\vim.exe`):
```powershell
[Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", "User") + ";C:\Program Files\Vim", "User")
```

## 4. Restart Terminal & Launch
1. Close Windows Terminal completely.
2. Reopen Windows Terminal.
3. Run Vim:
```powershell
vim
```
