param(
    [Parameter(Mandatory, ParameterSetName = 'Manager')]
    [string]$ManagerZip,

    [Parameter(ParameterSetName = 'Manager')]
    [Parameter(Mandatory, ParameterSetName = 'HistoricalSave')]
    [string]$SavePackage,

    [Parameter(Mandatory, ParameterSetName = 'HistoricalSave')]
    [switch]$SaveOnly,

    [string]$OutputDirectory = (Join-Path (Split-Path $PSScriptRoot) 'dist')
)

$ErrorActionPreference = 'Stop'

function Copy-ReleaseAsset([string]$Source, [string]$Directory, [string]$Name) {
    $sourcePath = (Resolve-Path -LiteralPath $Source).ProviderPath
    $target = [IO.Path]::GetFullPath((Join-Path $Directory $Name))
    if ($sourcePath -eq $target) { throw '输入文件与发布输出不能是同一个文件。' }

    New-Item -ItemType Directory -Path $Directory -Force | Out-Null
    Copy-Item -LiteralPath $sourcePath -Destination $target -Force
    $hash = (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash.ToLowerInvariant()
    [IO.File]::WriteAllText((Join-Path $Directory 'SHA256SUMS.txt'), "$hash  $Name`n")
    Get-Item -LiteralPath $target | Select-Object Name, Length
}

if (!$SaveOnly) {
    $managerName = Split-Path $ManagerZip -Leaf
    if ($managerName -notmatch '^Mayday-MOD-Manager-Full-(\d+\.\d+\.\d+)\.zip$') {
        throw 'ManagerZip 应为正式版构建产物 Mayday-MOD-Manager-Full-<版本>.zip。'
    }
    $managerVersion = $Matches[1]

    $zip = [IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $ManagerZip).ProviderPath)
    try {
        $required = @(
            'README.md'
            'version.dll'
            'Mods/Mayday.PackageManager.dll'
            'UserData/Loader.cfg'
            'MelonLoader/net35/MelonLoader.dll'
            'MelonLoader/Dependencies/SupportModules/Mono.dll'
            'MelonLoader/Documentation/LICENSE.md'
            'MelonLoader/Documentation/NOTICE.txt'
        )
        foreach ($name in $required) {
            if (!$zip.GetEntry($name)) { throw "管理器 ZIP 缺少 $name" }
        }
        if ([version]$managerVersion -ge [version]'2.1.0') {
            foreach ($name in 'Localization-API.md', 'UserLibs/Mayday.Localization.dll') {
                if (!$zip.GetEntry($name)) { throw "管理器 ZIP 缺少 $name" }
            }
        }
        if ([version]$managerVersion -ge [version]'2.2.0' -and !$zip.GetEntry('MaydayPackageUpdater.exe')) {
            throw '管理器 ZIP 缺少 MaydayPackageUpdater.exe'
        }
        $unexpected = $zip.Entries | Where-Object {
            $_.FullName -notmatch '^(README\.md$|Localization-API\.md$|version\.dll$|MaydayPackageUpdater\.exe$|Mods/Mayday\.PackageManager\.dll$|UserData/Loader\.cfg$|UserLibs/Mayday\.Localization\.dll$|MelonLoader/(net35/|Documentation/|Dependencies/(MonoBleedingEdgePatches/|NetStandardPatches/|SupportModules/Mono\.dll$)))' -or
            $_.FullName -match '(^|/)\.\.(/|$)|[\\:]|(^|/)(Logs|saves)/|\.(log|bak)$'
        }
        if ($unexpected) {
            throw "管理器 ZIP 含有非发布条目：$($unexpected.FullName -join ', ')"
        }
        $config = [IO.StreamReader]::new($zip.GetEntry('UserData/Loader.cfg').Open())
        try {
            if ($config.ReadToEnd() -notmatch '(?m)^mono_bleeding_edge_environment_patches\s*=\s*true\s*$') {
                throw '管理器 ZIP 未启用 Mono 环境补丁。'
            }
        }
        finally { $config.Dispose() }
    }
    finally { $zip.Dispose() }

    Copy-ReleaseAsset $ManagerZip (Join-Path $OutputDirectory "manager-v$managerVersion") $managerName
}

if ($SavePackage) {
    $saveVersion = '0.6.55'
    Copy-ReleaseAsset $SavePackage (Join-Path $OutputDirectory "mayday-save-v$saveVersion") "Mayday-Save-$saveVersion.maydaymod"
}
