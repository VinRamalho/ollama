# Testar API Ollama (deste PC ou de outro na rede)

**IP deste PC na rede:** `192.168.100.3`

Use esse IP quando for testar **de outro computador** na mesma rede. No próprio PC pode usar `localhost`.

---

## 1. Teste rápido no navegador

Abra no navegador (neste PC ou em outro na rede):

```
http://192.168.100.3:11434
```

Se aparecer a página do Ollama, a API está acessível.

---

## 2. Gerar resposta (curl) – copie e cole

**No próprio PC (PowerShell):**
```powershell
curl.exe http://localhost:11434/api/generate -Method POST -ContentType "application/json" -Body '{\"model\":\"llama3\",\"prompt\":\"Diga oi em uma frase.\",\"stream\":false}'
```

**No próprio PC (WSL/Linux):**
```bash
curl http://localhost:11434/api/generate \
  -d '{"model":"llama3","prompt":"Diga oi em uma frase.","stream":false}'
```

**De outro PC na rede (Linux/WSL ou Git Bash):**
```bash
curl http://192.168.100.3:11434/api/generate \
  -d '{"model":"llama3","prompt":"Diga oi em uma frase.","stream":false}'
```

**De outro PC na rede (PowerShell):**
```powershell
curl.exe http://192.168.100.3:11434/api/generate -Method POST -ContentType "application/json" -Body '{\"model\":\"llama3\",\"prompt\":\"Diga oi em uma frase.\",\"stream\":false}'
```

---

## 3. Trocar o texto do prompt

Substitua `"Diga oi em uma frase."` pelo que quiser. Exemplos:

- `"Explique o que é microservices em 2 frases."`
- `"Liste 3 dicas de produtividade."`
- `"Traduza para inglês: Bom dia."`

O restante do comando permanece igual; só mude o valor de `"prompt"`.

---

## 4. Se estiver usando outro modelo

Troque `"llama3"` por um modelo que você já instalou, por exemplo:

- `"phi3"`
- `"mistral"`
- `"llama2:13b"`

Exemplo com Phi-3:
```bash
curl http://192.168.100.3:11434/api/generate \
  -d '{"model":"phi3","prompt":"Diga oi.","stream":false}'
```
