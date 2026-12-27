# Windows 11 Pro Lite — Mustafa Edition (Online OTA Updates)

Official online OTA update repository for **Windows 11 Pro Lite — Mustafa Edition** by **Mustafa Alhaj Mustafa**.

## How to Publish a New Windows 11 Update (30 Seconds)
1. Put your new files/scripts inside `sample_update/` and edit `sample_update/apply.ps1`.
2. Run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File Create-UpdatePackage.ps1 -Channel win11 -Version "1.1.0" -NotesAr "تحسينات جديدة" -NotesEn "New improvements"
   ```
3. Create a GitHub Release with tag `win11-v1.1.0` and upload `dist/Mustafa_WIN11_Update_v1.1.0.zip`.
4. Commit & push the updated `manifest.json` to `main`.
