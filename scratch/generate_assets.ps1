Add-Type -AssemblyName System.Drawing

$rootDir = "d:\DiziFin"
$imagesDir = Join-Path $rootDir "assets\images"
$bannersDir = Join-Path $rootDir "assets\banners"
$illustrationsDir = Join-Path $rootDir "assets\illustrations"
$partnersDir = Join-Path $rootDir "assets\partners"

@($imagesDir, $bannersDir, $illustrationsDir, $partnersDir) | ForEach-Object {
    if (-not (Test-Path $_)) { New-Item -ItemType Directory -Path $_ -Force | Out-Null }
}

function Save-Bitmap($bmp, $path) {
    $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
}

function Make-Font([string]$family, [float]$size, [System.Drawing.FontStyle]$style) {
    return New-Object System.Drawing.Font($family, $size, $style)
}

# 1. assets/images/dizifin_logo.png (Width 360, Height 90)
$bmp = New-Object System.Drawing.Bitmap 360, 90
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$g.Clear([System.Drawing.Color]::Transparent)

$teal = [System.Drawing.Color]::FromArgb(102, 191, 191)
$tealBrush = New-Object System.Drawing.SolidBrush $teal
# Chevron 1
$pts1 = @(
    New-Object System.Drawing.PointF 20, 25
    New-Object System.Drawing.PointF 45, 45
    New-Object System.Drawing.PointF 20, 65
    New-Object System.Drawing.PointF 35, 65
    New-Object System.Drawing.PointF 60, 45
    New-Object System.Drawing.PointF 35, 25
)
$g.FillPolygon($tealBrush, $pts1)
# Chevron 2
$pts2 = @(
    New-Object System.Drawing.PointF 48, 25
    New-Object System.Drawing.PointF 73, 45
    New-Object System.Drawing.PointF 48, 65
    New-Object System.Drawing.PointF 63, 65
    New-Object System.Drawing.PointF 88, 45
    New-Object System.Drawing.PointF 63, 25
)
$g.FillPolygon($tealBrush, $pts2)

$font = Make-Font "Arial" 36 ([System.Drawing.FontStyle]::Bold)
$darkBlue = [System.Drawing.Color]::FromArgb(20, 43, 58)
$textBrush = New-Object System.Drawing.SolidBrush $darkBlue
$g.DrawString("DiziFin", $font, $textBrush, 98, 20)
$g.Dispose()
Save-Bitmap $bmp (Join-Path $imagesDir "dizifin_logo.png")

# 2. assets/images/app_logo.png (128x128)
$bmp = New-Object System.Drawing.Bitmap 128, 128
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::Transparent)
$rect = New-Object System.Drawing.Rectangle 4, 4, 120, 120
$bgBrush = New-Object System.Drawing.SolidBrush $teal
$g.FillEllipse($bgBrush, $rect)
$whiteBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
$pts1 = @(
    New-Object System.Drawing.PointF 30, 40
    New-Object System.Drawing.PointF 55, 64
    New-Object System.Drawing.PointF 30, 88
    New-Object System.Drawing.PointF 45, 88
    New-Object System.Drawing.PointF 70, 64
    New-Object System.Drawing.PointF 45, 40
)
$g.FillPolygon($whiteBrush, $pts1)
$pts2 = @(
    New-Object System.Drawing.PointF 58, 40
    New-Object System.Drawing.PointF 83, 64
    New-Object System.Drawing.PointF 58, 88
    New-Object System.Drawing.PointF 73, 88
    New-Object System.Drawing.PointF 98, 64
    New-Object System.Drawing.PointF 73, 40
)
$g.FillPolygon($whiteBrush, $pts2)
$g.Dispose()
Save-Bitmap $bmp (Join-Path $imagesDir "app_logo.png")

