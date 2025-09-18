# Clean LaTeX cache
Write-Host "Cleaning LaTeX cache files..." -ForegroundColor Yellow

$cacheFiles = @("*.aux", "*.bbl", "*.blg", "*.log", "*.out", "*.toc", "*.lof", "*.lot", "*.fdb_latexmk", "*.fls", "*.synctex.gz", "*.nav", "*.snm", "*.vrb", "*.idx", "*.ilg", "*.ind")

foreach ($pattern in $cacheFiles) {
    if (Get-ChildItem $pattern -ErrorAction SilentlyContinue) {
        Remove-Item $pattern -Force
        Write-Host "Deleted: $pattern" -ForegroundColor Green
    }
}

Write-Host "Cache files deleted." -ForegroundColor Green
Write-Host ""

# Build project
$mainFile = "main.tex"  # Update this with your actual main file

if (-not (Test-Path $mainFile)) {
    Write-Host "Error: $mainFile not found!" -ForegroundColor Red
    Write-Host "Please update the mainFile variable in this script." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Building LaTeX project..." -ForegroundColor Yellow

Write-Host "Running first pdflatex pass..." -ForegroundColor Cyan
& pdflatex $mainFile
if ($LASTEXITCODE -ne 0) { 
    Write-Host "Error in first pdflatex pass!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1 
}

Write-Host "Running bibtex..." -ForegroundColor Cyan
& bibtex "main"
if ($LASTEXITCODE -ne 0) { 
    Write-Host "Error in bibtex!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1 
}

Write-Host "Running second pdflatex pass..." -ForegroundColor Cyan
& pdflatex $mainFile
if ($LASTEXITCODE -ne 0) { 
    Write-Host "Error in second pdflatex pass!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1 
}

Write-Host "Running third pdflatex pass..." -ForegroundColor Cyan
& pdflatex $mainFile
if ($LASTEXITCODE -ne 0) { 
    Write-Host "Error in third pdflatex pass!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1 
}

Write-Host ""
Write-Host "Build completed successfully!" -ForegroundColor Green
Write-Host "PDF file should be ready." -ForegroundColor Green
Read-Host "Press Enter to exit"