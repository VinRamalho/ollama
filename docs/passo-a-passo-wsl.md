# Ollama (Llama) via Docker – passo a passo no WSL

Rode todos os comandos abaixo no **WSL** (terminal Ubuntu ou outro distro). No Windows: abra "WSL" ou `wsl` no PowerShell e use o mesmo bash.

---

## 1. Ir para a pasta do projeto

```bash
cd /mnt/c/Users/claudio.silva/Documents/llama
```

---

## 2. Subir o Ollama

```bash
docker compose up -d
```

Na primeira vez a imagem é grande (~3.5 GB); pode demorar. Depois fica em cache.

---

## 3. Verificar se o container está rodando

```bash
docker ps
```

Deve aparecer o container `ollama` com a porta `11434->11434`.

---

## 4. Baixar o modelo Llama 3

```bash
docker exec -it ollama ollama pull llama3
```

Requer internet só nesta etapa (~4.7 GB). Depois roda offline.

---

## 5. Testar no terminal (chat interativo)

```bash
docker exec -it ollama ollama run llama3
```

Para sair: `/exit` ou `Ctrl+D`.

---

## 6. Testar a API

No WSL:

```bash
curl http://localhost:11434/api/generate \
  -d '{"model": "llama3", "prompt": "Diga oi", "stream": false}'
```

Ou no navegador do Windows: **http://localhost:11434**

---

## Executar comando único (sem chat)

```bash
docker exec ollama ollama run llama3 "Explique o que é microservices"
```

(Use sem `-it` se não precisar de interação.)

## 7. Comandos úteis

| Ação               | Comando                                   |
| ------------------ | ----------------------------------------- |
| Ver modelos        | `docker exec -it ollama ollama list`      |
| Parar              | `docker compose down`                     |
| Subir de novo      | `docker compose up -d`                    |
| Puxar outro modelo | `docker exec -it ollama ollama pull phi3` |
| Remover modelo     | `docker exec -it ollama ollama rm llama3` |

---

## Resumo (ordem)

1. `cd /mnt/c/Users/claudio.silva/Documents/llama`
2. `docker compose up -d`
3. `docker ps`
4. `docker exec -it ollama ollama pull llama3`
5. `docker exec -it ollama ollama run llama3` (testar chat)
6. `curl http://localhost:11434/api/generate ...` (testar API)

Os comandos detalhados de `docker exec` estão em [comandos-exec.md](comandos-exec.md).
