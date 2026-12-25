param(
    [string]$Out = "D:\gmplayfab_build\android",
    [string]$Title = $env:PLAYFAB_TITLE_ID,         # the test title; empty = the extension option
    [string]$AndroidRoot = "D:\Android",             # jdk17, sdk, and gm_user (a copy of GameMaker's user folder)
    [string]$Runtime = "C:\ProgramData\GameMakerStudio2\Cache\runtimes\runtime-2024.14.4.268",
    [int]$Jobs = 4,
    [switch]$AutoTest)
# Builds the PlayFab demo APK on Windows, from a COPY of the project (never the repo folder).
#   powershell -ExecutionPolicy Bypass -File tools\test\build_android.ps1 -AutoTest -Title <your title>
# -AutoTest adds the included file playfab_autotest.txt (first line: the title), so the app runs its autotest by itself
# when it opens (phones have no environment or command line). Output: <Out>\gmplayfab-demo-[autotest-]<stamp>-<commit>.apk,
# a release build signed with Android's debug key. Run python tools\fetch_party_sdk.py --only android first.
# <AndroidRoot>\gm_user holds the GameMaker licence and a local_settings.json with the jdk / sdk / ndk paths, so the IDE's
# own settings stay untouched. Igor's release build stops at Gradle without a keystore: the script then removes the empty
# release signing from the generated Gradle project, signs with the debug key and runs assembleRelease itself.
$ErrorActionPreference = "Continue"  # PowerShell 5 turns a native tool's stderr into errors: failures are checked below
$repo = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$project = "$repo\source\playfab_gml"
$igor = "$Runtime\bin\igor\windows\x64\Igor.exe"
$env:JAVA_HOME = "$AndroidRoot\jdk17"; $env:ANDROID_HOME = "$AndroidRoot\sdk"; $env:ANDROID_SDK_ROOT = "$AndroidRoot\sdk"
$env:GRADLE_OPTS = "-Dorg.gradle.daemon=false"
if (-not (Test-Path "$project\extensions\GMPlayFabParty\AndroidSource\libs-aar\libparty-full-release.aar")) {
    throw "Party SDK missing: run python tools\fetch_party_sdk.py --only android"
}

$stamp = Get-Date -Format "yyyyMMdd-HHmm"
$commit = (git -C $repo rev-parse --short HEAD 2>$null)
if (-not $commit) { $commit = "nocommit" } else { $commit = $commit.Trim() }
if (git -C $repo status --porcelain 2>$null) { $commit += "-dirty" }
$src = "$Out\src_$stamp"
New-Item -ItemType Directory -Force $src | Out-Null
robocopy $project $src /E /XD out /NFL /NDL /NJH /NJS /NP | Out-Null
$pkg = "com.kaguva.gmplayfab"
if ($AutoTest) {
    New-Item -ItemType Directory -Force "$src\datafiles" | Out-Null
    [IO.File]::WriteAllText("$src\datafiles\playfab_autotest.txt", "$Title`n")
    $yyp = "$src\PlayFab.yyp"
    $y = [IO.File]::ReadAllText($yyp)
    $y = $y.Replace('"IncludedFiles":[],', '"IncludedFiles":[{"$GMIncludedFile":"","%Name":"playfab_autotest.txt","CopyToMask":-1,"filePath":"datafiles","name":"playfab_autotest.txt","resourceType":"GMIncludedFile","resourceVersion":"2.0",},],')
    [IO.File]::WriteAllText($yyp, $y)
    if (-not $y.Contains("playfab_autotest.txt")) { throw "-AutoTest: adding playfab_autotest.txt to the copy failed" }
}

$log = "$Out\igor_$stamp.log"
Push-Location $src   # Igor writes output\<Project> under the folder it starts from: keep it in the copy
& $igor "-j=$Jobs" "--project=$src\PlayFab.yyp" "--user=$AndroidRoot\gm_user" "--runtimePath=$Runtime" "--cache=$src\_cache" "--temp=$src\_temp" "--config=Default" "--tf=$src\PlayFab.apk" -- Android Package *> $log
Pop-Location
$proj = "$src\_cache\android\Default"
$gradle = "$proj\$pkg\build.gradle"
if (-not (Test-Path $gradle)) { throw "Igor made no Gradle project: see $log" }
$g = [IO.File]::ReadAllText($gradle)
$g = [regex]::Replace($g, "(?s)\tsigningConfigs \{.*?\n    \}\r?\n", "", 1)
$g = $g.Replace("signingConfig signingConfigs.release", "")
$g = $g.Replace("getIsDefault().set(true)", "getIsDefault().set(true)`n`t`t`tsigningConfig signingConfigs.debug")
[IO.File]::WriteAllText($gradle, $g)
Remove-Item "$proj\$pkg\build\outputs\apk\release\*.apk" -ErrorAction SilentlyContinue
& cmd /c "`"$proj\gradle\gradlew.bat`" -p `"$proj`" --max-workers=$Jobs assembleRelease" *>> $log
$apk = Get-ChildItem "$proj\$pkg\build\outputs\apk\release\*.apk" -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
if (-not $apk) { throw "No APK: see $log" }
$final = "$Out\gmplayfab-demo-$(if ($AutoTest) { "autotest-" })$stamp-$commit.apk"
Copy-Item $apk $final
"APK: $final ($([math]::Round((Get-Item $final).Length/1MB, 1)) MB)"
"Log: $log"
