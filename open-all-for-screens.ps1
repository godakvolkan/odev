# Opens available Newman reports in the default browser for quick screenshots
$ErrorActionPreference = 'SilentlyContinue'

$paths = @(
	"newman-report.html",
	"newman-report-htmlextra.html",
	"reports\newman-report.html"
)

foreach ($p in $paths) {
	if (Test-Path $p) {
		Write-Host "Opening: $p"
		Start-Process $p
	} else {
		Write-Host "Not found: $p"
	}
}

Write-Host "Done. Use DevTools > Command Menu (Ctrl+Shift+P) > 'Capture full size screenshot' to save full-page images."
