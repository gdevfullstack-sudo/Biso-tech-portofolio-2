$folder = "c:\Users\Gerard\Documents\Biso Tech portofolio\src\components"
$files = Get-ChildItem $folder -Filter "*.tsx"
foreach ($file in $files) {
    $content = [System.IO.File]::ReadAllText($file.FullName)
    $content = $content.Replace("py-section-padding-desktop", "py-[7.5rem]")
    $content = $content.Replace("py-section-padding-mobile", "py-[3.75rem]")
    $content = $content.Replace("max-w-container-max", "max-w-[1280px]")
    $content = $content.Replace("px-gutter", "px-6")
    $content = $content.Replace("gap-stack-lg", "gap-8")
    $content = $content.Replace("gap-stack-md", "gap-4")
    $content = $content.Replace("space-y-stack-lg", "space-y-8")
    $content = $content.Replace("space-y-stack-md", "space-y-4")
    [System.IO.File]::WriteAllText($file.FullName, $content)
    Write-Host "Updated: $($file.Name)"
}
