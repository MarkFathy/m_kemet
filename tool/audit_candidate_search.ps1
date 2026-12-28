param(
  [switch]$ReportOnly,
  [switch]$ArbOnly
)

$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
$featureDir = Join-Path $root 'lib\features\candidate_search'
$testFeatureDir = Join-Path $root 'test\features\candidate_search'
$totalViolations = 0

function Write-CheckResult {
  param(
    [string]$Name,
    [string[]]$Hits
  )
  $count = if ($Hits) { $Hits.Count } else { 0 }
  $script:totalViolations += $count
  $status = if ($count -eq 0) { 'PASS' } else { 'FAIL' }
  Write-Output ("[{0}] {1}: {2}" -f $status, $Name, $count)
  if ($count -gt 0 -and $count -le 40) {
    foreach ($h in $Hits) { Write-Output "  $h" }
  } elseif ($count -gt 40) {
    foreach ($h in ($Hits | Select-Object -First 15)) { Write-Output "  $h" }
    Write-Output "  ... ($($count - 15) more)"
  }
}

function Get-DartFiles {
  param([string]$Path)
  if (-not (Test-Path $Path)) { return @() }
  return Get-ChildItem -Path $Path -Recurse -Filter '*.dart' |
    Where-Object { $_.Name -notlike '*.freezed.dart' -and $_.Name -notlike '*.g.dart' }
}

function RelPath {
  param([string]$FullPath)
  return $FullPath.Replace($root + '\', '').Replace('\', '/')
}

function Check-ArbParity {
  $enPath = Join-Path $root 'lib\l10n\intl_en.arb'
  $arPath = Join-Path $root 'lib\l10n\intl_ar.arb'
  $enJson = Get-Content $enPath -Raw | ConvertFrom-Json
  $arJson = Get-Content $arPath -Raw | ConvertFrom-Json
  $enKeys = @($enJson.PSObject.Properties.Name | Where-Object { $_ -notlike '@*' })
  $arKeys = @($arJson.PSObject.Properties.Name | Where-Object { $_ -notlike '@*' })

  $hits = New-Object System.Collections.Generic.List[string]
  foreach ($k in $enKeys) {
    if ($arKeys -notcontains $k) { $hits.Add("Missing in AR: $k") }
  }
  foreach ($k in $arKeys) {
    if ($enKeys -notcontains $k) { $hits.Add("Missing in EN: $k") }
  }
  foreach ($k in $enKeys) {
    if ($arKeys -notcontains $k) { continue }
    $enVal = [string]$enJson.$k
    $arVal = [string]$arJson.$k
    $enPh = @([regex]::Matches($enVal, '\{[a-zA-Z_][a-zA-Z0-9_]*\}') | ForEach-Object { $_.Value } | Sort-Object -Unique)
    $arPh = @([regex]::Matches($arVal, '\{[a-zA-Z_][a-zA-Z0-9_]*\}') | ForEach-Object { $_.Value } | Sort-Object -Unique)
    if (($enPh -join ',') -ne ($arPh -join ',')) {
      $hits.Add("Placeholder mismatch for '$k': EN=[$($enPh -join ',')] AR=[$($arPh -join ',')]")
    }
  }
  Write-CheckResult -Name "ARB key & placeholder parity (EN=$($enKeys.Count) / AR=$($arKeys.Count))" -Hits $hits.ToArray()
}

if ($ArbOnly) {
  Check-ArbParity
  if (-not $ReportOnly -and $totalViolations -gt 0) { exit 1 }
  exit 0
}

$allFeatureFiles = @(Get-DartFiles $featureDir)
$domainFiles = @($allFeatureFiles | Where-Object { $_.FullName -match '\\domain\\' })
$dataFiles = @($allFeatureFiles | Where-Object { $_.FullName -match '\\data\\' })
$presentationFiles = @($allFeatureFiles | Where-Object { $_.FullName -match '\\presentation\\' })
$blocFiles = @($presentationFiles | Where-Object { $_.Name -like '*_bloc.dart' -or $_.Name -like '*_event.dart' -or $_.Name -like '*_state.dart' })
$stateFiles = @($blocFiles | Where-Object { $_.Name -like '*_state.dart' })
$widgetFiles = @($presentationFiles | Where-Object {
  $_.Name -notlike '*_bloc.dart' -and
  $_.Name -notlike '*_event.dart' -and
  $_.Name -notlike '*_state.dart' -and
  $_.Name -notlike '*_page.dart' -and
  $_.Name -notlike '*_mapper.dart' -and
  $_.Name -notlike '*_actions.dart'
})
$modelFiles = @($allFeatureFiles | Where-Object { $_.FullName -match '\\data\\models\\' })
$entityFiles = @($allFeatureFiles | Where-Object { $_.FullName -match '\\domain\\entities\\' })
$eventFiles = @($blocFiles | Where-Object { $_.Name -like '*_event.dart' })

# 1. presentation/view directory
$viewDir = Join-Path $featureDir 'presentation\view'
$viewHits = if (Test-Path $viewDir) {
  @(Get-ChildItem -Path $viewDir -Recurse -File | ForEach-Object { RelPath $_.FullName })
} else { @() }
Write-CheckResult -Name '1. Legacy presentation/view/ files' -Hits $viewHits

# 2. Hardcoded colors, fontFamily, raw TextStyle( (case-sensitive so context.colors is allowed)
$colorHits = @(Select-String -Path $allFeatureFiles -CaseSensitive -Pattern "color_manager\.dart|AppColors\.|\bColors\.|Color\(0x|fontFamily:|\bTextStyle\(" |
  ForEach-Object { "$(RelPath $_.Path):$($_.LineNumber): $($_.Line.Trim())" })
Write-CheckResult -Name '2. Hardcoded colors/fontFamily/raw TextStyle(' -Hits $colorHits

# 3. copyWith( containing fontSize:
$fontSizeHits = New-Object System.Collections.Generic.List[string]
foreach ($f in $presentationFiles) {
  $lines = Get-Content $f.FullName
  for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match 'copyWith\(' -and $lines[$i] -match 'fontSize:') {
      $fontSizeHits.Add("$(RelPath $f.FullName):$($i + 1): $($lines[$i].Trim())")
    } elseif ($lines[$i] -match 'fontSize:' -and $lines[$i] -notmatch '^\s*//') {
      $fontSizeHits.Add("$(RelPath $f.FullName):$($i + 1): $($lines[$i].Trim())")
    }
  }
}
Write-CheckResult -Name '3. Hardcoded fontSize in presentation/' -Hits $fontSizeHits.ToArray()