# 3. assets/images/profile_placeholder.png (128x128)
$bmp = New-Object System.Drawing.Bitmap 128, 128
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::Transparent)
$lightTeal = [System.Drawing.Color]::FromArgb(228, 241, 241)
$g.FillEllipse((New-Object System.Drawing.SolidBrush $lightTeal), 4, 4, 120, 120)
$avatarPen = New-Object System.Drawing.Pen $teal, 4
$g.DrawEllipse($avatarPen, 4, 4, 120, 120)
$g.FillEllipse($tealBrush, 44, 25, 40, 40)
$g.FillPie($tealBrush, 24, 65, 80, 80, 180, 180)
$g.Dispose()
Save-Bitmap $bmp (Join-Path $imagesDir "profile_placeholder.png")

# 4. assets/banners/home_banner_1.png (700x340)
$bmp = New-Object System.Drawing.Bitmap 700, 340
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$rect = New-Object System.Drawing.Rectangle 0, 0, 700, 340
$gradBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    $rect,
    [System.Drawing.Color]::FromArgb(26, 128, 130),
    [System.Drawing.Color]::FromArgb(102, 191, 191),
    135
)
$g.FillRectangle($gradBrush, $rect)
$hFont = Make-Font "Arial" 28 ([System.Drawing.FontStyle]::Bold)
$subFont = Make-Font "Arial" 22 ([System.Drawing.FontStyle]::Regular)
$g.DrawString("Recharge, Pay Bills`n& More", $hFont, [System.Drawing.Brushes]::White, 40, 60)
$subBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(220, 255, 255))
$g.DrawString("All in One App", $subFont, $subBrush, 40, 180)

$phoneRect = New-Object System.Drawing.Rectangle 460, 40, 180, 280
$phoneBg = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(245, 252, 252))
$g.FillRectangle($phoneBg, $phoneRect)
$phoneBorder = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(20, 43, 58)), 6
$g.DrawRectangle($phoneBorder, $phoneRect)
$notch = New-Object System.Drawing.Rectangle 520, 45, 60, 10
$g.FillRectangle([System.Drawing.Brushes]::Black, $notch)
$dFont = Make-Font "Arial" 12 ([System.Drawing.FontStyle]::Bold)
$g.DrawString("DiziFin Pay", $dFont, $textBrush, 490, 80)
for ($r = 0; $r -lt 2; $r++) {
    for ($c = 0; $c -lt 2; $c++) {
        $bx = 485 + ($c * 70)
        $by = 130 + ($r * 70)
        $g.FillEllipse($tealBrush, $bx, $by, 45, 45)
    }
}
$g.Dispose()
Save-Bitmap $bmp (Join-Path $bannersDir "home_banner_1.png")

# 5. assets/banners/home_banner_2.png (700x340)
$bmp = New-Object System.Drawing.Bitmap 700, 340
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$rect = New-Object System.Drawing.Rectangle 0, 0, 700, 340
$gradBrush2 = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    $rect,
    [System.Drawing.Color]::FromArgb(0, 114, 181),
    [System.Drawing.Color]::FromArgb(102, 191, 191),
    120
)
$g.FillRectangle($gradBrush2, $rect)
$g.DrawString("Fast & Secure`nBill Payments", $hFont, [System.Drawing.Brushes]::White, 40, 60)
$g.DrawString("Instant Cashback on Every Recharge", $subFont, $subBrush, 40, 180)
$g.Dispose()
Save-Bitmap $bmp (Join-Path $bannersDir "home_banner_2.png")

