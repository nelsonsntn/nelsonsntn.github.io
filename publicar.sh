#!/bin/sh
# Publica a página de entrada (nelsonsntn.github.io) no GitHub Pages.
# Para mudar a página, edite os DADOS no começo do <script> do index.html
# (PESSOA, REDES, APPS, ESCOLA) e rode este script.
set -e
cd "$(dirname "$0")"
git add -A
git commit -q -m "Atualiza a página de entrada ($(date +%Y-%m-%d))" || { echo "Nada mudou desde a última publicação."; exit 0; }
git push -q
echo "Publicado. Em 1 ou 2 minutos estará em https://nelsonsntn.github.io/"