# 4. AppScaffold and MediaQuery.of(
$layoutHits = @(Select-String -Path $allFeatureFiles -Pattern '\bAppScaffold\b|MediaQuery\.of\(' |
  ForEach-Object { "$(RelPath $_.Path):$($_.LineNumber): $($_.Line.Trim())" })
Write-CheckResult -Name '4. AppScaffold / MediaQuery.of(' -Hits $layoutHits

# 5. domain/ layer purity (blocks data/, shared/data/, dio, dart:io, material_ui, CacheStorage, S.current; ignores comments)
$domainHits = @(Select-String -Path $domainFiles -Pattern "/data/|shared/data|package:dio|dart:io|material_ui|CacheStorage|\bS\.current\b" |
  Where-Object { $_.Line -notmatch '^\s*(//|\*|/\*)' } |
  ForEach-Object { "$(RelPath $_.Path):$($_.LineNumber): $($_.Line.Trim())" })
Write-CheckResult -Name '5. Domain layer leaks (incl. shared/data)' -Hits $domainHits

# 6. S.current in data/ or presentation/bloc/
$dataBlocFiles = @($dataFiles + $blocFiles)
$sCurrentHits = @(Select-String -Path $dataBlocFiles -Pattern '\bS\.current\b' |
  ForEach-Object { "$(RelPath $_.Path):$($_.LineNumber): $($_.Line.Trim())" })
Write-CheckResult -Name '6. S.current in data/ or bloc/' -Hits $sCurrentHits

# 7. errorMessage / applyErrorMessage / successMessage in Bloc states
$stateErrHits = @(Select-String -Path $stateFiles -Pattern '\b(errorMessage|applyErrorMessage|successMessage)\b' |
  ForEach-Object { "$(RelPath $_.Path):$($_.LineNumber): $($_.Line.Trim())" })
Write-CheckResult -Name '7. Raw errorMessage/successMessage in Bloc state' -Hits $stateErrHits

