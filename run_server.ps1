# PXUL Premium Vape Store - Local Server
Add-Type -AssemblyName System.Web

$port = 8080
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")

try {
    $listener.Start()
} catch {
    Write-Host "==========================================================" -ForegroundColor Red
    Write-Host "No se pudo iniciar el servidor en el puerto $port." -ForegroundColor Red
    Write-Host "Intentando puerto alternativo 8081..." -ForegroundColor Yellow
    
    $port = 8081
    $listener = New-Object System.Net.HttpListener
    $listener.Prefixes.Add("http://localhost:$port/")
    try {
        $listener.Start()
    } catch {
        Write-Error "No se pudo iniciar el servidor. Asegúrate de no estar ejecutando otro servidor en los mismos puertos."
        Exit
    }
}

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  PXUL PREMIUM VAPE STORE - SERVIDOR LOCAL ACTIVO" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "El servidor está corriendo en la siguiente dirección:"
Write-Host "👉 http://localhost:$port/" -ForegroundColor Yellow
Write-Host "(Mantén presionada la tecla Ctrl y haz clic en el enlace para abrirlo)"
Write-Host "Para detener el servidor, presiona Ctrl+C en esta consola."
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "Log de Peticiones:" -ForegroundColor DarkGray

while ($listener.IsListening) {
    try {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        # Get the requested path and decode URL
        $rawUrl = [System.Web.HttpUtility]::UrlDecode($request.RawUrl)
        $path = $rawUrl.Split('?')[0]
        
        # Normalize path separators
        $path = $path.Replace('/', [System.IO.Path]::DirectorySeparatorChar)
        
        # Default document
        if ($path -eq "\" -or $path -eq "") {
            $path = "\index.html"
        }
        
        # Construct absolute path safely
        $baseDir = [System.IO.Path]::GetFullPath($PSScriptRoot)
        $fullPath = [System.IO.Path]::GetFullPath((Join-Path $baseDir $path))
        
        # Check that target file is within the base workspace directory (prevents path traversal)
        if (-not $fullPath.StartsWith($baseDir, [System.StringComparison]::OrdinalIgnoreCase)) {
            $response.StatusCode = 403
            $bytes = [System.Text.Encoding]::UTF8.GetBytes("403 Forbidden")
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
            $response.Close()
            Write-Host "$(Get-Date -Format 'HH:mm:ss') - 403 Forbidden - Petición fuera de directorio: $rawUrl" -ForegroundColor Red
            continue
        }

        # Check if requested path is a directory, append index.html if so
        if (Test-Path $fullPath -PathType Container) {
            $fullPath = Join-Path $fullPath "index.html"
        }

        if (Test-Path $fullPath -PathType Leaf) {
            $bytes = [System.IO.File]::ReadAllBytes($fullPath)
            
            # Determine mime type
            $ext = [System.IO.Path]::GetExtension($fullPath).ToLower()
            $contentType = "application/octet-stream"
            switch ($ext) {
                ".html" { $contentType = "text/html; charset=utf-8" }
                ".htm"  { $contentType = "text/html; charset=utf-8" }
                ".css"  { $contentType = "text/css; charset=utf-8" }
                ".js"   { $contentType = "application/javascript; charset=utf-8" }
                ".png"  { $contentType = "image/png" }
                ".jpg"  { $contentType = "image/jpeg" }
                ".jpeg" { $contentType = "image/jpeg" }
                ".gif"  { $contentType = "image/gif" }
                ".svg"  { $contentType = "image/svg+xml" }
                ".ico"  { $contentType = "image/x-icon" }
                ".json" { $contentType = "application/json; charset=utf-8" }
            }
            
            $response.ContentType = $contentType
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
            Write-Host "$(Get-Date -Format 'HH:mm:ss') - 200 OK - $rawUrl" -ForegroundColor Green
        } else {
            $response.StatusCode = 404
            $bytes = [System.Text.Encoding]::UTF8.GetBytes("404 Not Found")
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
            Write-Host "$(Get-Date -Format 'HH:mm:ss') - 404 Not Found - $rawUrl" -ForegroundColor Yellow
        }
        $response.Close()
    } catch {
        if ($listener.IsListening) {
            Write-Host "Error al procesar la petición: $_" -ForegroundColor DarkRed
        }
    }
}
