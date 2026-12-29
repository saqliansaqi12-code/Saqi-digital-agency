# ==============================================================================
# Saqi Digital Agency - Lightweight Built-in PowerShell Local HTTP Server
# Zero external dependencies required (Uses native .NET HttpListener)
# ==============================================================================

param(
    [int]$Port = 8080,
    [string]$Path = $PSScriptRoot
)

if (-not (Test-Path $Path)) {
    $Path = (Get-Location).Path
}

$listener = New-Object System.Net.HttpListener
$prefix = "http://localhost:$Port/"
$listener.Prefixes.Add($prefix)

try {
    $listener.Start()
} catch {
    # If 8080 is occupied, try 8081
    $Port = 8081
    $prefix = "http://localhost:$Port/"
    $listener = New-Object System.Net.HttpListener
    $listener.Prefixes.Add($prefix)
    $listener.Start()
}

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  Saqi Digital Agency - Development Server Running" -ForegroundColor Green
Write-Host "  Local URL: $prefix" -ForegroundColor Yellow
Write-Host "  Serving from: $Path" -ForegroundColor Gray
Write-Host "  Press Ctrl+C to stop the server" -ForegroundColor Gray
Write-Host "==========================================================" -ForegroundColor Cyan

$mimeTypes = @{
    ".html" = "text/html; charset=utf-8"
    ".css"  = "text/css; charset=utf-8"
    ".js"   = "application/javascript; charset=utf-8"
    ".json" = "application/json; charset=utf-8"
    ".png"  = "image/png"
    ".jpg"  = "image/jpeg"
    ".jpeg" = "image/jpeg"
    ".gif"  = "image/gif"
    ".svg"  = "image/svg+xml"
    ".ico"  = "image/x-icon"
}

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        $localPath = $request.Url.LocalPath.TrimStart('/')
        if ([string]::IsNullOrEmpty($localPath)) {
            $localPath = "index.html"
        }

        # Normalize URL path to disk file path
        $filePath = Join-Path $Path ($localPath -replace '/', '\')

        if (Test-Path $filePath -PathType Leaf) {
            $ext = [System.IO.Path]::GetExtension($filePath).ToLower()
            $mime = if ($mimeTypes.ContainsKey($ext)) { $mimeTypes[$ext] } else { "application/octet-stream" }
            $response.ContentType = $mime

            $buffer = [System.IO.File]::ReadAllBytes($filePath)
            $response.ContentLength64 = $buffer.Length
            $response.OutputStream.Write($buffer, 0, $buffer.Length)
            $response.StatusCode = 200
        } else {
            $response.StatusCode = 404
            $notFoundHtml = [System.Text.Encoding]::UTF8.GetBytes("<h1>404 - File Not Found</h1><p>$localPath was not found.</p>")
            $response.ContentType = "text/html"
            $response.ContentLength64 = $notFoundHtml.Length
            $response.OutputStream.Write($notFoundHtml, 0, $notFoundHtml.Length)
        }
        $response.Close()
    }
} finally {
    $listener.Stop()
    $listener.Close()
}
