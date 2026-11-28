param(
    [Parameter(Mandatory=$true)][ValidateSet('Check','Apply','Restore')][string]$Action,
    [Parameter(Mandatory=$true)][string]$Path
)
$ErrorActionPreference='Stop'
$target=[IO.Path]::GetFullPath($Path)
if([IO.Path]::GetFileName($target) -ine 'CCXProcess.exe' -or
   $target -notmatch '\\Adobe Creative Cloud Experience\\CCXProcess\.exe$') {
    throw 'Target must be CCXProcess.exe in a confirmed Adobe Creative Cloud Experience directory.'
}
if(-not(Test-Path -LiteralPath $target -PathType Leaf)){throw 'Target does not exist.'}
$item=Get-Item -LiteralPath $target
if($item.Attributes -band [IO.FileAttributes]::ReparsePoint){throw 'Refusing a reparse-point target.'}
$backup=$target+'.popup-fix-backup'
$record=$target+'.popup-fix.json'
if($Action -eq 'Check') {
    [pscustomobject]@{Path=$target;Bytes=$item.Length;BackupExists=(Test-Path -LiteralPath $backup);RecordExists=(Test-Path -LiteralPath $record);SignatureStatus=[string](Get-AuthenticodeSignature -LiteralPath $target).Status} | ConvertTo-Json
    exit 0
}
if(Get-Process -Name Photoshop,CCXProcess -ErrorAction SilentlyContinue){throw 'Save work and exit Photoshop and CCXProcess before changing the file.'}
if($Action -eq 'Apply') {
    if($item.Length -eq 0){throw 'Target is already empty; no changes made.'}
    if((Test-Path -LiteralPath $backup) -or (Test-Path -LiteralPath $record)){throw 'Backup or record already exists; inspect it before proceeding.'}
    $hash=(Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash
    Copy-Item -LiteralPath $target -Destination $backup
    if((Get-FileHash -LiteralPath $backup -Algorithm SHA256).Hash -ne $hash){throw 'Backup verification failed; target unchanged.'}
    [pscustomobject]@{Target=$target;Backup=$backup;OriginalSHA256=$hash;CreatedAt=(Get-Date).ToString('o')} | ConvertTo-Json | Set-Content -LiteralPath $record -Encoding UTF8
    try {
        [IO.File]::WriteAllBytes($target,[byte[]]@())
        if((Get-Item -LiteralPath $target).Length -ne 0){throw 'Empty-file verification failed.'}
    } catch {
        Copy-Item -LiteralPath $backup -Destination $target -Force
        throw
    }
    [pscustomobject]@{Result='Component workaround applied; popup outcome requires user testing';Target=$target;Backup=$backup;Bytes=0} | ConvertTo-Json
} else {
    if(-not(Test-Path -LiteralPath $backup -PathType Leaf) -or -not(Test-Path -LiteralPath $record -PathType Leaf)){throw 'Verified backup and record are required.'}
    if($item.Length -ne 0){throw 'Target is no longer empty; refusing to overwrite a possible software update.'}
    $saved=Get-Content -LiteralPath $record -Raw | ConvertFrom-Json
    if($saved.Target -ine $target -or $saved.Backup -ine $backup){throw 'Backup record path mismatch.'}
    if((Get-FileHash -LiteralPath $backup -Algorithm SHA256).Hash -ne $saved.OriginalSHA256){throw 'Backup hash mismatch.'}
    Copy-Item -LiteralPath $backup -Destination $target -Force
    if((Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash -ne $saved.OriginalSHA256){throw 'Restoration verification failed.'}
    [pscustomobject]@{Result='Original restored';Target=$target;BackupRetained=$backup} | ConvertTo-Json
}
