#!/bin/bash
# deploy-showcases.sh — деплой витрины showcases на demo.ideidlyabiznesa1913.ru/showcases/
#
# Запуск: ./deploy-showcases.sh

set -e

# .env лежит рядом (в showcases/) или в ../my-architecture/.env
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
elif [ -f ../my-architecture/.env ]; then
  export $(grep -v '^#' ../my-architecture/.env | xargs)
else
  echo "❌ .env не найден ни в showcases/, ни в ../my-architecture/"
  exit 1
fi

: "${BEGET_HOST:?❌ Укажи BEGET_HOST в .env}"

DEMO_USER="icepaeqw_demo"
REMOTE_FOLDER="showcases"

echo "🚀 Деплой витрины → demo.ideidlyabiznesa1913.ru/${REMOTE_FOLDER}/"
echo ""

ssh "${DEMO_USER}@${BEGET_HOST}" "mkdir -p ~/${REMOTE_FOLDER}"

rsync -avz --delete \
  --exclude='.git/' \
  --exclude='.env' \
  --exclude='.DS_Store' \
  --exclude='*.sh' \
  --exclude='*.md' \
  --exclude='.gitignore' \
  --exclude='node_modules/' \
  ./ "${DEMO_USER}@${BEGET_HOST}:~/${REMOTE_FOLDER}/"

echo ""
echo "✅ Готово!"
echo ""
echo "   🏠 Витрина: https://demo.ideidlyabiznesa1913.ru/${REMOTE_FOLDER}/"
echo "   🌹 Раиса:   https://demo.ideidlyabiznesa1913.ru/${REMOTE_FOLDER}/raisa/"
echo ""
