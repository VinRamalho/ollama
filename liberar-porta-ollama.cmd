@echo off
:: Libera a porta 11434 no Firewall. Execute como Administrador (botão direito -> Executar como administrador).
netsh advfirewall firewall add rule name="Ollama" dir=in action=allow protocol=TCP localport=11434
if %errorlevel% equ 0 (
    echo Regra criada: porta 11434 liberada para o Ollama.
) else (
    echo Erro. Execute este arquivo como Administrador.
    pause
)
