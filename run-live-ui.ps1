$ErrorActionPreference = "Stop"

$repoRoot = $PSScriptRoot
$venvPython = Join-Path $repoRoot ".venv\Scripts\python.exe"
$originalMicrositeUrl = $env:MICROSITE_URL
$originalUsername = $env:ASSISTANT_USERNAME
$originalPassword = $env:ASSISTANT_PASSWORD
$exitCode = 1

try {
    $micrositeUrl = Read-Host "Microsite root URL (no trailing slash)"
    $uri = $null
    if (-not [Uri]::TryCreate($micrositeUrl, [UriKind]::Absolute, [ref]$uri)) {
        throw "Enter a valid absolute microsite URL."
    }
    if ($uri.Scheme -notin @("http", "https")) {
        throw "The microsite URL must use HTTP or HTTPS."
    }
    if ($micrositeUrl.EndsWith("/")) {
        throw "MICROSITE_URL must not end with a slash."
    }

    $username = Read-Host "Microsite test username"
    if ([string]::IsNullOrWhiteSpace($username)) {
        throw "A microsite test username is required."
    }

    $securePassword = Read-Host "Microsite test password" -AsSecureString
    if ($securePassword.Length -eq 0) {
        throw "A microsite test password is required."
    }

    $passwordPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePassword)
    try {
        $env:MICROSITE_URL = $micrositeUrl
        $env:ASSISTANT_USERNAME = $username
        $env:ASSISTANT_PASSWORD = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($passwordPointer)
    }
    finally {
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer)
    }

    if (-not (Test-Path $venvPython)) {
        Write-Host "Creating project virtual environment..."
        & python -m venv (Join-Path $repoRoot ".venv")
        if ($LASTEXITCODE -ne 0) {
            throw "Could not create the virtual environment."
        }
    }

    $robotPackage = Join-Path $repoRoot ".venv\Lib\site-packages\robot\__init__.py"
    if (-not (Test-Path $robotPackage)) {
        Write-Host "Installing project requirements..."
        & $venvPython -m pip install -r (Join-Path $repoRoot "requirements.txt")
        if ($LASTEXITCODE -ne 0) {
            throw "Could not install project requirements."
        }
    }
    if (-not (Test-Path $robotPackage)) {
        throw "Robot Framework is still missing after installing project requirements."
    }

    Write-Host "Running non-data-creating UI page checks against $micrositeUrl..."
    & $venvPython -m robot --outputdir (Join-Path $repoRoot "results") `
        (Join-Path $repoRoot "Tests\04_UI\00_Essentials") `
        (Join-Path $repoRoot "Tests\04_UI\01_Contacts")
    $exitCode = $LASTEXITCODE
}
finally {
    $env:MICROSITE_URL = $originalMicrositeUrl
    $env:ASSISTANT_USERNAME = $originalUsername
    $env:ASSISTANT_PASSWORD = $originalPassword
}

exit $exitCode