# 8. shrinkWrap: true (ListView.builder without shrinkWrap is allowed)
$shrinkHits = @(Select-String -Path $presentationFiles -Pattern 'shrinkWrap\s*:\s*true' |
  ForEach-Object { "$(RelPath $_.Path):$($_.LineNumber): $($_.Line.Trim())" })
Write-CheckResult -Name '8. shrinkWrap: true in presentation/' -Hits $shrinkHits

# 9. Logic/services/IO inside presentation/widgets/
$widgetLogicHits = @(Select-String -Path $widgetFiles -Pattern 'sl<|\bSessionManager\b|\bImagePicker\b|\bVideoPlayerController\b|\bFilePicker\b|\bDocumentScanner\b|\.existsSync\(' |
  ForEach-Object { "$(RelPath $_.Path):$($_.LineNumber): $($_.Line.Trim())" })
Write-CheckResult -Name '9. Logic/services/IO in presentation/widgets/' -Hits $widgetLogicHits

# 10. Non-@freezed classes in models, entities (excl. enums & RequestCancellation), events, states
$freezedHits = New-Object System.Collections.Generic.List[string]
foreach ($f in @($modelFiles + $entityFiles + $eventFiles + $stateFiles)) {
  if ($f.Name -eq 'request_cancellation.dart') { continue }
  $content = Get-Content $f.FullName -Raw
  if ($content -notmatch '@[Ff]reezed') {
    $freezedHits.Add((RelPath $f.FullName))
  }
}
Write-CheckResult -Name '10. Non-@freezed models/entities/events/states' -Hits $freezedHits.ToArray()

# 11. Hardcoded UI strings in presentation/ (excludes punctuation, separators, interpolation-only, and comments)
$uiStrHits = New-Object System.Collections.Generic.List[string]
$uiPattern = "(?:Text|hint|label|title|subtitle|message)\s*\(\s*'([^']+)'"
$uiNamedPattern = "(?:hint|label|title|subtitle|message)\s*:\s*'([^']+)'"
foreach ($f in $presentationFiles) {
  $lines = Get-Content $f.FullName
  for ($i = 0; $i -lt $lines.Count; $i++) {
    $line = $lines[$i]
    if ($line -match '^\s*//' -or $line -match '^\s*\*') { continue }
    foreach ($pat in @($uiPattern, $uiNamedPattern)) {
      foreach ($m in [regex]::Matches($line, $pat)) {
        $val = $m.Groups[1].Value.Trim()
        # Exclude pure placeholders, punctuation, em-dash, bullet, percent, pure interpolation, or S.of(...) label concatenations
        if ($val -match '^[\s\-–—•·.,:/%#+0-9$(){}?]+$' -or $val -match '^\$\{?[a-zA-Z0-9_.]+\}?%?$' -or $val -match '^\$\{?s\.[a-zA-Z0-9_]+\}?:\s*\$') { continue }
        $uiStrHits.Add("$(RelPath $f.FullName):$($i + 1): '$val'")
      }
    }
  }
}
Write-CheckResult -Name '11. Hardcoded UI strings in presentation/' -Hits $uiStrHits.ToArray()

# 12. Legacy *Screen or presentation/view/ references across candidate_search, callers, and route_generator.dart
$routeGen = Join-Path $root 'lib\core\navigation\route_generator.dart'
$companyMain = Join-Path $root 'lib\features\company\presentation\main\company_main_page.dart'
$savedCandidates = Join-Path $root 'lib\features\bookmarks\presentation\saved\saved_candidates_page.dart'
$screenCheckFiles = @(
  $allFeatureFiles +
  (Get-DartFiles $testFeatureDir) +
  (Get-Item $routeGen) +
  (Get-Item $companyMain) +
  (Get-Item $savedCandidates)
)
$legacyRefPattern = '\bCandidateSearchScreen\b|candidate_search/presentation/view/'
$screenHits = @(Select-String -Path $screenCheckFiles -Pattern $legacyRefPattern |
  ForEach-Object { "$(RelPath $_.Path):$($_.LineNumber): $($_.Line.Trim())" })
Write-CheckResult -Name '12. Legacy candidate_search *Screen/view references' -Hits $screenHits

# 13. ARB parity
Check-ArbParity

Write-Output ''
Write-Output "Total violations: $totalViolations"
if (-not $ReportOnly -and $totalViolations -gt 0) {
  exit 1
}
exit 0
