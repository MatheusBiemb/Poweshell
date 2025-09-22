param(
    [string]$Path,
    [string]$Prefix
)

# Pega todos os arquivos da pasta (não inclui subpastas)
Get-ChildItem -Path $Path -File | ForEach-Object {
    $nomeOriginal = $_.BaseName
    $extensao = $_.Extension

    # Transforma em maiúsculo, troca espaços e hifens por "_"
    $nomeFormatado = $nomeOriginal.ToUpper().Replace(" ", "_").Replace("-", "_")

    # Monta o novo nome
    $novoNome = "$Prefix" + "_" + $nomeFormatado + $extensao
    $novoCaminho = Join-Path $Path $novoNome

    Rename-Item -Path $_.FullName -NewName $novoCaminho
    Write-Output "Renomeado: $($_.Name) → $novoNome"
}
