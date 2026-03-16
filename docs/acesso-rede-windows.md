# Acesso ao Ollama por outro PC na mesma rede (Windows)

Para outro PC na rede acessar o Ollama neste computador, o Docker já expõe a porta **11434**. Falta só o **Firewall do Windows** liberar conexões de entrada nessa porta.

---

## 1. Descobrir o IP deste PC

No **PowerShell** ou **CMD**:

```powershell
ipconfig
```

Use o **Endereço IPv4** da sua rede (Wi‑Fi ou Ethernet), algo como `192.168.1.100` ou `10.0.0.50`.

---

## 2. Conferir se existe regra para a porta 11434

No **PowerShell (como Administrador)**:

```powershell
Get-NetFirewallRule -Direction Inbound | Where-Object { $_.Enabled -eq 'True' } | Get-NetFirewallPortFilter | Where-Object { $_.LocalPort -eq 11434 }
```

- Se **não retornar nada**: não há regra liberando a porta 11434 → crie a regra (passo 3).
- Se **retornar linhas**: já existe regra para 11434; do outro PC teste `http://<IP_DESTE_PC>:11434`.

---

## 3. Criar regra no Firewall (liberar porta 11434)

**Opção A – Script (recomendado)**  
Na pasta do projeto: execute **liberar-porta-ollama.cmd** ou **liberar-porta-ollama.ps1** como Administrador (botão direito no arquivo → Executar como administrador).

**Opção B – Comando no terminal**  
Abra PowerShell ou CMD como Administrador e rode: “Executar como administrador”):

```powershell
New-NetFirewallRule -DisplayName "Ollama" -Direction Inbound -Protocol TCP -LocalPort 11434 -Action Allow
```

Ou pelo **netsh** (CMD como administrador):

```cmd
netsh advfirewall firewall add rule name="Ollama" dir=in action=allow protocol=TCP localport=11434
```

---

## 4. Testar do outro PC

- No navegador: `http://<IP_DESTE_PC>:11434`  
  Ex.: `http://192.168.1.100:11434`
- Ou com curl (Linux/WSL no outro PC):  
  `curl http://<IP_DESTE_PC>:11434/api/generate -d '{"model":"llama3","prompt":"Oi","stream":false}'`

---

## Resumo

| O que | Comando / ação |
|-------|-----------------|
| Ver IP deste PC | `ipconfig` → IPv4 da rede |
| Ver se porta 11434 está liberada | `Get-NetFirewallRule ... Get-NetFirewallPortFilter ... LocalPort 11434` |
| Liberar porta 11434 | `New-NetFirewallRule -DisplayName "Ollama" -Direction Inbound -Protocol TCP -LocalPort 11434 -Action Allow` |
| URL no outro PC | `http://<IP>:11434` |

Se depois de criar a regra ainda não conectar, verifique se o antivírus ou outro firewall não está bloqueando a porta 11434.
