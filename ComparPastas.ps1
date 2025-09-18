<#
.SYNOPSIS
    Compara o conteúdo de duas pastas e lista os arquivos e diretórios que são únicos para cada uma.

.DESCRIPTION
    Este script recebe os caminhos de duas pastas como parâmetros e compara seus conteúdos (nomes de arquivos e diretórios).
    Ele exibe uma lista de itens que existem apenas na primeira pasta e itens que existem apenas na segunda pasta.

.PARAMETER Pasta1
    O caminho para a primeira pasta a ser comparada.

.PARAMETER Pasta2
    O caminho para a segunda pasta a ser comparada.

.EXAMPLE
    .\Comparar-Pastas.ps1 -Pasta1 "C:\Users\MeuNome\Pasta1" -Pasta2 "C:\Users\MeuNome\Pasta2"

    Este comando compara o conteúdo da Pasta1 e da Pasta2 e exibe os itens que não são comuns a ambas.
#>
param(
    [Parameter(Mandatory=$true)]
    [string]$Pasta1,

    [Parameter(Mandatory=$true)]
    [string]$Pasta2
)

# Verifica se os caminhos das pastas existem
if (-not (Test-Path -Path $Pasta1 -PathType Container)) {
    Write-Error "O caminho da Pasta1 ('$Pasta1') não foi encontrado ou não é uma pasta."
    return
}

if (-not (Test-Path -Path $Pasta2 -PathType Container)) {
    Write-Error "O caminho da Pasta2 ('$Pasta2') não foi encontrado ou não é uma pasta."
    return
}

# Obtém o conteúdo de cada pasta recursivamente
$ConteudoPasta1 = Get-ChildItem -Path $Pasta1 -Recurse | Select-Object -ExpandProperty Name
$ConteudoPasta2 = Get-ChildItem -Path $Pasta2 -Recurse | Select-Object -ExpandProperty Name

# Compara os nomes dos arquivos e diretórios
$Diferencas = Compare-Object -ReferenceObject $ConteudoPasta1 -DifferenceObject $ConteudoPasta2

# Exibe os resultados
Write-Host "--- Análise de Diferenças Entre as Pastas ---" -ForegroundColor Yellow

$ApenasNaPasta1 = $Diferencas | Where-Object { $_.SideIndicator -eq '<=' }
if ($ApenasNaPasta1) {
    Write-Host "`nItens existentes apenas em '$Pasta1':" -ForegroundColor Green
    $ApenasNaPasta1.InputObject | ForEach-Object { Write-Host "- $_" }
} else {
    Write-Host "`nNão foram encontrados itens exclusivos em '$Pasta1'." -ForegroundColor Gray
}

$ApenasNaPasta2 = $Diferencas | Where-Object { $_.SideIndicator -eq '=>' }
if ($ApenasNaPasta2) {
    Write-Host "`nItens existentes apenas em '$Pasta2':" -ForegroundColor Cyan
    $ApenasNaPasta2.InputObject | ForEach-Object { Write-Host "- $_" }
} else {
    Write-Host "`nNão foram encontrados itens exclusivos em '$Pasta2'." -ForegroundColor Gray
}

Write-Host "`n--- Fim da Análise ---" -ForegroundColor Yellow