# 6. assets/banners/home_banner_3.png & promotional_banner.png
$bmp = New-Object System.Drawing.Bitmap 700, 340
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$rect = New-Object System.Drawing.Rectangle 0, 0, 700, 340
$jioBgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    $rect,
    [System.Drawing.Color]::FromArgb(24, 110, 115),
    [System.Drawing.Color]::FromArgb(60, 175, 175),
    0
)
$g.FillRectangle($jioBgBrush, $rect)
$g.FillEllipse([System.Drawing.Brushes]::Red, 40, 30, 60, 60)
$jFont = Make-Font "Arial" 16 ([System.Drawing.FontStyle]::Bold)
$g.DrawString("Jio", $jFont, [System.Drawing.Brushes]::White, 52, 48)
$trustFont = Make-Font "Arial" 16 ([System.Drawing.FontStyle]::Bold)
$g.DrawString("SAME TRUST", $trustFont, [System.Drawing.Brushes]::White, 115, 35)
$valFont = Make-Font "Arial" 18 ([System.Drawing.FontStyle]::Bold)
$valBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(245, 230, 90))
$g.DrawString("BETTER VALUE!", $valFont, $valBrush, 115, 60)

$planRect = New-Object System.Drawing.Rectangle 40, 110, 320, 190
$planBg = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(235, 250, 250))
$g.FillRectangle($planBg, $planRect)
$pFont = Make-Font "Arial" 18 ([System.Drawing.FontStyle]::Bold)
$g.DrawString("Jio ₹299 Plan", $pFont, $textBrush, 55, 125)
$detFont = Make-Font "Arial" 12 ([System.Drawing.FontStyle]::Regular)
$g.DrawString("• 1.5 GB/Day`n• Unlimited Calls`n• 100 SMS/Day", $detFont, $textBrush, 55, 160)

$g.DrawString("28", (Make-Font "Arial" 36 ([System.Drawing.FontStyle]::Bold)), $tealBrush, 260, 160)
$g.DrawString("Days", (Make-Font "Arial" 14 ([System.Drawing.FontStyle]::Bold)), $tealBrush, 268, 220)

$phoneRect = New-Object System.Drawing.Rectangle 460, 25, 170, 290
$g.FillRectangle([System.Drawing.Brushes]::White, $phoneRect)
$g.DrawRectangle($phoneBorder, $phoneRect)
$g.FillEllipse([System.Drawing.Brushes]::Red, 505, 120, 80, 80)
$g.DrawString("Jio", (Make-Font "Arial" 22 ([System.Drawing.FontStyle]::Bold)), [System.Drawing.Brushes]::White, 520, 145)
$g.Dispose()

Save-Bitmap $bmp (Join-Path $bannersDir "promotional_banner.png")
Copy-Item (Join-Path $bannersDir "promotional_banner.png") (Join-Path $bannersDir "home_banner_3.png")

# 7. assets/illustrations/referral_illustration.png (300x300)
$bmp = New-Object System.Drawing.Bitmap 300, 300
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::Transparent)
$boxBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(60, 175, 185))
$g.FillRectangle($boxBrush, 60, 120, 180, 140)
$goldBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(250, 200, 50))
$g.FillRectangle($goldBrush, 135, 120, 30, 140)
$lidBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(75, 195, 205))
$g.FillRectangle($lidBrush, 45, 95, 210, 35)
$g.FillRectangle($goldBrush, 135, 95, 30, 35)
$g.FillEllipse($goldBrush, 100, 60, 45, 45)
$g.FillEllipse($goldBrush, 155, 60, 45, 45)
$coinPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(220, 160, 20)), 2
$coins = @(@(40, 70), @(240, 80), @(30, 160), @(260, 170), @(100, 30), @(190, 40))
foreach ($c in $coins) {
    $g.FillEllipse($goldBrush, $c[0], $c[1], 30, 30)
    $g.DrawEllipse($coinPen, $c[0], $c[1], 30, 30)
}
$g.Dispose()
Save-Bitmap $bmp (Join-Path $illustrationsDir "referral_illustration.png")

