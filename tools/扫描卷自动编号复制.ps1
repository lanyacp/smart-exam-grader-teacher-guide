# 扫描卷自动编号复制脚本
# 基于 SmartExamGrader 使用场景编写，按 Apache-2.0 协议开源（见仓库 LICENSE 与 NOTICE）。
# 功能：把当前文件夹中的 jpg/jpeg/png 按文件名末尾数字排序，复制到「排好序」子文件夹并命名为 0.1、0.2、0.3……
# 安全原则：只复制，不移动、不删除、不覆盖原始扫描图。

$ErrorActionPreference = 'Stop'

Write-Host '===============================================' -ForegroundColor Cyan
Write-Host ' 扫描卷自动编号复制工具（原图不动，安全可重跑）' -ForegroundColor Cyan
Write-Host '===============================================' -ForegroundColor Cyan
Write-Host "当前文件夹：$PWD"

# 提取文件名里最后一段数字并转为整数；没有数字的文件不参与排序复制
function Get-TrailingNumber([string]$baseName) {
    $m = [regex]::Match($baseName, '(\d+)(?!.*\d)')
    if ($m.Success) { return [int]$m.Groups[1].Value } else { return $null }
}

# 收集当前目录的图片（不递归子目录，所以不会把「排好序」里的图再扫一遍）
$files = @(Get-ChildItem -Path *.jpg,*.jpeg,*.png -File -ErrorAction SilentlyContinue | Where-Object {
    $null -ne (Get-TrailingNumber $_.BaseName)
})

if ($files.Count -eq 0) {
    Write-Host '未在当前文件夹找到带数字编号的 jpg / png 扫描图片。' -ForegroundColor Red
    Write-Host '请确认本脚本与扫描图片放在同一个文件夹里。'
    exit 1
}

$sorted = $files | Sort-Object { Get-TrailingNumber $_.BaseName }
$arr = @($sorted)
Write-Host ("找到 {0} 张图片，排序后前 6 张是：" -f $arr.Count) -ForegroundColor Yellow
for ($k = 0; $k -lt [Math]::Min(6, $arr.Count); $k++) {
    Write-Host ("  第 {0} 张 -> 将命名为 0.{1} ： {2}" -f ($k + 1), ($k + 1), $arr[$k].Name)
}
Write-Host ''
Write-Host '请核对：第 1 张应为【空白正面底图】，第 2 张应为【空白背面底图】，' -ForegroundColor Yellow
Write-Host '第 3、4 张应为第 1 名学生的正面、背面，依此类推（单面考试只需第 1 张是正面底图）。' -ForegroundColor Yellow
$ans = Read-Host '确认顺序正确并开始复制？输入 Y 回车继续，其他键取消'

if ($ans -ne 'Y' -and $ans -ne 'y') {
    Write-Host '已取消，未复制任何文件。'
    exit 0
}

$out = '排好序'
if (Test-Path -LiteralPath $out) {
    Write-Host "检测到已存在「$out」文件夹，为避免新旧图片混杂，已停止。请先删除或重命名旧的「$out」文件夹再运行。" -ForegroundColor Red
    exit 1
}
New-Item -ItemType Directory -Path $out | Out-Null
$i = 1
foreach ($f in $arr) {
    $newName = '0.{0}{1}' -f $i, $f.Extension.ToLower()
    Copy-Item -LiteralPath $f.FullName -Destination (Join-Path $out $newName)
    $i++
}
Write-Host ''
Write-Host ("完成！已复制 {0} 张图片到「{1}」文件夹，编号为 0.1 ~ 0.{2}。" -f $arr.Count, $out, ($i - 1)) -ForegroundColor Green
Write-Host "请在软件「选择试卷文件夹」中选择：$($PWD.Path)\$out"
