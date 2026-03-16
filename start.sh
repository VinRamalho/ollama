#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

echo "Subindo Ollama..."
docker compose up -d

echo ""
echo "Aguardando container..."
sleep 5

# Lista de modelos: "tamanho|nome_exemplo|ram|velocidade|ollama_pull_name"
MODELS=(
  "3B|Phi-3 Mini|~4GB|Muito rápido|phi3"
  "7B|Mistral 7B|~8GB|Rápido|mistral"
  "8B|Llama 3 8B|~8-10GB|Bom equilíbrio|llama3"
  "13B|Llama 2 13B|~16GB+|Mais lento|llama2:13b"
)

# Verifica quais já estão instalados
INSTALLED_LIST=""
if docker exec ollama ollama list &>/dev/null; then
  INSTALLED_LIST=$(docker exec ollama ollama list 2>/dev/null | tail -n +2 || true)
fi

echo ""
echo "Escolha o modelo para instalar (ou 0 para pular):"
echo "----------------------------------------+------------------+-------------+----------------+--------------"
printf " %-2s | %-16s | %-12s | %-14s | %-12s | %s\n" "#" "Tamanho" "Modelo" "RAM" "Velocidade" "Instalado"
echo "----------------------------------------+------------------+-------------+----------------+--------------"

i=1
for row in "${MODELS[@]}"; do
  IFS='|' read -r tamanho modelo ram velocidade pull_name <<< "$row"
  instalado="Não"
  if [[ -n "$INSTALLED_LIST" ]] && echo "$INSTALLED_LIST" | grep -qE "^${pull_name}(:| )"; then
    instalado="Sim"
  fi
  printf " %s  | %-16s | %-12s | %-14s | %-14s | %s\n" "$i" "$tamanho" "$modelo" "$ram" "$velocidade" "$instalado"
  ((i++)) || true
done

echo "----------------------------------------+------------------+-------------+----------------+--------------"
echo ""
read -p "Opção [0-4] (0 = pular): " op

case "$op" in
  1) docker exec -it ollama ollama pull phi3 ;;
  2) docker exec -it ollama ollama pull mistral ;;
  3) docker exec -it ollama ollama pull llama3 ;;
  4) docker exec -it ollama ollama pull llama2:13b ;;
  0|"") echo "Nenhum modelo instalado." ;;
  *) echo "Opção inválida." ;;
esac

echo ""
docker ps --filter name=ollama
echo ""
echo "Ollama disponível em http://localhost:11434"
