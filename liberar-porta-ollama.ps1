# Libera a porta 11434 no Firewall do Windows para acesso ao Ollama na rede.
# Execute como Administrador: botão direito neste arquivo -> "Executar com PowerShell"
# Ou no PowerShell (como admin): .\liberar-porta-ollama.ps1

$ruleName = "Ollama"
$port = 11434

$existing = Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue
if ($existing) {
    Write-Host "Regra '$ruleName' já existe no Firewall." -ForegroundColor Yellow
    exit 0
}

New-NetFirewallRule -DisplayName $ruleName -Direction Inbound -Protocol TCP -LocalPort $port -Action Allow
Write-Host "Regra criada: porta $port liberada para o Ollama." -ForegroundColor Green