# 8. assets/illustrations/transaction_empty.png (300x300)
$bmp = New-Object System.Drawing.Bitmap 300, 300
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::Transparent)
$bgLight = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(235, 248, 248))
$g.FillEllipse($bgLight, 20, 20, 260, 260)
$paperPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(168, 230, 230)), 4
$g.FillRectangle([System.Drawing.Brushes]::White, 90, 70, 110, 140)
$g.DrawRectangle($paperPen, 90, 70, 110, 140)
$linePen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(200, 230, 230)), 4
$g.DrawLine($linePen, 110, 100, 175, 100)
$g.DrawLine($linePen, 110, 120, 180, 120)
$g.DrawLine($linePen, 110, 140, 160, 140)
$g.DrawLine($linePen, 110, 160, 170, 160)
$magPen = New-Object System.Drawing.Pen ($teal), 8
$g.DrawEllipse($magPen, 150, 130, 70, 70)
$g.DrawLine($magPen, 205, 185, 240, 220)
$g.Dispose()
Save-Bitmap $bmp (Join-Path $illustrationsDir "transaction_empty.png")

# 9. assets/illustrations/support_illustration.png (300x200)
$bmp = New-Object System.Drawing.Bitmap 300, 200
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::Transparent)
$g.DrawArc((New-Object System.Drawing.Pen $teal, 10), 80, 40, 140, 140, 180, 180)
$g.FillEllipse($tealBrush, 70, 95, 30, 50)
$g.FillEllipse($tealBrush, 200, 95, 30, 50)
$g.DrawArc((New-Object System.Drawing.Pen $teal, 6), 90, 110, 70, 70, 40, 100)
$g.FillEllipse($tealBrush, 155, 150, 16, 16)
$g.Dispose()
Save-Bitmap $bmp (Join-Path $illustrationsDir "support_illustration.png")

# 10. assets/illustrations/company_building.png (400x160)
$bmp = New-Object System.Drawing.Bitmap 400, 160
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::Transparent)
$bldgPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(168, 230, 230)), 2
$bldgs = @(
    @(20, 80, 40, 80),
    @(65, 40, 50, 120),
    @(120, 20, 45, 140),
    @(170, 60, 55, 100),
    @(230, 30, 45, 130),
    @(280, 50, 50, 110),
    @(335, 75, 45, 85)
)
foreach ($b in $bldgs) {
    $g.DrawRectangle($bldgPen, $b[0], $b[1], $b[2], $b[3])
    for ($y = $b[1] + 15; $y -lt 150; $y += 20) {
        $g.DrawLine($bldgPen, $b[0] + 8, $y, $b[0] + $b[2] - 8, $y)
    }
}
$g.Dispose()
Save-Bitmap $bmp (Join-Path $illustrationsDir "company_building.png")

# 11. PARTNERS (280x120 each)
function Create-Partner($name, $color, $subtext, $filename) {
    $bmp = New-Object System.Drawing.Bitmap 280, 120
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
    $g.Clear([System.Drawing.Color]::White)
    $pRect = New-Object System.Drawing.Rectangle 1, 1, 277, 117
    $g.DrawRectangle((New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(235, 245, 245)), 2), $pRect)
    
    $pFont = Make-Font "Arial" 18 ([System.Drawing.FontStyle]::Bold)
    $sFont = Make-Font "Arial" 11 ([System.Drawing.FontStyle]::Regular)
    $cBrush = New-Object System.Drawing.SolidBrush $color
    $g.DrawString($name, $pFont, $cBrush, 20, 35)
    if ($subtext) {
        $g.DrawString($subtext, $sFont, [System.Drawing.Brushes]::Gray, 22, 68)
    }
    $g.Dispose()
    Save-Bitmap $bmp (Join-Path $partnersDir $filename)
}

Create-Partner "bharat connect" ([System.Drawing.Color]::FromArgb(230, 100, 30)) "" "bharat_connect.png"
Create-Partner "Cashfree" ([System.Drawing.Color]::FromArgb(15, 30, 80)) "PAYMENTS" "cashfree.png"
Create-Partner "Razorpay" ([System.Drawing.Color]::FromArgb(10, 80, 200)) "" "razorpay.png"
Create-Partner "MobiKwik" ([System.Drawing.Color]::FromArgb(0, 150, 230)) "" "mobikwik.png"

Write-Host "All assets generated successfully!"
